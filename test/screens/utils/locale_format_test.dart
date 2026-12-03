import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:system_loja/screens/utils/locale_format.dart';

void main() {
  setUpAll(initializeDateFormatting);

  group('formatDateTime', () {
    test('pt: dia/mês/ano e hora com zeros à esquerda', () {
      expect(formatDateTime(DateTime(2023, 10, 15, 14, 30), 'pt'), '15/10/2023 14:30');
      expect(formatDateTime(DateTime(2023, 1, 5, 9, 5), 'pt'), '05/01/2023 09:05');
      expect(formatDateTime(DateTime(2023, 12, 31, 23, 59), 'pt'), '31/12/2023 23:59');
      expect(formatDateTime(DateTime(2024), 'pt'), '01/01/2024 00:00');
      expect(formatDateTime(DateTime(2024, 2, 29, 12), 'pt'), '29/02/2024 12:00');
    });

    test('pt com segundos', () {
      expect(
        formatDateTime(DateTime(2023, 10, 15, 14, 30, 7), 'pt', seconds: true),
        '15/10/2023 14:30:07',
      );
    });

    test('en: mês/dia/ano', () {
      expect(formatDateTime(DateTime(2023, 10, 15, 14, 30), 'en'), '10/15/2023 14:30');
    });
  });

  group('formatCurrency', () {
    // O pt separa símbolo e número com espaço inseparável (U+00A0).
    test('pt: vírgula decimal e ponto de milhar', () {
      expect(formatCurrency(10.5, 'pt'), '$currencySymbol 10,50');
      expect(formatCurrency(1234.5, 'pt'), '$currencySymbol 1.234,50');
      expect(formatCurrency(0, 'pt'), '$currencySymbol 0,00');
    });

    test('en: ponto decimal, mesmo símbolo do real', () {
      expect(formatCurrency(1234.5, 'en'), r'R$1,234.50');
    });

    test('arredonda para duas casas', () {
      expect(formatCurrency(10.005, 'en'), r'R$10.01');
      expect(formatCurrency(-3.2, 'pt'), '-$currencySymbol 3,20');
    });
  });
}
