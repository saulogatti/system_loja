import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/utils/locale_format.dart';

import '../../support/localized_app.dart';

// Sem initializeDateFormatting de propósito: no app, quem carrega os dados de data do
// idioma são os delegates do Material (AppL10n.delegates), como aqui.
void main() {
  for (final (locale, date, money) in [
    (const Locale('pt'), '15/10/2023 14:30', '$currencySymbol 1.234,50'),
    (const Locale('en'), '10/15/2023 14:30', r'R$1,234.50'),
  ]) {
    testWidgets('formata no idioma da tela ($locale)', (tester) async {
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

      expect(captured.formatDateTime(DateTime(2023, 10, 15, 14, 30)), date);
      expect(captured.formatCurrency(1234.5), money);
    });
  }
}
