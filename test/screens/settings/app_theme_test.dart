import 'package:flutter_test/flutter_test.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/settings/app_theme.dart';

void main() {
  const seed = Color(0xFF1E88E5);

  // LumenPalette não implementa ==; compara os tokens que mudam com a semente
  // e com o brilho.
  void expectPaletteFrom(LumenPalette actual, ColorScheme scheme) {
    expect(actual.primary, scheme.primary);
    expect(actual.secondary, scheme.secondary);
    expect(actual.backgroundDeep, scheme.surface);
    expect(actual.surface, scheme.surfaceContainerHigh);
    expect(actual.textPrimary, scheme.onSurface);
  }

  group('AppTheme registra LumenThemeExt', () {
    test('tema claro usa o esquema Material claro da cor-semente e o estilo do app', () {
      final theme = AppTheme.light(seedColor: seed);
      final ext = theme.extension<LumenThemeExt>();

      expect(theme.brightness, Brightness.light);
      expect(theme.colorScheme.brightness, Brightness.light);
      expect(ext, isNotNull);
      expect(ext!.style, AppTheme.lumenStyle);
      expectPaletteFrom(ext.palette, ColorScheme.fromSeed(seedColor: seed));
    });

    test('tema escuro usa o esquema Material escuro da cor-semente e o estilo do app', () {
      final theme = AppTheme.dark(seedColor: seed);
      final ext = theme.extension<LumenThemeExt>();

      expect(theme.brightness, Brightness.dark);
      expect(theme.colorScheme.brightness, Brightness.dark);
      expect(ext, isNotNull);
      expect(ext!.style, AppTheme.lumenStyle);
      expectPaletteFrom(
        ext.palette,
        ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
      );
    });

    test('claro e escuro geram fundos diferentes', () {
      final claro = AppTheme.light(seedColor: seed).extension<LumenThemeExt>()!;
      final escuro = AppTheme.dark(seedColor: seed).extension<LumenThemeExt>()!;

      expect(claro.palette.backgroundDeep, isNot(escuro.palette.backgroundDeep));
    });

    test('cores-semente diferentes geram paletas diferentes', () {
      final azul = AppTheme.light(seedColor: seed).extension<LumenThemeExt>()!;
      final verde = AppTheme.light(seedColor: const Color(0xFF43A047)).extension<LumenThemeExt>()!;

      expect(azul.palette.primary, isNot(verde.palette.primary));
    });
  });
}
