import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/screens/l10n/app_localizations.dart';
import 'package:system_loja/screens/products/cubit/product_state.dart';
import 'package:system_loja/screens/utils/repository_error_text.dart';

/// Traduz o erro de produtos emitido pelo cubit.
///
/// `error` é o erro tipado do repositório (traduzido por `RepositoryErrorText`);
/// `detail` só serve a [ProductErrorKind.findNotImplemented] (nome do produto).
extension ProductErrorKindMessage on ProductErrorKind {
  /// Frase pronta para o idioma de [l10n].
  String message(AppLocalizations l10n, {RepositoryError? error, String? detail}) => switch (this) {
    ProductErrorKind.repository => error?.text(l10n) ?? '',
    ProductErrorKind.addFailed => l10n.productsAddFailed,
    ProductErrorKind.findNotImplemented => l10n.productsFindNotImplemented(detail ?? ''),
  };
}
