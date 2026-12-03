import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

enum GridSortOrder { recentes, antigos }

class GridSortSegmentedControl extends StatelessWidget {
  const GridSortSegmentedControl({required this.current, required this.onChanged, super.key});
  final GridSortOrder current;
  final ValueChanged<GridSortOrder> onChanged;

  @override
  Widget build(BuildContext context) => LumenSegmentedControl(
    items: [
      LumenTabItem(label: context.l10n.analyticsSortRecent, icon: Icons.schedule),
      LumenTabItem(label: context.l10n.analyticsSortOldest, icon: Icons.history),
    ],
    selectedIndex: GridSortOrder.values.indexOf(current),
    onChanged: (index) => onChanged(GridSortOrder.values[index]),
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(EnumProperty<GridSortOrder>('current', current));
    properties.add(ObjectFlagProperty<ValueChanged<GridSortOrder>>.has('onChanged', onChanged));
  }
}
