import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/settings/app_settings.dart';
import 'package:system_loja/screens/configuracoes/widgets/setting_tiles.dart';

/// Widget da seção de configurações de backup
class SecaoBackup extends StatelessWidget {
  const SecaoBackup({
    required this.config,
    required this.onConfigChanged,
    required this.onRealizarBackup,
    required this.onSelecionarFrequencia,
    super.key,
  });

  /// Configuração atual do sistema
  final AppSettings config;

  /// Callback para atualizar a configuração
  final Function(AppSettings) onConfigChanged;

  /// Callback para realizar backup manual
  final VoidCallback onRealizarBackup;

  /// Callback para selecionar frequência de backup
  final VoidCallback onSelecionarFrequencia;

  @override
  Widget build(BuildContext context) => LumenCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.backup, color: LumenThemeExt.of(context).palette.primary),
            const SizedBox(width: 8),
            const Text(
              'Backup de Dados',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const LumenDivider(),
        SettingSwitchTile(
          title: 'Backup automático',
          subtitle: 'Realizar backups periodicamente',
          value: config.backupAutomatico,
          onChanged: (value) {
            onConfigChanged(config.copyWith(backupAutomatico: value));
          },
        ),
        if (config.backupAutomatico)
          LumenListTile(
            title: 'Frequência de backup',
            subtitle: config.frequenciaBackup,
            trailing: const Icon(Icons.chevron_right),
            onTap: onSelecionarFrequencia,
          ),
        LumenListTile(
          title: 'Realizar backup agora',
          subtitle: 'Criar cópia dos dados manualmente',
          leading: const Icon(Icons.save),
          trailing: const Icon(Icons.chevron_right),
          onTap: onRealizarBackup,
        ),
      ],
    ),
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<AppSettings>('config', config));
    properties.add(
      ObjectFlagProperty<Function(AppSettings)>.has('onConfigChanged', onConfigChanged),
    );
    properties.add(ObjectFlagProperty<VoidCallback>.has('onRealizarBackup', onRealizarBackup));
    properties.add(
      ObjectFlagProperty<VoidCallback>.has('onSelecionarFrequencia', onSelecionarFrequencia),
    );
  }
}
