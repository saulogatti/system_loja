import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/invoice_type.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

/// Diálogo para informar a quantidade de um produto.
///
/// A quantidade começa em 1 e é ajustada com um [LumenQuantityStepper]. Em
/// notas de saída ([InvoiceType.exit]) ela não pode passar do estoque.
/// Devolve a quantidade escolhida via `context.router.maybePop`.
class InvoiceQuantityDialog extends StatefulWidget {
  const InvoiceQuantityDialog({required this.product, required this.invoiceType, super.key});
  final Product product;

  final InvoiceType invoiceType;

  @override
  State<InvoiceQuantityDialog> createState() => _InvoiceQuantityDialogState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Product>('product', product));
    properties.add(EnumProperty<InvoiceType>('invoiceType', invoiceType));
  }
}

class _InvoiceQuantityDialogState extends State<InvoiceQuantityDialog> {
  static const int _minQuantity = 1;

  int _quantity = _minQuantity;

  bool get _isExit => widget.invoiceType == InvoiceType.exit;

  /// Em saída o limite é o estoque; em entrada não há limite.
  int? get _maxQuantity => _isExit ? widget.product.stockQuantity : null;

  bool get _hasAvailableQuantity => _maxQuantity == null || _maxQuantity! >= _minQuantity;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final product = widget.product;
    final palette = LumenThemeExt.of(context).palette;
    final stockText = _isExit
        ? l10n.salesStockAvailable(product.stockQuantity)
        : l10n.salesStockCurrent(product.stockQuantity);

    return LumenDialog(
      title: l10n.salesQuantityTitle(product.name),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: LumenQuantityStepper(
              value: _quantity,
              min: _minQuantity,
              max: _maxQuantity,
              semanticLabel: l10n.salesQuantityLabel,
              onChanged: _hasAvailableQuantity
                  ? (value) => setState(() => _quantity = value)
                  : null,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _hasAvailableQuantity ? stockText : l10n.salesNoStockAvailable,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: _hasAvailableQuantity ? palette.textSecondary : palette.danger),
          ),
        ],
      ),
      actions: [
        LumenButton.outline(label: l10n.actionCancel, onPressed: () => context.router.maybePop()),
        LumenButton(
          label: l10n.actionOk,
          onPressed: _hasAvailableQuantity ? () => context.router.maybePop(_quantity) : null,
        ),
      ],
    );
  }
}
