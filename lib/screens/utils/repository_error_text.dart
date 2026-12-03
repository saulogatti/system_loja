import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

/// Frase traduzida de um [RepositoryError].
///
/// O registro afetado (`subject`/`key`) entra na frase; o texto técnico da
/// exceção (`cause`) vai no fim, sem tradução.
extension RepositoryErrorText on RepositoryError {
  String text(AppLocalizations l10n) => switch (this) {
    OperationFailed(:final operation, :final entity, :final subject, :final cause) => _withDetail(
      l10n,
      _withDetail(l10n, _operationText(l10n, operation, entity), subject),
      cause,
    ),
    NotFound(:final entity, key: null) => l10n.repositoryNotFound(entity.name),
    NotFound(:final entity, :final key?) => l10n.repositoryNotFoundWithKey(entity.name, key),
    AlreadyExists(:final entity, :final key) => l10n.repositoryAlreadyExists(
      entity.name,
      key ?? '',
    ),
    CategoryInUse() => l10n.repositoryCategoryInUse,
    InsufficientStock(:final productName) => l10n.repositoryInsufficientStock(productName),
    BackupFailed() => l10n.repositoryBackupFailed,
    InvalidConfiguration(:final issue) => switch (issue) {
      ConfigurationIssue.noPaymentMethod => l10n.systemConfigSelectPaymentMethod,
      ConfigurationIssue.duplicatePaymentMethod => l10n.systemConfigDuplicatePaymentMethods,
      ConfigurationIssue.noMeasurementUnit => l10n.systemConfigAddAtLeastOneUnit,
      ConfigurationIssue.invalidReportPeriod => l10n.systemConfigInvalidPeriod,
    },
    Cancelled() => l10n.repositoryCancelled,
    InvalidData(:final cause) => _withDetail(l10n, l10n.repositoryInvalidData, cause),
  };
}

String _operationText(
  AppLocalizations l10n,
  RepositoryOperation operation,
  RepositoryEntity? entity,
) => switch (operation) {
  RepositoryOperation.load => l10n.repositoryLoadFailed(entity?.name ?? 'other'),
  RepositoryOperation.find ||
  RepositoryOperation.create ||
  RepositoryOperation.update ||
  RepositoryOperation.delete => l10n.repositoryRecordFailed(
    operation.name,
    entity?.name ?? 'other',
  ),
  _ => l10n.repositoryOperationFailed(operation.name),
};

String _withDetail(AppLocalizations l10n, String message, String? detail) =>
    detail == null || detail.isEmpty ? message : l10n.repositoryErrorDetail(message, detail);
