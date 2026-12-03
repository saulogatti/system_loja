import 'package:auto_route/auto_route.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/widgets/report_widget.dart';

/// Tela para exportar relatórios em CSV ou PDF.
///
/// {@category apresentacao}
/// {@subCategory Relatórios}
class ExportReportScreen extends StatefulWidget {
  const ExportReportScreen({super.key});

  @override
  State<StatefulWidget> createState() => ExportReportScreenState();
}

class ExportReportScreenState extends State<ExportReportScreen> {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const LumenAppBar(title: 'Exportar Relatório', leading: AutoLeadingButton()),
    body: Column(
      children: [
        Expanded(
          child: ReportSelector(
            hasData: true,
            onAction: (action) async {
              switch (action) {
                case ReportAction.shareCsv:
                  showLumenSnackBar(context: context, message: 'Exportar CSV');
                case ReportAction.sharePdf:
                  showLumenSnackBar(context: context, message: 'Compartilhar PDF');
                case ReportAction.printPdf:
                  // Implementar impressão PDF
                  showLumenSnackBar(context: context, message: 'Imprimir PDF');
              }
            },
          ),
        ),
      ],
    ),
  );
}
