import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/constants/app_constants.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

class TextFormFieldEmail extends StatelessWidget {
  const TextFormFieldEmail({required this.emailController, required this.isEditing, super.key});
  final TextEditingController emailController;

  final bool isEditing;

  @override
  Widget build(BuildContext context) => LumenTextField(
    controller: emailController,
    label: context.l10n.fieldEmail,
    hint: context.l10n.hintEmail,
    icon: Icons.email,
    enabled: isEditing,
    keyboardType: TextInputType.emailAddress,
    autocorrect: false,
    enableSuggestions: false,
    autofillHints: const [AutofillHints.email],
    textInputAction: TextInputAction.next,
    inputFormatters: [
      FilteringTextInputFormatter.deny(Constants.oneOrMoreWhitespaceRegExp), // Remove espaços
      FilteringTextInputFormatter.deny(Constants.accentedCharsRegExp),
    ],
    validator: (value) {
      if (value != null && value.trim().isNotEmpty) {
        if (!Constants.emailRegExp.hasMatch(value.trim())) {
          return context.l10n.validationInvalidEmail;
        }
      }
      return null;
    },
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<TextEditingController>('emailController', emailController));
    properties.add(DiagnosticsProperty<bool>('isEditing', isEditing));
  }
}
