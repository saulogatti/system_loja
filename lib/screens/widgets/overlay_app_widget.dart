import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';

class OverlayApp {
  OverlayEntry? _overlayEntry;

  void createHighlightOverlay({
    required String label,
    required Color color,
    required BuildContext context,
    required Widget widget,
  }) {
    // Remove the existing OverlayEntry.
    removeHighlightOverlay();

    _overlayEntry = OverlayEntry(
      // Véu translúcido em [color] com o painel de loading do kit no centro.
      // O Material transparente dá ao texto do painel o estilo padrão, já que
      // a entrada do Overlay não fica dentro de um Scaffold.
      builder: (context) => Material(
        type: MaterialType.transparency,
        child: Stack(
          children: <Widget>[
            ModalBarrier(dismissible: false, color: color.withValues(alpha: 0.3)),
            Center(child: LumenLoadingPanel(message: label)),
          ],
        ),
      ),
    );

    // Add the OverlayEntry to the Overlay.
    Overlay.of(context, debugRequiredFor: widget).insert(_overlayEntry!);
  }

  // Remove the OverlayEntry.
  void removeHighlightOverlay() {
    _overlayEntry?.remove();
    _overlayEntry?.dispose();
    _overlayEntry = null;
  }
}
