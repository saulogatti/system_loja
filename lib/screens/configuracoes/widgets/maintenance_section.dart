import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/screens/configuracoes/widgets/setting_tiles.dart';
import 'package:system_loja/screens/route/route_app.gr.dart';

/// Widget da seção de configurações de limpeza de dados
class MaintenanceSection extends StatelessWidget {
  const MaintenanceSection({
    required this.config,
    required this.onConfigChanged,
    required this.onLimparLogsAntigos,
    required this.onLimparTodosDados,
    super.key,
  });

  /// Configuração atual do sistema
  final SystemConfiguration config;

  /// Callback para atualizar a configuração
  final Function(SystemConfiguration) onConfigChanged;

  /// Callback para limpar logs antigos
  final VoidCallback onLimparLogsAntigos;

  /// Callback para limpar todos os dados
  final VoidCallback onLimparTodosDados;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    return LumenCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.cleaning_services, color: palette.primary),
              const SizedBox(width: 8),
              const Text(
                'Limpeza de Dados',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const LumenDivider(),
          SettingSwitchTile(
            title: 'Limpeza automática de logs',
            subtitle: 'Remover logs antigos automaticamente',
            value: config.isAutoCleanEnabled,
            onChanged: (value) {
              onConfigChanged(config.copyWith(isAutoCleanEnabled: value));
            },
          ),
          if (config.isAutoCleanEnabled)
            SettingSliderTile(
              title: 'Dias para manter logs',
              value: config.logRetentionDays.toDouble(),
              valueLabel: '${config.logRetentionDays} dias',
              min: 7,
              max: 365,
              divisions: 358,
              onChanged: (value) {
                onConfigChanged(config.copyWith(logRetentionDays: value.toInt()));
              },
            ),
          LumenListTile(
            title: 'Analisar logs do sistema',
            subtitle: 'Abrir análise detalhada dos logs',
            leading: const Icon(Icons.analytics),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => onOpenLogsAnalysis(context),
          ),
          LumenListTile(
            title: 'Limpar logs antigos agora',
            subtitle: 'Remover logs com base na configuração',
            leading: const Icon(Icons.delete_sweep),
            trailing: const Icon(Icons.chevron_right),
            onTap: onLimparLogsAntigos,
          ),
          LumenListTile(
            title: 'Limpar todos os dados',
            subtitle: 'Remover TODOS os dados do sistema',
            accentColor: palette.danger,
            leading: Icon(Icons.warning, color: palette.danger),
            trailing: Icon(Icons.chevron_right, color: palette.danger),
            onTap: onLimparTodosDados,
          ),
        ],
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<SystemConfiguration>('config', config));
    properties.add(
      ObjectFlagProperty<Function(SystemConfiguration)>.has('onConfigChanged', onConfigChanged),
    );
    properties.add(
      ObjectFlagProperty<VoidCallback>.has('onLimparLogsAntigos', onLimparLogsAntigos),
    );
    properties.add(ObjectFlagProperty<VoidCallback>.has('onLimparTodosDados', onLimparTodosDados));
  }

  void onOpenLogsAnalysis(BuildContext context) {
    AutoRouter.of(context).push(const LogsAnalyticsRoute());
  }
}
