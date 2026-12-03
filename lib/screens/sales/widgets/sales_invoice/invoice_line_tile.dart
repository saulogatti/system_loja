import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/sales/models/invoice_line_entry.dart';

/// Cartão de linha de item na lista da nota.
/// [InvoiceLineEntry] - Objeto que representa uma linha de item na nota.
/// [onDelete] - Callback para deletar a linha de item.
class InvoiceLineTile extends StatelessWidget {
  const InvoiceLineTile({required this.entry, required this.onDelete, super.key});
  final InvoiceLineEntry entry;

  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final product = entry.product;
    final palette = LumenThemeExt.of(context).palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: LumenCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Semantics(
          label: '${product.name}, ${entry.quantity} vezes R\$ ${product.price.toStringAsFixed(2)}',
          child: LumenListTile(
            title: product.name,
            subtitle: '${entry.quantity}x R\$ ${product.price.toStringAsFixed(2)}',
            trailing: LumenIconButton.ghost(
              tooltip: 'Remover ${product.name}',
              icon: Icons.delete,
              accentColor: palette.danger,
              onPressed: () {
                showLumenDialog<void>(
                  context: context,
                  title: 'Confirmar Remoção',
                  content: Text('Tem certeza que deseja remover ${product.name} da nota?'),
                  actions: [
                    LumenButton.outline(
                      label: 'Cancelar',
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    LumenButton.danger(
                      label: 'Remover',
                      onPressed: () {
                        Navigator.of(context).pop();
                        onDelete();
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<InvoiceLineEntry>('entry', entry));
    properties.add(ObjectFlagProperty<VoidCallback>.has('onDelete', onDelete));
  }
}
