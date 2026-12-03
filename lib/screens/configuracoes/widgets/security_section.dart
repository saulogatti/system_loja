import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/screens/configuracoes/widgets/setting_tiles.dart';

/// Widget da seção de configurações de segurança
class SecuritySection extends StatelessWidget {
  const SecuritySection({required this.config, required this.onConfigChanged, super.key});

  /// Configuração atual do sistema
  final SystemConfiguration config;

  /// Callback para atualizar a configuração
  final Function(SystemConfiguration) onConfigChanged;

  @override
  Widget build(BuildContext context) => LumenCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.security, color: LumenThemeExt.of(context).palette.primary),
            const SizedBox(width: 8),
            const Text('Segurança', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        const LumenDivider(),
        SettingSwitchTile(
          title: 'Exigir senha',
          subtitle: 'Solicitar senha ao abrir o aplicativo',
          value: config.isPasswordRequired,
          onChanged: (value) {
            onConfigChanged(config.copyWith(isPasswordRequired: value));
          },
        ),
        if (config.isPasswordRequired)
          SettingSliderTile(
            title: 'Tempo de bloqueio',
            value: config.lockTimeoutMinutes.toDouble(),
            valueLabel: '${config.lockTimeoutMinutes} min',
            min: 1,
            max: 60,
            divisions: 59,
            onChanged: (value) {
              onConfigChanged(config.copyWith(lockTimeoutMinutes: value.toInt()));
            },
          ),
        SettingSwitchTile(
          title: 'Permitir múltiplos usuários',
          subtitle: 'Habilitar gestão de usuários',
          value: config.isMultiUserEnabled,
          onChanged: (value) {
            onConfigChanged(config.copyWith(isMultiUserEnabled: value));
          },
        ),
      ],
    ),
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<SystemConfiguration>('config', config));
    properties.add(
      ObjectFlagProperty<Function(SystemConfiguration)>.has('onConfigChanged', onConfigChanged),
    );
  }
}
