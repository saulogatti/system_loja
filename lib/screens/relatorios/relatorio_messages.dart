import 'package:system_loja/screens/l10n/app_localizations.dart';
import 'package:system_loja/screens/relatorios/cubit/relatorio_state.dart';

/// Traduz o erro de carga dos relatórios emitido pelo cubit.
///
/// `detail` é o texto cru do repositório (em português, vem de domain e data).
extension RelatorioErrorKindMessage on RelatorioErrorKind {
  /// Frase pronta para o idioma de [l10n].
  String message(AppLocalizations l10n, String detail) => switch (this) {
    RelatorioErrorKind.categories => l10n.reportsLoadCategoriesError(detail),
    RelatorioErrorKind.entryInvoices => l10n.reportsLoadEntryInvoicesError(detail),
    RelatorioErrorKind.exitInvoices => l10n.reportsLoadExitInvoicesError(detail),
    RelatorioErrorKind.products => l10n.reportsLoadProductsError(detail),
  };
}
