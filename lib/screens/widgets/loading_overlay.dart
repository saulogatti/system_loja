import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';

/// Widget de overlay de loading que bloqueia interações com a tela.
///
/// Exibe um [LumenLoadingPanel] centralizado com uma mensagem opcional.
/// Utiliza [ModalBarrier] para bloquear todas as interações do usuário
/// durante o carregamento.
///
/// Exemplo de uso:
/// ```dart
/// Stack(
///   children: [
///     // Conteúdo principal da tela
///     YourScreenContent(),
///
///     // Overlay de loading
///     if (isLoading)
///       const LoadingOverlay(message: 'Carregando dados...'),
///   ],
/// )
/// ```
class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay({
    super.key,
    this.message,
    this.backgroundColor,
    this.progressIndicatorColor,
  });

  /// Mensagem opcional a ser exibida abaixo do indicador de progresso.
  final String? message;

  /// Cor de fundo do overlay. Padrão: fundo da paleta do kit, translúcido.
  final Color? backgroundColor;

  /// Cor de destaque do painel. Se não especificado, usa a cor primária da paleta.
  final Color? progressIndicatorColor;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;

    return Stack(
      children: [
        // Modal barrier para bloquear interações
        ModalBarrier(
          dismissible: false,
          color: backgroundColor ?? palette.backgroundDeep.withValues(alpha: 0.6),
        ),
        Center(
          child: LumenLoadingPanel(message: message, accentColor: progressIndicatorColor),
        ),
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('message', message));
    properties.add(ColorProperty('backgroundColor', backgroundColor));
    properties.add(ColorProperty('progressIndicatorColor', progressIndicatorColor));
  }
}
