import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:system_loja/core/settings/app_settings.dart';
import 'package:system_loja/core/utils/repository_error.dart';

part 'settings_state.freezed.dart';

/// Estados do BLoC de Configurações
@freezed
sealed class SettingsState with _$SettingsState {
  const factory SettingsState.error(
    SettingsFailure failure, {
    String? detail,
    RepositoryError? error,
  }) = SettingsError;
  const factory SettingsState.initial() = SettingsInitialState;
  const factory SettingsState.loaded(AppSettings appSettings, SettingsSuccessStatus status) =
      SettingsLoadedState;
  const factory SettingsState.loading() = SettingsLoadingState;
}

/// O que deu certo; a tela traduz em texto (ver `configuracoes_messages.dart`).
enum SettingsSuccessStatus { loaded, updated, backupDone, restoredToDefault, backupRestored }

/// O que deu errado; a tela traduz em texto (ver `configuracoes_messages.dart`).
enum SettingsFailure {
  /// Nenhum diretório escolhido para o backup.
  noBackupDirectory,

  /// Nenhum diretório escolhido para restaurar o backup.
  noRestoreDirectory,

  /// A plataforma falhou ao abrir o seletor de diretório; `detail` traz a exceção.
  directoryPickFailed,

  /// Erro do repositório; `error` traz o erro tipado.
  repository,
}
