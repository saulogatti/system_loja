import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

import '../../support/localized_app.dart';

Set<String> _arbKeys(String path) {
  final json = jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
  return json.keys.where((key) => !key.startsWith('@')).toSet();
}

void main() {
  test('app_pt.arb e app_en.arb têm as mesmas chaves', () {
    final pt = _arbKeys('lib/screens/l10n/app_pt.arb');
    final en = _arbKeys('lib/screens/l10n/app_en.arb');

    expect(pt.difference(en), isEmpty, reason: 'faltam em app_en.arb');
    expect(en.difference(pt), isEmpty, reason: 'sobram em app_en.arb');
  });

  test('português é o primeiro idioma suportado (padrão)', () {
    expect(AppL10n.supportedLocales.first, const Locale('pt'));
  });

  for (final (locale, cancel, appTitle) in [
    (const Locale('pt'), 'Cancelar', 'Sistema de Gerenciamento de Loja'),
    (const Locale('en'), 'Cancel', 'Store Management System'),
  ]) {
    testWidgets('carrega textos do app e do Material em $locale', (tester) async {
      late BuildContext captured;
      await tester.pumpWidget(
        localizedApp(
          Builder(
            builder: (context) {
              captured = context;
              return const SizedBox();
            },
          ),
          locale: locale,
        ),
      );

      expect(captured.l10n.appTitle, appTitle);
      expect(captured.l10n.actionCancel, cancel);
      // Delegates do material_ui (não do flutter_localizations) respondem no mesmo idioma.
      expect(
        MaterialLocalizations.of(captured).cancelButtonLabel.toLowerCase(),
        cancel.toLowerCase(),
      );
    });
  }

  testWidgets('idioma fora da lista cai no português', (tester) async {
    late BuildContext captured;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        supportedLocales: AppL10n.supportedLocales,
        localizationsDelegates: AppL10n.delegates,
        home: Builder(
          builder: (context) {
            captured = context;
            return const SizedBox();
          },
        ),
      ),
    );

    expect(captured.l10n.actionSave, 'Salvar');
  });
}
