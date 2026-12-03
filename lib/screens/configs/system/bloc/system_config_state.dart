import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';

part 'system_config_state.freezed.dart';

/// O que falhou na tela de configuração do sistema; a tela escolhe a frase traduzida.
enum SystemConfigErrorKind {
  /// Erro repassado pelo repositório, exibido como está em `detail`.
  repository,
  noPaymentMethod,
  duplicatePaymentMethod,
  noMeasurementUnit,
  invalidReportPeriod,
}

@freezed
sealed class SystemConfigState with _$SystemConfigState {
  const factory SystemConfigState.error({required SystemConfigErrorKind kind, String? detail}) =
      SystemConfigStateError;
  const factory SystemConfigState.initial() = SystemConfigStateInitial;
  const factory SystemConfigState.loaded(SystemConfiguration data) = SystemConfigStateLoaded;
  const factory SystemConfigState.loading() = SystemConfigStateLoading;
}
