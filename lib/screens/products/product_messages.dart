import 'package:system_loja/screens/l10n/app_localizations.dart';
import 'package:system_loja/screens/products/cubit/product_state.dart';

/// Traduz o erro de produtos emitido pelo cubit.
///
/// `detail` é o texto cru do repositório (em português, vem de domain e data).
extension ProductErrorKindMessage on ProductErrorKind {
  /// Frase pronta para o idioma de [l10n].
  String message(AppLocalizations l10n, String? detail) {
    final text = detail ?? '';
    return switch (this) {
      ProductErrorKind.add => l10n.productsAddError(text),
      ProductErrorKind.addFailed => l10n.productsAddFailed,
      ProductErrorKind.delete => l10n.productsDeleteError(text),
      ProductErrorKind.deleteReload => l10n.productsDeleteReloadError(text),
      ProductErrorKind.find => l10n.productsFindError(text),
      ProductErrorKind.findNotImplemented => l10n.productsFindNotImplemented(text),
      ProductErrorKind.load => l10n.productsLoadError(text),
      ProductErrorKind.update => l10n.productsUpdateError(text),
      ProductErrorKind.updateReload => l10n.productsUpdateReloadError(text),
    };
  }
}
