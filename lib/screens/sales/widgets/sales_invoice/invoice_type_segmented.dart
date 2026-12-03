import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/invoice_type.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

/// Controle segmentado para tipo de nota (saída / entrada).
/// [invoiceType] - Tipo de nota atual.
/// [onChanged] - Callback para quando o tipo de nota mudar.
class InvoiceTypeSegmented extends StatelessWidget {
  const InvoiceTypeSegmented({required this.invoiceType, required this.onChanged, super.key});
  final InvoiceType invoiceType;
  final ValueChanged<InvoiceType> onChanged;

  static const List<InvoiceType> _types = [InvoiceType.exit, InvoiceType.entry];

  @override
  Widget build(BuildContext context) => LumenSegmentedControl(
    items: [
      LumenTabItem(label: context.l10n.salesTypeExit, icon: Icons.arrow_upward),
      LumenTabItem(label: context.l10n.salesTypeEntry, icon: Icons.arrow_downward),
    ],
    selectedIndex: _types.indexOf(invoiceType),
    onChanged: (index) => onChanged(_types[index]),
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(EnumProperty<InvoiceType>('invoiceType', invoiceType));
    properties.add(ObjectFlagProperty<ValueChanged<InvoiceType>>.has('onChanged', onChanged));
  }
}
