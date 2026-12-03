import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';

/// Interruptor de configuração com título e descrição curta.
///
/// O [LumenSwitch] só aceita o rótulo; a descrição fica logo abaixo, em cor
/// secundária, para manter a informação que o `SwitchListTile` mostrava.
class SettingSwitchTile extends StatelessWidget {
  const SettingSwitchTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    super.key,
  });

  /// Título do interruptor.
  final String title;

  /// Descrição curta exibida abaixo do título.
  final String subtitle;

  /// Valor atual.
  final bool value;

  /// Chamado ao alternar; `null` desabilita o interruptor.
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LumenSwitch(value: value, onChanged: onChanged, label: title),
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: palette.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(StringProperty('title', title))
      ..add(StringProperty('subtitle', subtitle))
      ..add(DiagnosticsProperty<bool>('value', value))
      ..add(ObjectFlagProperty<ValueChanged<bool>?>.has('onChanged', onChanged));
  }
}

/// Controle deslizante de configuração com título e valor atual à direita.
class SettingSliderTile extends StatelessWidget {
  const SettingSliderTile({
    required this.title,
    required this.value,
    required this.valueLabel,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
    super.key,
  });

  /// Título do controle.
  final String title;

  /// Valor atual.
  final double value;

  /// Texto do valor atual exibido à direita do título.
  final String valueLabel;

  /// Menor valor.
  final double min;

  /// Maior valor.
  final double max;

  /// Número de divisões do controle.
  final int divisions;

  /// Chamado ao arrastar.
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title),
              Text(valueLabel, style: TextStyle(color: palette.textSecondary)),
            ],
          ),
          LumenSlider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            label: valueLabel,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(StringProperty('title', title))
      ..add(DoubleProperty('value', value))
      ..add(StringProperty('valueLabel', valueLabel))
      ..add(DoubleProperty('min', min))
      ..add(DoubleProperty('max', max))
      ..add(IntProperty('divisions', divisions))
      ..add(ObjectFlagProperty<ValueChanged<double>>.has('onChanged', onChanged));
  }
}
