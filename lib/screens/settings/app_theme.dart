import 'package:lumen_kit/lumen_kit.dart' as lumen;
import 'package:lumen_kit/lumen_kit.dart';
import 'package:material_ui/material_ui.dart';

/// Constrói [ThemeData] Material 3 a partir de uma cor-semente.
///
/// O estilo visual dos widgets do `lumen_kit` no app inteiro é definido em [lumenStyle].
///
/// {@category apresentacao}
/// {@subCategory Sistema}
class AppTheme {
  /// Estilo visual dos widgets do `lumen_kit` no app inteiro.
  static const lumen.LumenStyle lumenStyle = lumen.LumenStyle.flat;

  static ThemeData dark({required Color seedColor}) {
    return _buildTheme(true, seedColor);
  }

  static ThemeData light({required Color seedColor}) {
    return _buildTheme(false, seedColor);
  }

  static ThemeData _buildTheme(bool isDark, Color seedColor) {
    final materialTheme = ThemeData.from(
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: isDark ? Brightness.dark : Brightness.light,
      ),
    );
    final lumenPalette = _materialPalette(materialTheme.colorScheme);
    // Sem `brightness`, o kit assume o tema escuro.
    final lumenTheme = lumen.AppTheme.fromPalette(
      lumenPalette,
      brightness: materialTheme.brightness,
      style: lumenStyle,
    );
    return lumenTheme;
  }

  static LumenPalette _materialPalette(ColorScheme scheme) {
    final isDark = scheme.brightness == Brightness.dark;
    return LumenPalette(
      backgroundDeep: scheme.surface,
      backgroundMid: scheme.surfaceContainerLow,
      backgroundSoft: scheme.surfaceContainer,
      surface: scheme.surfaceContainerHigh,
      surfaceOutline: scheme.outlineVariant,
      surfaceHighlight: scheme.onSurface.withValues(alpha: 0.08),
      primary: scheme.primary,
      secondary: scheme.secondary,
      tertiary: scheme.tertiary,
      textPrimary: scheme.onSurface,
      textSecondary: scheme.onSurfaceVariant,
      textMuted: scheme.onSurfaceVariant.withValues(alpha: 0.8),
      success: isDark ? Colors.green.shade300 : Colors.green.shade800,
      warning: isDark ? Colors.amber.shade300 : Colors.amber.shade900,
      danger: scheme.error,
    );
  }
}
