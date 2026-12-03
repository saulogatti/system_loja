import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/invoice.dart';
import 'package:system_loja/screens/utils/extension_date_time.dart';

class InvoiceCard extends StatelessWidget {
  const InvoiceCard({required this.invoice, required this.onTap, super.key});
  final Invoice invoice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final itemCount = invoice.data.items.length;
    final itemText = itemCount == 1 ? '1 item' : '$itemCount itens';
    final formattedValue = invoice.data.totalValue.toStringAsFixed(2);
    final semanticLabel =
        'Nota Fiscal ${invoice.data.invoiceNumber}, '
        'Cliente: ${invoice.data.personDisplayName}, '
        'Data: ${invoice.registrationDate.toFormattedDate()}, '
        '$itemText, Valor total: R\$ $formattedValue';

    final palette = LumenThemeExt.of(context).palette;

    return Semantics(
      container: true,
      button: true,
      label: semanticLabel,
      onTap: onTap,
      onTapHint: 'Ver detalhes da nota fiscal',
      excludeSemantics: true,
      child: LumenCard(
        onTap: onTap,
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: palette.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.receipt_long, size: 28, color: palette.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'NF ${invoice.data.invoiceNumber}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: palette.textPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'ID: ${invoice.id}',
                        style: TextStyle(fontSize: 12, color: palette.textSecondary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.person_outline, size: 16, color: palette.textSecondary),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        invoice.data.personDisplayName,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: palette.textPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
                Text(
                  invoice.registrationDate.toFormattedDate(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: palette.textPrimary,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.shopping_cart_outlined, size: 16, color: palette.textSecondary),
                        const SizedBox(width: 4),
                        Text(
                          '${invoice.data.items.length} ${invoice.data.items.length == 1 ? 'item' : 'itens'}',
                          style: TextStyle(fontSize: 13, color: palette.textSecondary),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      decoration: BoxDecoration(
                        color: palette.primary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'R\$ ${invoice.data.totalValue.toStringAsFixed(2)}',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: palette.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Invoice>('invoice', invoice));
    properties.add(ObjectFlagProperty<VoidCallback>.has('onTap', onTap));
  }
}
