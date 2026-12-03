import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/relatorios/sales_purchase_analytics/bloc/sales_purchase_analytics_bloc.dart';
import 'package:system_loja/screens/relatorios/sales_purchase_analytics/bloc/sales_purchase_analytics_event.dart';
import 'package:system_loja/screens/widgets/empty_widget.dart';

class EmptyStateView extends StatelessWidget {
  const EmptyStateView({required this.grouping, super.key});
  final SalesPurchaseGrouping grouping;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final emptyMessage = switch (grouping) {
      SalesPurchaseGrouping.byDate => l10n.analyticsEmptyByDate,
      SalesPurchaseGrouping.byProduct => l10n.analyticsEmptyByProduct,
    };

    return EmptyWidget(
      message: emptyMessage,
      icon: Icons.bar_chart,
      semanticLabel: emptyMessage,
      action: LumenButton.outline(
        onPressed: () =>
            context.read<SalesPurchaseAnalyticsBloc>().add(const LoadSalesPurchaseAnalytics()),
        icon: Icons.refresh,
        label: l10n.analyticsReload,
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(EnumProperty<SalesPurchaseGrouping>('grouping', grouping));
  }
}

class ErrorStateView extends StatelessWidget {
  const ErrorStateView({required this.message, super.key});
  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, color: LumenThemeExt.of(context).palette.danger, size: 48),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          LumenButton(
            onPressed: () =>
                context.read<SalesPurchaseAnalyticsBloc>().add(const LoadSalesPurchaseAnalytics()),
            icon: Icons.refresh,
            label: context.l10n.actionRetry,
          ),
        ],
      ),
    ),
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('message', message));
  }
}
