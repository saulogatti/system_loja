import 'package:lumen_kit/lumen_kit.dart' as lumen;
import 'package:material_ui/material_ui.dart';

/// Constrói [ThemeData] Material 3 a partir de uma cor-semente.
///
/// O estilo visual dos widgets do `lumen_kit` no app inteiro é definido em [lumenStyle].
///
/// {@category apresentacao}
/// {@subCategory Sistema}
class AppTheme {
  /// Estilo visual dos widgets do `lumen_kit` no app inteiro.
  static const lumen.LumenStyle lumenStyle = lumen.LumenStyle.glass;

  static ThemeData dark({required Color seedColor}) {
    return _buildTheme(true, seedColor);
  }

  static ThemeData light({required Color seedColor}) {
    return _buildTheme(false, seedColor);
  }

  static ThemeData _buildTheme(bool isDark, Color seedColor) {
    final lumenTheme = lumen.AppTheme.fromSeed(
      primary: seedColor,
      brightness: isDark ? Brightness.dark : Brightness.light,
      style: lumenStyle,
    );

    return lumenTheme;
  }
}
