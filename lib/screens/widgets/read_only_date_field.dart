import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/locale_format.dart';

/// Campo somente leitura que mostra data e hora no idioma da tela.
class ReadOnlyDateField extends StatelessWidget {
  const ReadOnlyDateField({required this.label, required this.date, super.key});

  final String label;
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final text = context.formatDateTime(date);
    return LumenTextField(
      // O LumenTextField só lê initialValue ao criar o controlador interno; a chave
      // recria o campo quando o texto muda (por exemplo, ao trocar o idioma).
      key: ValueKey(text),
      initialValue: text,
      label: label,
      hint: context.l10n.hintDate,
      icon: Icons.event_note,
      readOnly: true,
      enabled: false,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('label', label));
    properties.add(DiagnosticsProperty<DateTime>('date', date));
  }
}
