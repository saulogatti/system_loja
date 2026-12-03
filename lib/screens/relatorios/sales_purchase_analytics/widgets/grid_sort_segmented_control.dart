import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';

enum GridSortOrder { recentes, antigos }

class GridSortSegmentedControl extends StatelessWidget {
  const GridSortSegmentedControl({required this.current, required this.onChanged, super.key});
  final GridSortOrder current;
  final ValueChanged<GridSortOrder> onChanged;

  @override
  Widget build(BuildContext context) => LumenSegmentedControl(
    items: const [
      LumenTabItem(label: 'Recentes', icon: Icons.schedule),
      LumenTabItem(label: 'Antigos', icon: Icons.history),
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
