import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/default/authorization_level.dart';
import 'package:system_loja/core/models/extensions/nivel_permissao_extension.dart';
import 'package:system_loja/core/models/user.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/locale_format.dart';

/// Widget do dialog de detalhes do usuário
///
/// Exibe todas as informações do usuário em um dialog modal.
class UsuarioDetailsDialog extends StatelessWidget {
  const UsuarioDetailsDialog({required this.usuario, super.key});
  final User usuario;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LumenDialog(
      title: usuario.name,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildDetailRow(context, 'ID', usuario.id.toString()),
          _buildDetailRow(context, l10n.fieldEmail, usuario.email ?? l10n.usersNotAvailable),
          _buildDetailRow(
            context,
            l10n.usersPermissionLevel,
            AuthorizationLevel.values
                .firstWhere((level) => level.value == usuario.permission)
                .toDisplayName(),
          ),
          _buildDetailRow(
            context,
            l10n.usersRegistrationDate,
            context.formatDateTime(usuario.registrationDate, seconds: true),
          ),
          _buildDetailRow(
            context,
            l10n.usersLastUpdate,
            context.formatDateTime(usuario.lastUpdatedDate, seconds: true),
          ),
        ],
      ),
      actions: [
        LumenButton.outline(label: l10n.actionClose, onPressed: () => context.router.maybePop()),
      ],
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Semantics(
      label: '$label: $value',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: LumenThemeExt.of(context).palette.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    ),
  );

  /// Mostra o dialog de detalhes do usuário
  static void show(BuildContext context, User usuario) {
    showDialog(
      context: context,
      builder: (context) => UsuarioDetailsDialog(usuario: usuario),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<User>('usuario', usuario));
  }
}
