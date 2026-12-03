import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/relatorios/sales_purchase_analytics/bloc/sales_purchase_analytics_bloc.dart';
import 'package:system_loja/screens/relatorios/sales_purchase_analytics/bloc/sales_purchase_analytics_event.dart';

class GroupingSegmentedControl extends StatelessWidget {
  const GroupingSegmentedControl({required this.current, super.key});
  final SalesPurchaseGrouping current;

  @override
  Widget build(BuildContext context) => LumenSegmentedControl(
    items: const [
      LumenTabItem(label: 'Por Data', icon: Icons.calendar_today),
      LumenTabItem(label: 'Por Produto', icon: Icons.inventory_2),
    ],
    selectedIndex: SalesPurchaseGrouping.values.indexOf(current),
    onChanged: (index) => context.read<SalesPurchaseAnalyticsBloc>().add(
      ChangeSalesPurchaseGrouping(SalesPurchaseGrouping.values[index]),
    ),
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(EnumProperty<SalesPurchaseGrouping>('current', current));
  }
}
