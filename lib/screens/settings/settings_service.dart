import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/interface/i_settings_service.dart';
import 'package:system_loja/core/settings/app_language.dart';
import 'package:system_loja/core/settings/enum_color_app_theme_settings.dart';
import 'package:system_loja/screens/configuracoes/settings_screen.dart';
import 'package:system_loja/screens/settings/app_theme.dart';

/// Serviço de tema e idioma da aplicação (claro/escuro, cor-semente e idioma).
///
/// {@category servicos}
/// {@subCategory Sistema}
///
/// Implementa [ISettingsService] e notifica a UI via [currentThemeNotifier]
/// e [currentLocaleNotifier].
class SettingsService implements ISettingsService {
  SettingsService.injection();
  ValueNotifier<ThemeData> currentThemeNotifier = ValueNotifier<ThemeData>(
    AppTheme.light(seedColor: EnumColorAppThemeSettings.azul.color),
  );

  /// Idioma do `MaterialApp`; `null` segue o idioma do sistema operacional.
  final ValueNotifier<Locale?> currentLocaleNotifier = ValueNotifier<Locale?>(null);
  ThemeData _appTheme = AppTheme.light(seedColor: EnumColorAppThemeSettings.azul.color);
  bool _temaEscuro = false;
  ThemeData get currentTheme => currentThemeNotifier.value;
  bool get temaEscuro => _temaEscuro;
  @override
  void updateSettings(EnumColorAppThemeSettings corPrimaria, {bool temaEscuro = false}) {
    if (temaEscuro) {
      _appTheme = AppTheme.dark(seedColor: corPrimaria.color);
    } else {
      _appTheme = AppTheme.light(seedColor: corPrimaria.color);
    }
    _temaEscuro = temaEscuro;
    currentThemeNotifier.value = _appTheme;
  }

  @override
  void updateLanguage(AppLanguage idioma) {
    final languageCode = idioma.languageCode;
    currentLocaleNotifier.value = languageCode == null ? null : Locale(languageCode);
  }
}
