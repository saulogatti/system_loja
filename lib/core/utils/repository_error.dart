import 'dart:convert' show JsonUnsupportedObjectError;

import 'package:meta/meta.dart';

/// Cadastro ou conjunto de dados sobre o qual um repositório opera.
///
/// {@category utilitarios}
///
/// A tela usa o nome do valor (`entity.name`) para escolher a frase traduzida;
/// ao incluir um valor novo, inclua também o caso nas chaves `repository*` do
/// `app_pt.arb`/`app_en.arb`.
enum RepositoryEntity {
  analytics,
  category,
  company,
  configuration,
  customer,
  entryInvoice,
  exitInvoice,
  log,
  product,
  sale,
  user,
}

/// Operação que falhou num repositório.
///
/// {@category utilitarios}
///
/// As operações de cadastro (`load`, `find`, `create`, `update`, `delete`) se
/// combinam com uma [RepositoryEntity]. As demais têm frase própria e ignoram a
/// entidade.
enum RepositoryOperation {
  /// Carregar uma lista.
  load,

  /// Buscar um registro (por id, código, CPF, nome...).
  find,

  /// Gravar um registro novo.
  create,

  /// Alterar um registro existente.
  update,

  /// Excluir um registro.
  delete,

  /// Apagar todos os dados do sistema.
  clearData,

  /// Apagar os logs antigos.
  clearOldLogs,

  /// Fazer o backup do banco.
  backup,

  /// Restaurar um backup.
  restoreBackup,

  /// Voltar a configuração para o padrão.
  restoreDefaults,

  /// Exportar a configuração.
  exportConfiguration,

  /// Importar a configuração.
  importConfiguration,

  /// Gerar o número da nota fiscal.
  generateInvoiceNumber,

  /// Obter o próximo id de um registro.
  nextId,
}

/// Problema encontrado ao validar uma configuração importada.
///
/// {@category utilitarios}
enum ConfigurationIssue {
  noPaymentMethod,
  duplicatePaymentMethod,
  noMeasurementUnit,
  invalidReportPeriod,
}

/// Erro devolvido pelos repositórios em `ResultStatus<R, RepositoryError>`.
///
/// {@category utilitarios}
///
/// Diz **o que** deu errado, sem frase pronta: a camada de telas traduz com
/// `RepositoryErrorText.text(l10n)` (`lib/screens/utils/repository_error_text.dart`).
/// Texto técnico (mensagem de exceção do Drift, do sqlite, do Dart) vai em `cause`
/// e é exibido sem tradução; ele só é preenchido onde a tela já mostrava esse
/// detalhe. Nos demais casos a exceção fica só no `reportError`.
///
/// [toString] devolve uma descrição técnica em inglês, para log e testes.
///
/// **Convenção do projeto**
/// - Repositórios (`lib/domain/repository/`): usam `try/catch` em torno de
///   I/O, Drift e parse; **não** propagam exceção para BLoC/Cubit; retornam
///   `ResultStatus.error` com um [RepositoryError] (por
///   [RepositoryError.fromException] quando há exceção capturada).
/// - Apresentação (`lib/screens/`): **não** envolve chamadas ao repositório
///   em `try/catch`; usa `when` ou `switch` em `ResultStatus` e guarda o
///   [RepositoryError] no estado, sem montar frase.
/// - `try/catch` na UI fica reservado a operações locais (ex.: seletor de
///   arquivo, escrita em arquivo) que não passam pelo contrato do repositório.
@immutable
sealed class RepositoryError {
  const RepositoryError();

  /// Converte uma exceção capturada no repositório em [RepositoryError].
  ///
  /// Erro de formato de dados vira [InvalidData]; os demais viram
  /// [OperationFailed] com a exceção como [OperationFailed.cause].
  factory RepositoryError.fromException(
    Object error, {
    required RepositoryOperation operation,
    RepositoryEntity? entity,
  }) => switch (error) {
    FormatException(:final message) => InvalidData(cause: message),
    JsonUnsupportedObjectError() || TypeError() => InvalidData(cause: '$error'),
    _ => OperationFailed(operation, entity: entity, cause: '$error'),
  };
}

/// A operação falhou por erro interno (banco, arquivo, I/O).
final class OperationFailed extends RepositoryError {
  const OperationFailed(this.operation, {this.entity, this.subject, this.cause});

  final RepositoryOperation operation;

  /// Cadastro afetado; obrigatório nas operações de cadastro.
  final RepositoryEntity? entity;

  /// Identificação do registro mostrada ao usuário (nome, código, id).
  final String? subject;

  /// Texto técnico da exceção, exibido sem tradução.
  final String? cause;

  @override
  bool operator ==(Object other) =>
      other is OperationFailed &&
      other.operation == operation &&
      other.entity == entity &&
      other.subject == subject &&
      other.cause == cause;

  @override
  int get hashCode => Object.hash(operation, entity, subject, cause);

  @override
  String toString() =>
      'OperationFailed(${operation.name}, entity: ${entity?.name}, subject: $subject, cause: $cause)';
}

/// O registro procurado não existe.
final class NotFound extends RepositoryError {
  const NotFound(this.entity, {this.key});

  final RepositoryEntity entity;

  /// Valor procurado (id, código, nome), mostrado ao usuário.
  final String? key;

  @override
  bool operator ==(Object other) => other is NotFound && other.entity == entity && other.key == key;

  @override
  int get hashCode => Object.hash(entity, key);

  @override
  String toString() => 'NotFound(${entity.name}, key: $key)';
}

/// Já existe um registro com a mesma chave única (nome, CNPJ...).
final class AlreadyExists extends RepositoryError {
  const AlreadyExists(this.entity, {this.key});

  final RepositoryEntity entity;

  /// Valor repetido, mostrado ao usuário.
  final String? key;

  @override
  bool operator ==(Object other) =>
      other is AlreadyExists && other.entity == entity && other.key == key;

  @override
  int get hashCode => Object.hash(entity, key);

  @override
  String toString() => 'AlreadyExists(${entity.name}, key: $key)';
}

/// A categoria não pode ser removida porque há produtos nela.
final class CategoryInUse extends RepositoryError {
  const CategoryInUse();

  @override
  bool operator ==(Object other) => other is CategoryInUse;

  @override
  int get hashCode => (CategoryInUse).hashCode;

  @override
  String toString() => 'CategoryInUse()';
}

/// A venda pede mais do que há em estoque.
final class InsufficientStock extends RepositoryError {
  const InsufficientStock(this.productName);

  final String productName;

  @override
  bool operator ==(Object other) => other is InsufficientStock && other.productName == productName;

  @override
  int get hashCode => productName.hashCode;

  @override
  String toString() => 'InsufficientStock($productName)';
}

/// O backup não foi concluído no diretório escolhido.
final class BackupFailed extends RepositoryError {
  const BackupFailed();

  @override
  bool operator ==(Object other) => other is BackupFailed;

  @override
  int get hashCode => (BackupFailed).hashCode;

  @override
  String toString() => 'BackupFailed()';
}

/// A configuração importada não passou na validação.
final class InvalidConfiguration extends RepositoryError {
  const InvalidConfiguration(this.issue);

  final ConfigurationIssue issue;

  @override
  bool operator ==(Object other) => other is InvalidConfiguration && other.issue == issue;

  @override
  int get hashCode => issue.hashCode;

  @override
  String toString() => 'InvalidConfiguration(${issue.name})';
}

/// O usuário cancelou a operação (por exemplo, fechou o seletor de arquivo).
///
/// A tela não mostra mensagem para este caso.
final class Cancelled extends RepositoryError {
  const Cancelled();

  @override
  bool operator ==(Object other) => other is Cancelled;

  @override
  int get hashCode => (Cancelled).hashCode;

  @override
  String toString() => 'Cancelled()';
}

/// Dados em formato inválido ou não suportado (JSON, tipos).
final class InvalidData extends RepositoryError {
  const InvalidData({this.cause});

  /// Texto técnico do erro de formato, exibido sem tradução.
  final String? cause;

  @override
  bool operator ==(Object other) => other is InvalidData && other.cause == cause;

  @override
  int get hashCode => cause.hashCode;

  @override
  String toString() => 'InvalidData(cause: $cause)';
}
