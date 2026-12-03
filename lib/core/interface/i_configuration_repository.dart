import 'package:system_loja/core/interface/i_system_repository.dart';
import 'package:system_loja/core/settings/app_settings.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';

/// Contrato de preferências da aplicação (tema, backup, retenção).
///
/// {@category contratos}
/// {@subCategory Sistema}
///
/// Distinto de [ISystemRepository], que trata configuração técnica do
/// sistema. Erros voltam como [ResultStatus.error].
///
/// Veja também:
/// - [AppSettings] — preferências persistidas
abstract interface class IConfigurationRepository {
  /// Limpa todos os dados do sistema (clientes, produtos, vendas, etc.).
  ///
  /// **ATENÇÃO**: Esta operação é irreversível. Considere criar um backup
  /// antes usando [createBackup].
  ///
  /// Retorna:
  /// - [ResultStatus] com [AppSettings] atualizado após limpeza
  Future<ResultStatus<AppSettings, RepositoryError>> clearAllData();

  /// Remove logs antigos do sistema baseado na configuração de retenção.
  ///
  /// A data de corte é determinada pelas configurações da aplicação.
  ///
  /// Retorna:
  /// - [ResultStatus] com [AppSettings] atualizado após limpeza
  Future<ResultStatus<AppSettings, RepositoryError>> clearOldLogs();

  /// Cria um backup completo do sistema no diretório especificado.
  ///
  /// O backup inclui banco de dados, configurações e logs.
  ///
  /// Parâmetros:
  /// - [directoryPath]: Caminho do diretório onde o backup será salvo
  ///
  /// Retorna:
  /// - [ResultStatus] com [AppSettings] após criação do backup
  Future<ResultStatus<AppSettings, RepositoryError>> createBackup(String directoryPath);

  /// Carrega as configurações salvas da aplicação.
  ///
  /// Se nenhuma configuração existir, retorna configurações padrão.
  ///
  /// Retorna:
  /// - [ResultStatus] com [AppSettings] carregado
  Future<ResultStatus<AppSettings, RepositoryError>> loadConfiguration();

  /// Restaura todas as configurações para os valores padrão.
  ///
  /// Mantém os dados do sistema (clientes, produtos, vendas), mas
  /// reseta preferências de tema, idioma, etc.
  ///
  /// Retorna:
  /// - [ResultStatus] com [AppSettings] com valores padrão
  Future<ResultStatus<AppSettings, RepositoryError>> resetToDefaults();

  /// Restaura um backup previamente criado.
  ///
  /// **ATENÇÃO**: Esta operação substitui todos os dados atuais.
  ///
  /// Parâmetros:
  /// - [direBackup]: Caminho do diretório contendo o backup
  ///
  /// Retorna:
  /// - [ResultStatus] com [AppSettings] atualizado após restauração
  Future<ResultStatus<AppSettings, RepositoryError>> restoreBackup(String direBackup);

  /// Atualiza as configurações da aplicação.
  ///
  /// Persiste as novas configurações e retorna o objeto atualizado.
  ///
  /// Parâmetros:
  /// - [novaConfiguracao]: Objeto AppSettings com novas configurações
  ///
  /// Retorna:
  /// - [ResultStatus] com [AppSettings] após persistência
  Future<ResultStatus<AppSettings, RepositoryError>> updateAppSettings(
    AppSettings novaConfiguracao,
  );
}
