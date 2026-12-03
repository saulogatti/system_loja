import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/user.dart';

/// Widget do dialog de confirmação de exclusão de usuário
///
/// Exibe um dialog de confirmação antes de excluir um usuário.
class UsuarioDeleteConfirmDialog extends StatelessWidget {
  const UsuarioDeleteConfirmDialog({required this.usuario, required this.onConfirm, super.key});
  final User usuario;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) => LumenDialog(
    title: 'Confirmar Exclusão',
    content: Text('Deseja realmente excluir o usuário "${usuario.name}"?'),
    actions: [
      LumenButton.outline(label: 'Cancelar', onPressed: () => context.router.maybePop()),
      LumenButton.danger(
        label: 'Excluir',
        onPressed: () {
          Navigator.pop(context);
          onConfirm();
        },
      ),
    ],
  );

  /// Mostra o dialog de confirmação de exclusão
  static void show(BuildContext context, User usuario, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (context) => UsuarioDeleteConfirmDialog(usuario: usuario, onConfirm: onConfirm),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<User>('usuario', usuario));
    properties.add(ObjectFlagProperty<VoidCallback>.has('onConfirm', onConfirm));
  }
}
