import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/default/authorization_level.dart';
import 'package:system_loja/core/models/user.dart';
import 'package:system_loja/core/utils/string_extensions.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/domain_texts.dart';
import 'package:system_loja/screens/utils/validators.dart';

/// Widget do formulário de cadastro e edição de usuário
///
/// Encapsula os campos de entrada e validações para criação e edição de usuários.
class UsuarioForm extends StatefulWidget {
  const UsuarioForm({
    required this.formKey,
    required this.nomeController,
    required this.emailController,
    required this.senhaController,
    required this.nivelPermissaoSelecionado,
    required this.usuarioEditando,
    required this.onSubmit,
    required this.onPermissaoChanged,
    super.key,
    this.onCancel,
  });
  final GlobalKey<FormState> formKey;
  final TextEditingController nomeController;
  final TextEditingController emailController;
  final TextEditingController senhaController;
  final AuthorizationLevel nivelPermissaoSelecionado;
  final User? usuarioEditando;
  final VoidCallback onSubmit;
  final VoidCallback? onCancel;
  final ValueChanged<AuthorizationLevel> onPermissaoChanged;

  @override
  State<UsuarioForm> createState() => _UsuarioFormState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<GlobalKey<FormState>>('formKey', formKey));
    properties.add(DiagnosticsProperty<TextEditingController>('nomeController', nomeController));
    properties.add(DiagnosticsProperty<TextEditingController>('emailController', emailController));
    properties.add(DiagnosticsProperty<TextEditingController>('senhaController', senhaController));
    properties.add(
      EnumProperty<AuthorizationLevel>('nivelPermissaoSelecionado', nivelPermissaoSelecionado),
    );
    properties.add(DiagnosticsProperty<User?>('usuarioEditando', usuarioEditando));
    properties.add(ObjectFlagProperty<VoidCallback>.has('onSubmit', onSubmit));
    properties.add(ObjectFlagProperty<VoidCallback?>.has('onCancel', onCancel));
    properties.add(
      ObjectFlagProperty<ValueChanged<AuthorizationLevel>>.has(
        'onPermissaoChanged',
        onPermissaoChanged,
      ),
    );
  }
}

class _UsuarioFormState extends State<UsuarioForm> {
  bool _senhaVisivel = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Form(
      key: widget.formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.usuarioEditando == null ? l10n.usersNewUser : l10n.usersEditUser,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          LumenTextField(
            controller: widget.nomeController,
            keyboardType: TextInputType.name,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.name],
            label: l10n.usersNameLabel,
            hint: l10n.usersNameHint,
            icon: Icons.person,
            validator: (value) => combineValidators([
              (v) => validateRequired(l10n, v, l10n.fieldName),
              (v) => validateMinLength(l10n, v, 3, l10n.fieldName),
            ])(value),
          ),
          const SizedBox(height: 16),
          LumenTextField(
            controller: widget.emailController,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.email],
            label: l10n.usersEmailLabel,
            hint: l10n.hintEmail,
            icon: Icons.email,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.validationRequired(l10n.fieldEmail);
              }
              if (!value.trim().isValidEmail()) {
                return l10n.validationInvalidEmail;
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          LumenTextField(
            controller: widget.senhaController,
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.newPassword],
            autocorrect: false,
            enableSuggestions: false,
            label: widget.usuarioEditando == null
                ? l10n.usersPasswordLabel
                : l10n.usersNewPasswordLabel,
            hint: l10n.usersPasswordHint,
            icon: Icons.lock,
            suffix: LumenIconButton.ghost(
              tooltip: _senhaVisivel ? l10n.usersHidePassword : l10n.usersShowPassword,
              icon: _senhaVisivel ? Icons.visibility_off : Icons.visibility,
              onPressed: () {
                setState(() {
                  _senhaVisivel = !_senhaVisivel;
                });
              },
            ),
            helperText: l10n.usersPasswordHelper,
            obscure: !_senhaVisivel,
            onSubmitted: (_) => widget.onSubmit(),
            validator: (value) {
              // Se está editando e senha está vazia, não valida
              if (widget.usuarioEditando != null && (value == null || value.isEmpty)) {
                return null;
              }
              // Se está criando novo usuário, senha é obrigatória
              if (widget.usuarioEditando == null && (value == null || value.isEmpty)) {
                return l10n.usersPasswordRequired;
              }
              // Valida força da senha
              if (value != null && value.isNotEmpty) {
                final passwordError = value.validatePassword();
                if (passwordError != null) {
                  return passwordError.text(l10n);
                }
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          LumenDropdown<AuthorizationLevel>(
            value: widget.nivelPermissaoSelecionado,
            label: l10n.usersPermissionLevelLabel,
            hint: l10n.usersPermissionLevelHint,
            icon: Icons.security,
            items: [
              LumenDropdownItem(
                value: AuthorizationLevel.usuarioComum,
                label: l10n.usersLevelCommon,
              ),
              LumenDropdownItem(
                value: AuthorizationLevel.administrador,
                label: l10n.usersLevelAdmin,
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                widget.onPermissaoChanged(value);
              }
            },
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: LumenButton(
                  onPressed: widget.onSubmit,
                  icon: widget.usuarioEditando == null ? Icons.add : Icons.save,
                  label: widget.usuarioEditando == null ? l10n.usersAddUser : l10n.usersSaveChanges,
                  expand: true,
                ),
              ),
              if (widget.usuarioEditando != null && widget.onCancel != null) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: LumenButton.outline(
                    onPressed: widget.onCancel,
                    icon: Icons.cancel,
                    label: l10n.actionCancel,
                    expand: true,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
