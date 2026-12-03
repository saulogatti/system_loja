import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/utils/text_formatters.dart';

class TextFormFieldCpf extends StatelessWidget {
  const TextFormFieldCpf({
    required this.cpfController,
    super.key,
    this.enable = false,
    this.validatorOptions,
  });
  final bool enable;
  final TextEditingController cpfController;
  final String? Function(String?)? validatorOptions;

  @override
  Widget build(BuildContext context) => LumenTextField(
    controller: cpfController,
    label: 'CPF',
    hint: 'Ex: 000.000.000-00',
    icon: Icons.badge,
    enabled: enable, // CPF cannot be changed
    keyboardType: TextInputType.number,
    textInputAction: TextInputAction.next,
    autocorrect: false,
    enableSuggestions: false,
    inputFormatters: [CpfTextInputFormatter()],
    validator: validatorOptions,
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<bool>('enable', enable));
    properties.add(DiagnosticsProperty<TextEditingController>('cpfController', cpfController));
    properties.add(
      ObjectFlagProperty<String? Function(String?)?>.has('validatorOptions', validatorOptions),
    );
  }
}
