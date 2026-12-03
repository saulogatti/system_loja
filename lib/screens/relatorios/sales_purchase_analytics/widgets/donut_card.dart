import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/locale_format.dart';
import 'package:system_loja/screens/widgets/empty_widget.dart';

class SalesPurchaseDonutCard extends StatelessWidget {
  const SalesPurchaseDonutCard({required this.totalSales, required this.totalPurchases, super.key});
  final double totalSales;
  final double totalPurchases;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final total = totalSales + totalPurchases;
    final salesPct = total <= 0 ? 0.0 : totalSales / total;
    final purchasesPct = total <= 0 ? 0.0 : totalPurchases / total;
    final emptyMessage = l10n.analyticsChartNoValues;

    final semanticLabel = total <= 0
        ? l10n.analyticsDonutSemanticEmpty(emptyMessage)
        : l10n.analyticsDonutSemantic(
            context.formatCurrency(total),
            context.formatCurrency(totalSales),
            (salesPct * 100).toStringAsFixed(0),
            context.formatCurrency(totalPurchases),
            (purchasesPct * 100).toStringAsFixed(0),
          );

    final palette = LumenThemeExt.of(context).palette;

    return Semantics(
      button: true,
      container: true,
      excludeSemantics: true,
      label: semanticLabel,
      hint: l10n.analyticsDonutZoom,
      onTap: () => _openZoom(context),
      onTapHint: l10n.analyticsDonutZoom,
      child: LumenTooltip(
        message: l10n.analyticsDonutZoom,
        child: LumenCard(
          onTap: () => _openZoom(context),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.donut_large, color: palette.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.analyticsDonutTitle,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Icon(Icons.zoom_in, color: palette.textMuted),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  SizedBox(
                    width: 140,
                    height: 140,
                    child: CustomPaint(
                      painter: _DonutPainter(
                        salesFraction: salesPct,
                        purchasesFraction: purchasesPct,
                        salesColor: palette.success,
                        purchasesColor: palette.warning,
                        trackColor: palette.surfaceOutline,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              context.formatCurrency(total),
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.fieldTotal,
                              style: TextStyle(fontSize: 12, color: palette.textMuted),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      children: [
                        _DonutLegendLine(
                          color: palette.success,
                          title: l10n.analyticsSales,
                          value: totalSales,
                          percent: salesPct,
                        ),
                        const SizedBox(height: 10),
                        _DonutLegendLine(
                          color: palette.warning,
                          title: l10n.analyticsPurchases,
                          value: totalPurchases,
                          percent: purchasesPct,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (total <= 0) ...[
                const SizedBox(height: 10),
                EmptyWidget(
                  message: emptyMessage,
                  icon: Icons.pie_chart_outline,
                  semanticLabel: emptyMessage,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DoubleProperty('totalSales', totalSales));
    properties.add(DoubleProperty('totalPurchases', totalPurchases));
  }

  Future<void> _openZoom(BuildContext context) => showLumenDialog<void>(
    context: context,
    title: context.l10n.analyticsDonutTitle,
    content: _DonutZoomContent(totalSales: totalSales, totalPurchases: totalPurchases),
    actions: [
      Builder(
        builder: (dialogContext) => LumenButton.ghost(
          label: dialogContext.l10n.actionClose,
          onPressed: () => Navigator.of(dialogContext).pop(),
        ),
      ),
    ],
  );
}

class _DonutLegendLine extends StatelessWidget {
  const _DonutLegendLine({
    required this.color,
    required this.title,
    required this.value,
    required this.percent,
  });
  final Color color;
  final String title;
  final double value;
  final double percent;

  @override
  Widget build(BuildContext context) {
    final pctText = (percent * 100).clamp(0, 100).toStringAsFixed(0);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 12,
          height: 12,
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              Text(
                context.l10n.analyticsValueWithPercent(context.formatCurrency(value), pctText),
                style: TextStyle(color: LumenThemeExt.of(context).palette.textMuted, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(ColorProperty('color', color));
    properties.add(StringProperty('title', title));
    properties.add(DoubleProperty('value', value));
    properties.add(DoubleProperty('percent', percent));
  }
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter({
    required this.salesFraction,
    required this.purchasesFraction,
    required this.salesColor,
    required this.purchasesColor,
    required this.trackColor,
  });
  final double salesFraction;
  final double purchasesFraction;
  final Color salesColor;
  final Color purchasesColor;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = rect.center;
    final radius = math.min(size.width, size.height) / 2;

    final stroke = math.max(10, radius * 0.18).toDouble();
    final basePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = trackColor.withValues(alpha: 0.35);

    canvas.drawCircle(center, radius - stroke / 2, basePaint);

    final total = salesFraction + purchasesFraction;
    if (total <= 0) {
      return;
    }

    const startAngle = -math.pi / 2;
    final sweepSales = (salesFraction / total).clamp(0.0, 1.0) * math.pi * 2;
    final sweepPurchases = (purchasesFraction / total).clamp(0.0, 1.0) * math.pi * 2;

    final arcRect = Rect.fromCircle(center: center, radius: radius - stroke / 2);
    final salesPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = salesColor;
    final purchasesPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = purchasesColor;

    if (sweepSales > 0) {
      canvas.drawArc(arcRect, startAngle, sweepSales, false, salesPaint);
    }

    if (sweepPurchases > 0) {
      canvas.drawArc(arcRect, startAngle + sweepSales, sweepPurchases, false, purchasesPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      oldDelegate.salesFraction != salesFraction ||
      oldDelegate.purchasesFraction != purchasesFraction ||
      oldDelegate.salesColor != salesColor ||
      oldDelegate.purchasesColor != purchasesColor ||
      oldDelegate.trackColor != trackColor;
}

class _DonutZoomContent extends StatelessWidget {
  const _DonutZoomContent({required this.totalSales, required this.totalPurchases});
  final double totalSales;
  final double totalPurchases;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = LumenThemeExt.of(context).palette;
    final total = totalSales + totalPurchases;
    final salesPct = total <= 0 ? 0.0 : totalSales / total;
    final purchasesPct = total <= 0 ? 0.0 : totalPurchases / total;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: SizedBox(
            width: 320,
            height: 320,
            child: CustomPaint(
              painter: _DonutPainter(
                salesFraction: salesPct,
                purchasesFraction: purchasesPct,
                salesColor: palette.success,
                purchasesColor: palette.warning,
                trackColor: palette.surfaceOutline,
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.formatCurrency(total),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                    ),
                    const SizedBox(height: 2),
                    Text(l10n.fieldTotal, style: TextStyle(fontSize: 12, color: palette.textMuted)),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        _DonutLegendLine(
          color: palette.success,
          title: l10n.analyticsSales,
          value: totalSales,
          percent: salesPct,
        ),
        const SizedBox(height: 10),
        _DonutLegendLine(
          color: palette.warning,
          title: l10n.analyticsPurchases,
          value: totalPurchases,
          percent: purchasesPct,
        ),
        if (total <= 0) ...[
          const SizedBox(height: 12),
          EmptyWidget(
            message: l10n.analyticsChartNoValues,
            icon: Icons.pie_chart_outline,
            semanticLabel: l10n.analyticsChartNoValues,
          ),
        ],
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DoubleProperty('totalSales', totalSales));
    properties.add(DoubleProperty('totalPurchases', totalPurchases));
  }
}
