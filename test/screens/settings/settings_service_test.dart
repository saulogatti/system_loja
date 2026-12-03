import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/settings/app_language.dart';
import 'package:system_loja/data/entry/app_settings_entry.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/settings/settings_service.dart';

void main() {
  group('SettingsService.updateLanguage', () {
    for (final (idioma, locale) in [
      (AppLanguage.system, null),
      (AppLanguage.portuguese, const Locale('pt')),
      (AppLanguage.english, const Locale('en')),
    ]) {
      test('$idioma vira locale $locale', () {
        final service = SettingsService.injection()..updateLanguage(AppLanguage.english);

        service.updateLanguage(idioma);

        expect(service.currentLocaleNotifier.value, locale);
      });
    }

    testWidgets('o app troca de idioma na hora, sem reiniciar', (tester) async {
      final service = SettingsService.injection();
      await tester.pumpWidget(
        ValueListenableBuilder<Locale?>(
          valueListenable: service.currentLocaleNotifier,
          builder: (context, locale, _) => MaterialApp(
            locale: locale,
            supportedLocales: AppL10n.supportedLocales,
            localizationsDelegates: AppL10n.delegates,
            home: Builder(builder: (context) => Text(context.l10n.settingsLanguageSystem)),
          ),
        ),
      );

      service.updateLanguage(AppLanguage.portuguese);
      await tester.pumpAndSettle();
      expect(find.text('Idioma do sistema'), findsOneWidget);

      service.updateLanguage(AppLanguage.english);
      await tester.pumpAndSettle();
      expect(find.text('System language'), findsOneWidget);
    });
  });

  group('AppSettingsEntry.idioma no JSON', () {
    test('configuração salva antes do seletor segue o sistema', () {
      expect(AppSettingsEntry.fromJson({}).idioma, AppLanguage.system);
    });

    test('valor desconhecido segue o sistema', () {
      expect(AppSettingsEntry.fromJson({'idioma': 'klingon'}).idioma, AppLanguage.system);
    });

    test('ida e volta mantém o idioma', () {
      const entry = AppSettingsEntry(idioma: AppLanguage.english);
      expect(AppSettingsEntry.fromJson(entry.toJson()).idioma, AppLanguage.english);
    });
  });
}
