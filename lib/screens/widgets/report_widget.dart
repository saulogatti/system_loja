import 'package:flutter/foundation.dart';
import 'package:flutter/widget_previews.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';

@Preview()
Widget previewReportSelector() =>
    Center(child: ReportSelector(hasData: false, onAction: (action) async {}));

enum ReportAction { shareCsv, sharePdf, printPdf }

class ReportSelector extends StatelessWidget {
  const ReportSelector({required this.hasData, required this.onAction, super.key});
  final bool hasData;
  final Future<void> Function(ReportAction action) onAction;

  @override
  Widget build(BuildContext context) => LumenMenuButton<ReportAction>(
    // Sem dados, onSelected nulo desabilita o botão.
    onSelected: hasData ? onAction : null,
    items: const [
      LumenMenuItem(
        value: ReportAction.shareCsv,
        label: 'Exportar CSV',
        icon: Icons.table_chart_outlined,
      ),
      LumenMenuItem(
        value: ReportAction.sharePdf,
        label: 'Compartilhar PDF',
        icon: Icons.share_outlined,
      ),
      LumenMenuItem(
        value: ReportAction.printPdf,
        label: 'Imprimir PDF',
        icon: Icons.print_outlined,
      ),
    ],
    icon: Icons.picture_as_pdf_outlined,
    tooltip: hasData ? 'Exportar relatório' : 'Cadastre itens para habilitar o relatório',
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<bool>('hasData', hasData));
    properties.add(
      ObjectFlagProperty<Future<void> Function(ReportAction action)>.has('onAction', onAction),
    );
  }
}
