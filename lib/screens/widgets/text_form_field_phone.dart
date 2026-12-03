import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/text_formatters.dart';

class TextFormFieldPhone extends StatelessWidget {
  const TextFormFieldPhone({required this.telefoneController, required this.isEditing, super.key});

  final TextEditingController telefoneController;
  final bool isEditing;

  @override
  Widget build(BuildContext context) => LumenTextField(
    controller: telefoneController,
    label: context.l10n.fieldPhone,
    hint: context.l10n.hintPhone,
    icon: Icons.phone,
    enabled: isEditing,
    keyboardType: TextInputType.phone,
    autofillHints: const [AutofillHints.telephoneNumber],
    textInputAction: TextInputAction.next,
    inputFormatters: [PhoneTextInputFormatter()],
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      DiagnosticsProperty<TextEditingController>('telefoneController', telefoneController),
    );
    properties.add(DiagnosticsProperty<bool>('isEditing', isEditing));
  }
}
