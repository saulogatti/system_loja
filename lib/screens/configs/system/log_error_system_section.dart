import 'package:auto_route/auto_route.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/route/route_app.gr.dart';

class LogErrorSystemSection extends StatelessWidget {
  const LogErrorSystemSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;
    return LumenCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.analytics, color: palette.primary),
              const SizedBox(width: 8),
              Text(
                l10n.systemConfigLogAnalysisTitle,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const LumenDivider(),
          LumenListTile(
            title: l10n.systemConfigAnalyzeErrorLogs,
            subtitle: l10n.settingsAnalyzeLogsHint,
            leading: const Icon(Icons.analytics),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => onOpenLogsAnalysis(context),
          ),
        ],
      ),
    );
  }

  void onOpenLogsAnalysis(BuildContext context) {
    // Implementar a lógica para abrir a análise de logs
    context.router.push(const LogSystemRoute());
  }
}
