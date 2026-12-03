import 'dart:convert' show JsonUnsupportedObjectError;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/screens/utils/repository_error_text.dart';

import '../../support/localized_app.dart';

void main() {
  final pt = testL10n();
  final en = testL10n(const Locale('en'));

  group('RepositoryErrorText em pt', () {
    test('falha ao carregar lista', () {
      const error = OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.product);
      expect(error.text(pt), 'Erro ao carregar produtos');
    });

    test('falha de cadastro com o registro e a causa técnica', () {
      const error = OperationFailed(
        RepositoryOperation.create,
        entity: RepositoryEntity.product,
        subject: 'Café',
        cause: 'SqliteException(19)',
      );
      expect(error.text(pt), 'Erro ao salvar produto: Café: SqliteException(19)');
    });

    test('operação sem entidade usa a frase própria', () {
      const error = OperationFailed(RepositoryOperation.generateInvoiceNumber);
      expect(error.text(pt), 'Erro ao gerar o número da nota fiscal');
    });

    test('não encontrado, com e sem chave', () {
      expect(const NotFound(RepositoryEntity.category).text(pt), 'Categoria não encontrada');
      expect(
        const NotFound(RepositoryEntity.customer, key: '7').text(pt),
        'Cliente 7 não encontrado',
      );
    });

    test('duplicado', () {
      expect(
        const AlreadyExists(RepositoryEntity.category, key: 'Bebidas').text(pt),
        'Já existe uma categoria com o nome Bebidas',
      );
    });

    test('regras de negócio', () {
      expect(
        const CategoryInUse().text(pt),
        'Não é possível remover esta categoria porque há produtos associados a ela',
      );
      expect(const InsufficientStock('Café').text(pt), 'Estoque insuficiente para o produto Café');
      expect(
        const InvalidConfiguration(ConfigurationIssue.noMeasurementUnit).text(pt),
        pt.systemConfigAddAtLeastOneUnit,
      );
    });
  });

  group('RepositoryErrorText em en', () {
    test('mesmos casos em inglês', () {
      expect(
        const OperationFailed(RepositoryOperation.delete, entity: RepositoryEntity.sale).text(en),
        'Error deleting sale',
      );
      expect(
        const NotFound(RepositoryEntity.product, key: 'PRD-1').text(en),
        'Product PRD-1 not found',
      );
      expect(
        const BackupFailed().text(en),
        'Could not complete the backup in the selected directory',
      );
    });
  });

  group('RepositoryError.fromException', () {
    test('erro de formato vira InvalidData', () {
      expect(
        RepositoryError.fromException(
          const FormatException('JSON quebrado'),
          operation: RepositoryOperation.importConfiguration,
        ),
        const InvalidData(cause: 'JSON quebrado'),
      );
      expect(
        RepositoryError.fromException(
          JsonUnsupportedObjectError(Object()),
          operation: RepositoryOperation.exportConfiguration,
        ),
        isA<InvalidData>(),
      );
    });

    test('outras exceções viram OperationFailed com a causa', () {
      expect(
        RepositoryError.fromException(
          StateError('disco cheio'),
          operation: RepositoryOperation.update,
          entity: RepositoryEntity.user,
        ),
        const OperationFailed(
          RepositoryOperation.update,
          entity: RepositoryEntity.user,
          cause: 'Bad state: disco cheio',
        ),
      );
    });
  });
}
