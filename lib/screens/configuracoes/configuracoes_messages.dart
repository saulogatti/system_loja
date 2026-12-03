import 'package:system_loja/screens/configuracoes/bloc/logs_system_state.dart';
import 'package:system_loja/screens/configuracoes/bloc/settings_state.dart';
import 'package:system_loja/screens/configuracoes/bloc/usuario_state.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

/// Textos dos estados de configurações, usuários e logs.
///
/// Os cubits emitem o que aconteceu; a tela traduz aqui. O `detail` vem do
/// repositório ou da plataforma e é mostrado como chegou.

/// Texto de sucesso de [SettingsSuccessStatus], ou `null` quando não há aviso.
extension SettingsSuccessStatusMessage on SettingsSuccessStatus {
  String? message(AppLocalizations l10n) => switch (this) {
    SettingsSuccessStatus.loaded => null,
    SettingsSuccessStatus.updated => l10n.settingsUpdatedSuccess,
    SettingsSuccessStatus.backupDone => l10n.settingsBackupSuccess,
    SettingsSuccessStatus.restoredToDefault => l10n.settingsRestoredToDefaultSuccess,
    SettingsSuccessStatus.backupRestored => l10n.settingsBackupRestoredSuccess,
  };
}

/// Texto de erro de [SettingsError].
extension SettingsErrorMessage on SettingsError {
  String message(AppLocalizations l10n) => switch (failure) {
    SettingsFailure.noBackupDirectory => l10n.settingsBackupNoDirectory,
    SettingsFailure.noRestoreDirectory => l10n.settingsRestoreNoDirectory,
    SettingsFailure.directoryPickFailed => l10n.settingsDirectoryPickError(detail ?? ''),
    SettingsFailure.repository => detail ?? '',
  };
}

/// Texto de erro de uma operação de usuário; sem [detail], a frase curta.
String userFailureMessage(AppLocalizations l10n, UserFailure failure, String? detail) =>
    switch (failure) {
      UserFailure.load => l10n.usersLoadError(detail ?? ''),
      UserFailure.add => detail == null ? l10n.usersAddFailed : l10n.usersAddError(detail),
      UserFailure.remove => detail == null ? l10n.usersRemoveFailed : l10n.usersRemoveError(detail),
      UserFailure.update => detail == null ? l10n.usersUpdateFailed : l10n.usersUpdateError(detail),
    };

/// Texto de erro de [LogsSystemFailure].
extension LogsSystemFailureMessage on LogsSystemFailure {
  String message(AppLocalizations l10n) => switch (this) {
    LogsSystemFailure.clear => l10n.logsSystemClearFailed,
    LogsSystemFailure.load => l10n.logsSystemLoadFailed,
  };
}
