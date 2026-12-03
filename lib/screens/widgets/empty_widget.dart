import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';

/// Um widget reutilizável para exibir estados vazios com semântica adequada.
///
/// Desenha um [LumenEmptyState] centralizado. [action] continua sendo um
/// [Widget] livre, exibido abaixo do estado vazio, para não obrigar os
/// chamadores a trocar o botão junto com este widget.
class EmptyWidget extends StatelessWidget {
  const EmptyWidget({
    required this.message,
    this.subMessage,
    this.icon = Icons.inbox_outlined,
    this.action,
    this.semanticLabel,
    super.key,
  });
  final String message;
  final String? subMessage;
  final IconData icon;
  final Widget? action;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: semanticLabel ?? (subMessage != null ? '$message. $subMessage' : message),
            container: true,
            excludeSemantics: true,
            child: LumenEmptyState(title: message, message: subMessage, icon: icon),
          ),
          ?action,
        ],
      ),
    ),
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('message', message));
    properties.add(StringProperty('subMessage', subMessage));
    properties.add(DiagnosticsProperty<IconData>('icon', icon));
    properties.add(StringProperty('semanticLabel', semanticLabel));
  }
}
