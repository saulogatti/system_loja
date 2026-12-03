import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/sales/cubit/sales_invoice_state.dart';
import 'package:system_loja/screens/utils/repository_error_text.dart';

/// Frase traduzida de cada [SalesInvoiceMessage] do formulário de nota.
extension SalesInvoiceMessageText on SalesInvoiceMessage {
  String text(AppLocalizations l10n) => switch (this) {
    SalesInvoiceInsufficientStock(:final available) => l10n.salesInsufficientStock(available),
    SalesInvoiceNoItems() => l10n.salesAddAtLeastOneItem,
    SalesInvoicePersonRequired() => l10n.salesPersonRequired,
    SalesInvoicePaymentMethodRequired() => l10n.salesPaymentMethodRequired,
    SalesInvoiceSaveError(:final error) => error.text(l10n),
  };
}
