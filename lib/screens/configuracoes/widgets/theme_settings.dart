import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/settings/app_settings.dart';
import 'package:system_loja/screens/configuracoes/settings_screen.dart';
import 'package:system_loja/screens/configuracoes/widgets/setting_tiles.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

/// Widget da seção de configurações de aparência/tema
class ThemeSettings extends StatelessWidget {
  const ThemeSettings({
    required this.config,
    required this.onConfigChanged,
    required this.onOpenSeletorCor,
    super.key,
  });

  /// Configuração atual do sistema
  final AppSettings config;

  /// Callback para atualizar a configuração
  final void Function(AppSettings) onConfigChanged;

  /// Callback para mostrar seletor de cor
  final VoidCallback onOpenSeletorCor;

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
              Icon(Icons.palette, color: palette.primary),
              const SizedBox(width: 8),
              Text(
                l10n.settingsAppearanceTitle,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const LumenDivider(),
          SettingSwitchTile(
            title: l10n.settingsDarkTheme,
            subtitle: l10n.settingsDarkThemeHint,
            value: config.temaEscuro,
            onChanged: (value) {
              onConfigChanged(config.copyWith(temaEscuro: value));
            },
          ),
          LumenListTile(
            title: l10n.settingsPrimaryColor,
            subtitle: l10n.settingsPrimaryColorHint,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: config.corPrimaria.color,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: palette.surfaceOutline),
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.chevron_right, color: palette.textSecondary),
              ],
            ),
            onTap: onOpenSeletorCor,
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
      ObjectFlagProperty<void Function(AppSettings)>.has('onConfigChanged', onConfigChanged),
    );
    properties.add(ObjectFlagProperty<VoidCallback>.has('onOpenSeletorCor', onOpenSeletorCor));
  }
}
