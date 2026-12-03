import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Símbolo da moeda do app. A moeda é sempre o real; o idioma muda só a forma do número.
const String currencySymbol = r'R$';

/// Formata [value] em reais no padrão do idioma [locale] (`pt`: `R$ 1.234,50`; `en`: `R$1,234.50`).
String formatCurrency(num value, String locale) =>
    NumberFormat.currency(locale: locale, symbol: currencySymbol, decimalDigits: 2).format(value);

/// Formata data e hora no padrão do idioma [locale] (`pt`: `15/10/2023 14:30`; `en`: `10/15/2023 14:30`).
///
/// Com [seconds], inclui os segundos.
String formatDateTime(DateTime value, String locale, {bool seconds = false}) {
  final format = DateFormat.yMd(locale);
  return (seconds ? format.add_Hms() : format.add_Hm()).format(value);
}

/// Formatação de valores no idioma da tela.
extension LocaleFormatContext on BuildContext {
  String get _localeTag => Localizations.localeOf(this).toLanguageTag();

  /// Valor em reais no idioma da tela. Ver [formatCurrency].
  String formatCurrency(num value) => _formatCurrency(value, _localeTag);

  /// Data e hora no idioma da tela. Ver [formatDateTime].
  String formatDateTime(DateTime value, {bool seconds = false}) =>
      _formatDateTime(value, _localeTag, seconds: seconds);
}

// Apelidos das funções de topo: dentro da extensão, os métodos de mesmo nome as escondem.
const _formatCurrency = formatCurrency;
const _formatDateTime = formatDateTime;
