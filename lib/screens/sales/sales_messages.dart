import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/sales/cubit/sales_invoice_state.dart';
import 'package:system_loja/screens/sales/cubit/sales_state.dart';

/// Frase traduzida de cada [SalesInvoiceMessage] do formulário de nota.
extension SalesInvoiceMessageText on SalesInvoiceMessage {
  String text(AppLocalizations l10n) => switch (this) {
    SalesInvoiceInsufficientStock(:final available) => l10n.salesInsufficientStock(available),
    SalesInvoiceNoItems() => l10n.salesAddAtLeastOneItem,
    SalesInvoicePersonRequired() => l10n.salesPersonRequired,
    SalesInvoicePaymentMethodRequired() => l10n.salesPaymentMethodRequired,
    SalesInvoiceSaveError(:final detail) => detail,
  };
}

/// Frase traduzida de um erro de carga de vendas.
///
/// Erro vindo do repositório usa [repositoryFallback], que envolve o `detail` cru.
String salesErrorText(
  AppLocalizations l10n, {
  required SalesErrorKind kind,
  required String detail,
  required String Function(String detail) repositoryFallback,
}) => switch (kind) {
  SalesErrorKind.repository => repositoryFallback(detail),
  SalesErrorKind.loadCustomers => l10n.salesLoadCustomersError(detail),
  SalesErrorKind.loadSales => l10n.salesLoadSalesError(detail),
  SalesErrorKind.loadCompanies => l10n.salesLoadCompaniesError(detail),
  SalesErrorKind.loadProducts => l10n.salesLoadProductsError(detail),
};
