import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/user.dart';
import 'package:system_loja/screens/configuracoes/widgets/usuario_list_item.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/widgets/empty_widget.dart';

/// Widget da lista de usuários cadastrados
///
/// Exibe os usuários em formato de lista com cards ou mensagem quando vazio.
class UsuarioList extends StatelessWidget {
  const UsuarioList({
    required this.users,
    required this.onEdit,
    required this.onDelete,
    required this.onTap,
    super.key,
  });
  final List<User> users;
  final Function(User) onEdit;
  final Function(User) onDelete;
  final Function(User) onTap;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        context.l10n.usersRegisteredTitle,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 16),
      if (users.isEmpty)
        EmptyWidget(
          message: context.l10n.usersEmptyTitle,
          icon: Icons.people_outline,
          subMessage: context.l10n.usersEmptyMessage,
          semanticLabel: context.l10n.usersEmptySemantics,
        )
      else
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: users.length,
          itemBuilder: (context, index) {
            final usuario = users[index];
            return UsuarioListItem(
              usuario: usuario,
              onEdit: () => onEdit(usuario),
              onDelete: () => onDelete(usuario),
              onTap: () => onTap(usuario),
            );
          },
        ),
    ],
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IterableProperty<User>('usuarios', users));
    properties.add(ObjectFlagProperty<Function(User)>.has('onEdit', onEdit));
    properties.add(ObjectFlagProperty<Function(User)>.has('onDelete', onDelete));
    properties.add(ObjectFlagProperty<Function(User)>.has('onTap', onTap));
  }
}
