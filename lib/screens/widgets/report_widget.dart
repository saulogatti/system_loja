import 'package:flutter/foundation.dart';
import 'package:flutter/widget_previews.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

@Preview(localizations: previewLocalizations)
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
    items: [
      LumenMenuItem(
        value: ReportAction.shareCsv,
        label: context.l10n.reportExportCsv,
        icon: Icons.table_chart_outlined,
      ),
      LumenMenuItem(
        value: ReportAction.sharePdf,
        label: context.l10n.reportSharePdf,
        icon: Icons.share_outlined,
      ),
      LumenMenuItem(
        value: ReportAction.printPdf,
        label: context.l10n.reportPrintPdf,
        icon: Icons.print_outlined,
      ),
    ],
    icon: Icons.picture_as_pdf_outlined,
    tooltip: hasData ? context.l10n.reportExportTooltip : context.l10n.reportNoDataTooltip,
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
