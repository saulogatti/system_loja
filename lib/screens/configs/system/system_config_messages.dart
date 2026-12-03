import 'package:system_loja/screens/configs/system/bloc/system_config_state.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

/// Frase traduzida de um [SystemConfigStateError].
extension SystemConfigErrorText on SystemConfigStateError {
  String text(AppLocalizations l10n) => switch (kind) {
    SystemConfigErrorKind.repository => detail ?? '',
    SystemConfigErrorKind.noPaymentMethod => l10n.systemConfigSelectPaymentMethod,
    SystemConfigErrorKind.duplicatePaymentMethod => l10n.systemConfigDuplicatePaymentMethods,
    SystemConfigErrorKind.noMeasurementUnit => l10n.systemConfigAddAtLeastOneUnit,
    SystemConfigErrorKind.invalidReportPeriod => l10n.systemConfigInvalidPeriod,
  };
}
