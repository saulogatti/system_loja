import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/locale_format.dart';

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
      label: context.l10n.salesTotalSemantic(context.formatCurrency(total)),
      child: LumenCard(
        glow: true,
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.l10n.salesTotalValueColon,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: palette.textPrimary,
              ),
            ),
            Text(
              context.formatCurrency(total),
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
