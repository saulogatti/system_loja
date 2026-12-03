import 'package:flutter_test/flutter_test.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/settings/app_theme.dart';

void main() {
  const seed = Color(0xFF1E88E5);

  // LumenPalette não implementa ==; compara os tokens que mudam com a semente
  // e com o brilho.
  void expectSamePalette(LumenPalette actual, LumenPalette expected) {
    expect(actual.primary, expected.primary);
    expect(actual.secondary, expected.secondary);
    expect(actual.backgroundDeep, expected.backgroundDeep);
    expect(actual.surface, expected.surface);
    expect(actual.textPrimary, expected.textPrimary);
  }

  group('AppTheme registra LumenThemeExt', () {
    test('tema claro usa paleta clara da cor-semente e estilo soft', () {
      final ext = AppTheme.light(seedColor: seed).extension<LumenThemeExt>();

      expect(ext, isNotNull);
      expect(ext!.style, LumenStyle.soft);
      expectSamePalette(
        ext.palette,
        LumenPalette.fromSeed(primary: seed, brightness: Brightness.light),
      );
    });

    test('tema escuro usa paleta escura da cor-semente e estilo soft', () {
      final ext = AppTheme.dark(seedColor: seed).extension<LumenThemeExt>();

      expect(ext, isNotNull);
      expect(ext!.style, LumenStyle.soft);
      expectSamePalette(ext.palette, LumenPalette.fromSeed(primary: seed));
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
