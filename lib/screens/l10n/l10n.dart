import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/widget_previews.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/app_localizations.dart';

export 'package:system_loja/screens/l10n/app_localizations.dart';

/// Traduções para `@Preview`, em português.
PreviewLocalizationsData previewLocalizations() => const PreviewLocalizationsData(
  locale: Locale('pt'),
  supportedLocales: AppL10n.supportedLocales,
  localizationsDelegates: AppL10n.delegates,
);

/// Configuração de idiomas da camada de telas.
///
/// Os textos ficam em `app_pt.arb` (base) e `app_en.arb`; `flutter gen-l10n` gera
/// [AppLocalizations]. Os delegates do Material vêm do `material_ui`, que é o
/// Material usado pelo app, e não de `flutter_localizations`: por isso não se usa
/// `AppLocalizations.localizationsDelegates`.
abstract final class AppL10n {
  /// Idiomas suportados. O primeiro é o padrão quando o idioma do sistema não está na lista.
  static const List<Locale> supportedLocales = [Locale('pt'), Locale('en')];

  /// Delegates de tradução do app e do Material/Cupertino/Widgets.
  static const List<LocalizationsDelegate<Object?>> delegates = [
    AppLocalizations.delegate,
    ...GlobalMaterialLocalizations.delegates,
    ...GlobalCupertinoLocalizations.delegates,
  ];
}

/// Acesso curto às traduções: `context.l10n.actionSave`.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
