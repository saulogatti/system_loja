import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';

/// Faixa de destaque com o valor total da nota.
class InvoiceTotalBar extends StatelessWidget {
  const InvoiceTotalBar({required this.total, super.key});

  final double total;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    return Semantics(
      container: true,
      excludeSemantics: true,
      label: 'Valor Total: R\$ ${total.toStringAsFixed(2)}',
      child: LumenCard(
        glow: true,
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Valor Total:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: palette.textPrimary,
              ),
            ),
            Text(
              'R\$ ${total.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: palette.primary),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DoubleProperty('total', total));
  }
}
