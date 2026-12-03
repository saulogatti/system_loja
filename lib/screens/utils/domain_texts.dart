import 'package:system_loja/core/models/default/authorization_level.dart';
import 'package:system_loja/core/settings/enum_color_app_theme_settings.dart';
import 'package:system_loja/core/utils/string_extensions.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

/// Texto traduzido de um [PasswordIssue].
extension PasswordIssueText on PasswordIssue {
  String text(AppLocalizations l10n) => switch (this) {
    PasswordIssue.empty => l10n.usersPasswordRequired,
    PasswordIssue.tooShort => l10n.validationPasswordTooShort(
      ValidateDataCustomer.minPasswordLength,
    ),
    PasswordIssue.missingUppercase => l10n.validationPasswordNoUppercase,
    PasswordIssue.missingLowercase => l10n.validationPasswordNoLowercase,
    PasswordIssue.missingDigit => l10n.validationPasswordNoDigit,
  };
}

/// Nome traduzido de um [AuthorizationLevel].
extension AuthorizationLevelText on AuthorizationLevel {
  String text(AppLocalizations l10n) => switch (this) {
    AuthorizationLevel.administrador => l10n.usersLevelAdmin,
    AuthorizationLevel.usuarioComum => l10n.usersLevelCommon,
  };
}

/// Nome traduzido de uma cor do tema.
extension EnumColorAppThemeSettingsText on EnumColorAppThemeSettings {
  String text(AppLocalizations l10n) => switch (this) {
    EnumColorAppThemeSettings.azul => l10n.settingsColorBlue,
    EnumColorAppThemeSettings.verde => l10n.settingsColorGreen,
    EnumColorAppThemeSettings.laranka => l10n.settingsColorOrange,
    EnumColorAppThemeSettings.roxo => l10n.settingsColorPurple,
    EnumColorAppThemeSettings.vermelho => l10n.settingsColorRed,
    EnumColorAppThemeSettings.rosa => l10n.settingsColorPink,
    EnumColorAppThemeSettings.ciano => l10n.settingsColorCyan,
    EnumColorAppThemeSettings.indigo => l10n.settingsColorIndigo,
  };
}
