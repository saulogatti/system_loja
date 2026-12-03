import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/widgets/read_only_date_field.dart';

/// Texto dos controladores dos campos, na ordem da tela.
List<String> _fieldTexts(WidgetTester tester) => tester
    .widgetList<TextField>(find.byType(TextField))
    .map((field) => field.controller!.text)
    .toList();

void main() {
  // Usado pelos formulários de cliente e empresa (cadastro e última atualização).
  testWidgets('acompanha a troca de idioma com o formulário montado', (tester) async {
    final locale = ValueNotifier(const Locale('pt'));
    addTearDown(locale.dispose);
    final date = DateTime(2023, 1, 5, 9, 5);

    await tester.pumpWidget(
      ValueListenableBuilder<Locale>(
        valueListenable: locale,
        builder: (context, value, _) => MaterialApp(
          locale: value,
          supportedLocales: AppL10n.supportedLocales,
          localizationsDelegates: AppL10n.delegates,
          home: Scaffold(
            body: Column(
              children: [
                ReadOnlyDateField(label: 'Data de cadastro', date: date),
                ReadOnlyDateField(label: 'Última atualização', date: date),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(_fieldTexts(tester), ['05/01/2023 09:05', '05/01/2023 09:05']);

    locale.value = const Locale('en');
    await tester.pumpAndSettle();
    expect(_fieldTexts(tester), ['1/5/2023 09:05', '1/5/2023 09:05']);
  });
}
