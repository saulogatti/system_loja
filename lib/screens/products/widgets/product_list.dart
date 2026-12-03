import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/locale_format.dart';
import 'package:system_loja/screens/widgets/card_list_item.dart';
import 'package:system_loja/screens/widgets/empty_widget.dart';

/// Widget da lista de produtos cadastrados
///
/// Exibe os produtos em formato de lista com cards ou mensagem quando vazio.
class ProductList extends StatelessWidget {
  const ProductList({required this.products, required this.onProductTap, super.key});

  /// Espaçamento padrão entre título e lista
  static const double _defaultSpacing = 16;
  static const SliverGridDelegateWithMaxCrossAxisExtent _gridDelegate =
      SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 350,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 132,
      );

  final List<Product> products;
  final Function(Product) onProductTap;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        context.l10n.productsListTitle,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: _defaultSpacing),
      if (products.isEmpty)
        EmptyWidget(
          message: context.l10n.productsEmptyTitle,
          subMessage: context.l10n.productsEmptyMessage,
          icon: Icons.inventory_2_outlined,
          semanticLabel: context.l10n.productsEmptySemantics,
        )
      else
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.only(bottom: 16),
            gridDelegate: _gridDelegate,
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return CardListItem(
                colorAvatar: Theme.of(context).colorScheme.primaryContainer,
                title: product.name,
                subTitle: context.l10n.productsItemSubtitle(
                  product.code,
                  context.formatCurrency(product.price),
                  product.stockQuantity,
                ),
                margin: EdgeInsets.zero,
                onTap: () => onProductTap(product),
              );
            },
          ),
        ),
    ],
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IterableProperty<Product>('products', products));
    properties.add(ObjectFlagProperty<Function(Product)>.has('onProductTap', onProductTap));
  }
}
