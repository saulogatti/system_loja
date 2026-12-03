import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/settings/app_settings.dart';
import 'package:system_loja/screens/configuracoes/widgets/setting_tiles.dart';

/// Widget da seção de configurações de notificações
class SecaoNotificacoes extends StatelessWidget {
  const SecaoNotificacoes({required this.config, required this.onConfigChanged, super.key});

  /// Configuração atual do sistema
  final AppSettings config;

  /// Callback para atualizar a configuração
  final Function(AppSettings) onConfigChanged;

  @override
  Widget build(BuildContext context) => LumenCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.notifications, color: LumenThemeExt.of(context).palette.primary),
            const SizedBox(width: 8),
            const Text('Notificações', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        const LumenDivider(),
        SettingSwitchTile(
          title: 'Ativar notificações',
          subtitle: 'Receber alertas do sistema',
          value: config.notificacoesAtivadas,
          onChanged: (value) {
            onConfigChanged(config.copyWith(notificacoesAtivadas: value));
          },
        ),
        SettingSwitchTile(
          title: 'Notificar vendas',
          subtitle: 'Alertas sobre novas vendas',
          value: config.notificarVendas,
          onChanged: config.notificacoesAtivadas
              ? (value) {
                  onConfigChanged(config.copyWith(notificarVendas: value));
                }
              : null,
        ),
        SettingSwitchTile(
          title: 'Notificar estoque baixo',
          subtitle: 'Alertas quando estoque está baixo',
          value: config.notificarEstoqueBaixo,
          onChanged: config.notificacoesAtivadas
              ? (value) {
                  onConfigChanged(config.copyWith(notificarEstoqueBaixo: value));
                }
              : null,
        ),
        if (config.notificarEstoqueBaixo && config.notificacoesAtivadas)
          SettingSliderTile(
            title: 'Limite de estoque baixo',
            value: config.limiteEstoqueBaixo.toDouble(),
            valueLabel: '${config.limiteEstoqueBaixo} unidades',
            min: 1,
            max: 50,
            divisions: 49,
            onChanged: (value) {
              onConfigChanged(config.copyWith(limiteEstoqueBaixo: value.toInt()));
            },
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
  }
}
