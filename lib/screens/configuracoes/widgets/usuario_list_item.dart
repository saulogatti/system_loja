import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/default/authorization_level.dart';
import 'package:system_loja/core/models/extensions/nivel_permissao_extension.dart';
import 'package:system_loja/core/models/user.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

/// Widget do item individual da lista de usuários
///
/// Exibe as informações do usuário em formato de card com ações de editar e excluir.
class UsuarioListItem extends StatelessWidget {
  const UsuarioListItem({
    required this.usuario,
    required this.onEdit,
    required this.onDelete,
    required this.onTap,
    super.key,
  });
  final User usuario;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final permissionName = AuthorizationLevel.values
        .firstWhere(
          (level) => level.value == usuario.permission,
          orElse: () => AuthorizationLevel.usuarioComum,
        )
        .toDisplayName();

    final palette = LumenThemeExt.of(context).palette;
    final isAdmin = usuario.permission == AuthorizationLevel.administrador.value;
    final accent = isAdmin ? palette.secondary : palette.primary;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: LumenCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: LumenListTile(
          accentColor: accent,
          leading: ExcludeSemantics(
            child: LumenAvatar(initials: _initials(usuario.name), radius: 20, accentColor: accent),
          ),
          title: usuario.name,
          subtitle: '${usuario.email ?? ''}\n$permissionName'.trim(),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              LumenIconButton.ghost(
                icon: Icons.edit,
                onPressed: onEdit,
                tooltip: context.l10n.actionEditItem(usuario.name),
              ),
              LumenIconButton.ghost(
                icon: Icons.delete,
                accentColor: palette.danger,
                onPressed: onDelete,
                tooltip: context.l10n.actionDeleteItem(usuario.name),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
          onTap: onTap,
        ),
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((part) => part.isNotEmpty).toList();
    if (parts.isEmpty) {
      return '?';
    }
    final first = parts.first[0];
    final last = parts.length > 1 ? parts.last[0] : '';
    return '$first$last'.toUpperCase();
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<User>('usuario', usuario));
    properties.add(ObjectFlagProperty<VoidCallback>.has('onEdit', onEdit));
    properties.add(ObjectFlagProperty<VoidCallback>.has('onDelete', onDelete));
    properties.add(ObjectFlagProperty<VoidCallback>.has('onTap', onTap));
  }
}
