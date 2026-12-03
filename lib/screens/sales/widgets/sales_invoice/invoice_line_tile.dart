import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/sales/models/invoice_line_entry.dart';
import 'package:system_loja/screens/utils/locale_format.dart';

/// Cartão de linha de item na lista da nota.
/// [InvoiceLineEntry] - Objeto que representa uma linha de item na nota.
/// [onDelete] - Callback para deletar a linha de item.
class InvoiceLineTile extends StatelessWidget {
  const InvoiceLineTile({required this.entry, required this.onDelete, super.key});
  final InvoiceLineEntry entry;

  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final product = entry.product;
    final price = context.formatCurrency(product.price);
    final palette = LumenThemeExt.of(context).palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: LumenCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Semantics(
          label: l10n.salesLineSemantic(product.name, entry.quantity, price),
          child: LumenListTile(
            title: product.name,
            subtitle: l10n.salesLineSubtitle(entry.quantity, price),
            trailing: LumenIconButton.ghost(
              tooltip: l10n.actionRemoveItem(product.name),
              icon: Icons.delete,
              accentColor: palette.danger,
              onPressed: () {
                showLumenDialog<void>(
                  context: context,
                  title: l10n.salesConfirmRemovalTitle,
                  content: Text(l10n.salesConfirmRemovalMessage(product.name)),
                  actions: [
                    LumenButton.outline(
                      label: l10n.actionCancel,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    LumenButton.danger(
                      label: l10n.actionRemove,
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
