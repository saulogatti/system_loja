import 'package:system_loja/core/interface/i_configuration_repository.dart';
import 'package:system_loja/core/settings/app_language.dart';
import 'package:system_loja/core/settings/enum_color_app_theme_settings.dart';

/// Contrato de tema e idioma da aplicação (cor primária, modo claro/escuro e idioma).
///
/// {@category contratos}
/// {@subCategory Sistema}
///
/// Notifica listeners para atualizar a UI. Persistência das preferências
/// fica em [IConfigurationRepository].
///
/// Resolver com `appInjection.get<ISettingsService>()`.
///
/// ```dart
/// final service = appInjection.get<ISettingsService>();
/// service.updateSettings(EnumColorAppThemeSettings.blue, temaEscuro: true);
/// ```
///
/// Veja também:
/// - [EnumColorAppThemeSettings] — paleta disponível
abstract interface class ISettingsService {
  /// Atualiza as configurações de tema da aplicação.
  ///
  /// As mudanças são aplicadas imediatamente e notificam todos os
  /// listeners para atualização da interface.
  ///
  /// Parâmetros:
  /// - [corPrimaria]: Cor primária do tema (blue, green, red, etc.)
  /// - [temaEscuro]: Define se o tema escuro está ativo (true) ou tema claro (false)
  void updateSettings(EnumColorAppThemeSettings corPrimaria, {bool temaEscuro = false});

  /// Troca o idioma do app na hora, sem reiniciar.
  ///
  /// [AppLanguage.system] volta a seguir o idioma do sistema operacional.
  void updateLanguage(AppLanguage idioma);
}
