import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/relatorios/sales_purchase_analytics/bloc/sales_purchase_analytics_state.dart';
import 'package:system_loja/screens/utils/locale_format.dart';

class SummaryCards extends StatelessWidget {
  const SummaryCards({required this.state, super.key});
  final SalesPurchaseAnalyticsLoaded state;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: _SummaryCard(
            title: l10n.analyticsSales,
            value: state.totalSales,
            color: palette.success,
            icon: Icons.trending_up,
            isCurrency: true,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _SummaryCard(
            title: l10n.analyticsPurchases,
            value: state.totalPurchases,
            color: palette.warning,
            icon: Icons.shopping_cart,
            isCurrency: true,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _SummaryCard(
            title: l10n.analyticsProducts,
            value: state.totalProducts.toDouble(),
            color: palette.primary,
            icon: Icons.inventory,
            isCurrency: false,
          ),
        ),
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<SalesPurchaseAnalyticsLoaded>('state', state));
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
    required this.isCurrency,
  });
  final String title;
  final double value;
  final Color color;
  final IconData icon;

  /// Valor em reais (formatado no idioma da tela) ou contagem inteira.
  final bool isCurrency;

  @override
  Widget build(BuildContext context) {
    final textValue = isCurrency ? context.formatCurrency(value) : value.toStringAsFixed(0);

    return Semantics(
      container: true,
      excludeSemantics: true,
      label: context.l10n.labelWithValue(title, textValue),
      child: LumenCard(
        accent: color,
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(
              textValue,
              style: TextStyle(fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('title', title));
    properties.add(DoubleProperty('value', value));
    properties.add(ColorProperty('color', color));
    properties.add(DiagnosticsProperty<IconData>('icon', icon));
    properties.add(DiagnosticsProperty<bool>('isCurrency', isCurrency));
  }
}
