import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/settings/app_settings.dart';
import 'package:system_loja/screens/configuracoes/widgets/setting_tiles.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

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
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LumenCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.backup, color: LumenThemeExt.of(context).palette.primary),
              const SizedBox(width: 8),
              Text(
                l10n.settingsBackupTitle,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const LumenDivider(),
          SettingSwitchTile(
            title: l10n.settingsAutoBackup,
            subtitle: l10n.settingsAutoBackupHint,
            value: config.backupAutomatico,
            onChanged: (value) {
              onConfigChanged(config.copyWith(backupAutomatico: value));
            },
          ),
          if (config.backupAutomatico)
            LumenListTile(
              title: l10n.settingsBackupFrequency,
              subtitle: config.frequenciaBackup,
              trailing: const Icon(Icons.chevron_right),
              onTap: onSelecionarFrequencia,
            ),
          LumenListTile(
            title: l10n.settingsBackupNow,
            subtitle: l10n.settingsBackupNowHint,
            leading: const Icon(Icons.save),
            trailing: const Icon(Icons.chevron_right),
            onTap: onRealizarBackup,
          ),
        ],
      ),
    );
  }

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
