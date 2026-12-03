import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

/// Item de lista em card: avatar com a inicial do [title], título, subtítulo,
/// botão de excluir opcional e seta de navegação.
///
/// Usa [LumenCard] e [LumenAvatar] do `lumen_kit`. A linha é montada aqui (e
/// não com `LumenListTile`) para manter [titleMaxLines] e [subTitleMaxLines].
class CardListItem extends StatelessWidget {
  const CardListItem({
    required this.title,
    required this.subTitle,
    required this.onTap,
    super.key,
    this.colorAvatar,
    this.onDelete,
    this.margin = const EdgeInsets.only(bottom: 12),
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.titleMaxLines = 2,
    this.subTitleMaxLines = 2,
  });

  /// Cor de destaque do avatar. Padrão: `palette.primary` do kit.
  final Color? colorAvatar;

  final String title;

  final String subTitle;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry contentPadding;
  final int titleMaxLines;
  final int subTitleMaxLines;

  final GestureTapCallback onTap;
  final GestureTapCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final textTheme = Theme.of(context).textTheme;
    final semanticLabel = subTitle.isNotEmpty ? '$title, $subTitle' : title;

    return Padding(
      padding: margin,
      child: LumenCard(
        padding: contentPadding,
        onTap: onTap,
        child: Row(
          children: [
            ExcludeSemantics(
              child: LumenAvatar(
                initials: title.isNotEmpty ? title[0] : '',
                accentColor: colorAvatar,
                radius: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Semantics(
                label: semanticLabel,
                excludeSemantics: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: titleMaxLines,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: palette.textPrimary,
                      ),
                    ),
                    if (subTitle.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        subTitle,
                        maxLines: subTitleMaxLines,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyMedium?.copyWith(color: palette.textSecondary),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (onDelete != null)
              LumenIconButton.ghost(
                icon: Icons.delete,
                onPressed: onDelete,
                tooltip: context.l10n.actionDeleteItem(title),
                accentColor: palette.danger,
              ),
            Icon(Icons.chevron_right, color: palette.textMuted),
          ],
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(ColorProperty('colorAvatar', colorAvatar));
    properties.add(StringProperty('title', title));
    properties.add(StringProperty('subTitle', subTitle));
    properties.add(DiagnosticsProperty<EdgeInsetsGeometry>('margin', margin));
    properties.add(DiagnosticsProperty<EdgeInsetsGeometry>('contentPadding', contentPadding));
    properties.add(IntProperty('titleMaxLines', titleMaxLines));
    properties.add(IntProperty('subTitleMaxLines', subTitleMaxLines));
    properties.add(ObjectFlagProperty<GestureTapCallback>.has('onTap', onTap));
    properties.add(ObjectFlagProperty<GestureTapCallback?>.has('onDelete', onDelete));
  }
}
