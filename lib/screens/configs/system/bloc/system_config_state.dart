import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/core/utils/repository_error.dart';

part 'system_config_state.freezed.dart';

@freezed
sealed class SystemConfigState with _$SystemConfigState {
  /// Falha ao carregar ou gravar; a tela traduz [error] com `error.text(l10n)`.
  const factory SystemConfigState.error(RepositoryError error) = SystemConfigStateError;
  const factory SystemConfigState.initial() = SystemConfigStateInitial;
  const factory SystemConfigState.loaded(SystemConfiguration data) = SystemConfigStateLoaded;
  const factory SystemConfigState.loading() = SystemConfigStateLoading;
}
