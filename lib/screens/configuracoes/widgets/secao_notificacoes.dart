import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/settings/app_settings.dart';
import 'package:system_loja/screens/configuracoes/widgets/setting_tiles.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

/// Widget da seção de configurações de notificações
class SecaoNotificacoes extends StatelessWidget {
  const SecaoNotificacoes({required this.config, required this.onConfigChanged, super.key});

  /// Configuração atual do sistema
  final AppSettings config;

  /// Callback para atualizar a configuração
  final Function(AppSettings) onConfigChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LumenCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.notifications, color: LumenThemeExt.of(context).palette.primary),
              const SizedBox(width: 8),
              Text(
                l10n.settingsNotificationsTitle,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const LumenDivider(),
          SettingSwitchTile(
            title: l10n.settingsNotificationsEnable,
            subtitle: l10n.settingsNotificationsEnableHint,
            value: config.notificacoesAtivadas,
            onChanged: (value) {
              onConfigChanged(config.copyWith(notificacoesAtivadas: value));
            },
          ),
          SettingSwitchTile(
            title: l10n.settingsNotifySales,
            subtitle: l10n.settingsNotifySalesHint,
            value: config.notificarVendas,
            onChanged: config.notificacoesAtivadas
                ? (value) {
                    onConfigChanged(config.copyWith(notificarVendas: value));
                  }
                : null,
          ),
          SettingSwitchTile(
            title: l10n.settingsNotifyLowStock,
            subtitle: l10n.settingsNotifyLowStockHint,
            value: config.notificarEstoqueBaixo,
            onChanged: config.notificacoesAtivadas
                ? (value) {
                    onConfigChanged(config.copyWith(notificarEstoqueBaixo: value));
                  }
                : null,
          ),
          if (config.notificarEstoqueBaixo && config.notificacoesAtivadas)
            SettingSliderTile(
              title: l10n.settingsLowStockThreshold,
              value: config.limiteEstoqueBaixo.toDouble(),
              valueLabel: l10n.settingsUnitsCount(config.limiteEstoqueBaixo),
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
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<AppSettings>('config', config));
    properties.add(
      ObjectFlagProperty<Function(AppSettings)>.has('onConfigChanged', onConfigChanged),
    );
  }
}
