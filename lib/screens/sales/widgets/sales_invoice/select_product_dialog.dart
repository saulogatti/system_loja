import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/locale_format.dart';
import 'package:system_loja/screens/widgets/empty_widget.dart';

/// Diálogo para escolher um produto na nota fiscal.
/// [products] - Lista de produtos disponíveis.
class SelectProductDialog extends StatelessWidget {
  const SelectProductDialog({required this.products, super.key});
  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;

    return LumenDialog(
      title: context.l10n.salesSelectProductTitle,
      content: SizedBox(
        width: double.maxFinite,
        child: products.isEmpty
            ? EmptyWidget(
                message: context.l10n.salesNoProductsAvailable,
                subMessage: context.l10n.salesNoProductsToAdd,
                icon: Icons.inventory_2_outlined,
                semanticLabel: context.l10n.salesNoProductsSemantic,
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final product in products) _buildProductTile(context, product, palette),
                ],
              ),
      ),
      actions: [
        LumenButton.outline(
          label: context.l10n.actionCancel,
          onPressed: () => context.router.maybePop(),
        ),
      ],
    );
  }

  Widget _buildProductTile(BuildContext context, Product product, LumenPalette palette) {
    final Color stockColor;
    final IconData stockIcon;

    if (product.stockQuantity == 0) {
      stockColor = palette.danger;
      stockIcon = Icons.remove_shopping_cart;
    } else if (product.stockQuantity <= 5) {
      stockColor = palette.warning;
      stockIcon = Icons.warning_amber;
    } else {
      stockColor = palette.primary;
      stockIcon = Icons.add_circle_outline;
    }

    final l10n = context.l10n;
    final price = context.formatCurrency(product.price);

    return Semantics(
      button: true,
      label: l10n.salesAddProductSemantic(product.name, price, product.stockQuantity),
      onTapHint: l10n.salesAddProductHint,
      onTap: () => context.router.maybePop(product),
      excludeSemantics: true,
      child: LumenListTile(
        title: product.name,
        subtitle: l10n.salesProductSubtitle(price, product.stockQuantity),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(stockIcon, color: stockColor),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right, color: palette.textSecondary),
          ],
        ),
        onTap: () => context.router.maybePop(product),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IterableProperty<Product>('products', products));
  }
}
