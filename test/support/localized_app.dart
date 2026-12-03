import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

/// Idioma padrão dos testes: o português, base das traduções.
const Locale testLocale = Locale('pt');

/// Traduções do app em [locale], para testes que não montam widgets (validadores).
AppLocalizations testL10n([Locale locale = testLocale]) => lookupAppLocalizations(locale);

/// [MaterialApp] com as traduções do app, como em `main.dart`, e [child] num [Scaffold].
///
/// Sem `locale` fixo o teste rodaria em `en_US` e os textos sairiam em inglês.
Widget localizedApp(Widget child, {Locale locale = testLocale}) => MaterialApp(
  locale: locale,
  supportedLocales: AppL10n.supportedLocales,
  localizationsDelegates: AppL10n.delegates,
  home: Scaffold(body: child),
);
