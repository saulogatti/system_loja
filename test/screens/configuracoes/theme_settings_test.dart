import 'package:flutter_test/flutter_test.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/settings/app_language.dart';
import 'package:system_loja/core/settings/app_settings.dart';
import 'package:system_loja/screens/configuracoes/widgets/theme_settings.dart';

import '../../support/localized_app.dart';

Widget _themeSettings(AppSettings config, void Function(AppSettings) onChanged) => localizedApp(
  SingleChildScrollView(
    child: ThemeSettings(config: config, onConfigChanged: onChanged, onOpenSeletorCor: () {}),
  ),
);

void main() {
  testWidgets('mostra o idioma salvo e as três opções', (tester) async {
    await tester.pumpWidget(_themeSettings(AppSettings(), (_) {}));

    expect(find.byType(LumenDropdown<AppLanguage>), findsOneWidget);
    expect(find.text('Idioma'), findsOneWidget);
    expect(find.text('Idioma do sistema'), findsOneWidget);

    await tester.tap(find.byType(LumenDropdown<AppLanguage>));
    await tester.pumpAndSettle();

    expect(find.text('Português'), findsWidgets);
    expect(find.text('English'), findsWidgets);
  });

  testWidgets('escolher um idioma devolve a configuração com ele', (tester) async {
    AppSettings? changed;
    await tester.pumpWidget(
      _themeSettings(AppSettings(temaEscuro: true), (config) => changed = config),
    );

    await tester.tap(find.byType(LumenDropdown<AppLanguage>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English').last);
    await tester.pumpAndSettle();

    expect(changed?.idioma, AppLanguage.english);
    expect(changed?.temaEscuro, isTrue, reason: 'o resto da configuração não muda');
  });

  testWidgets('acompanha a configuração trocada por fora', (tester) async {
    await tester.pumpWidget(_themeSettings(AppSettings(idioma: AppLanguage.english), (_) {}));
    expect(find.text('English'), findsOneWidget);

    await tester.pumpWidget(_themeSettings(AppSettings(), (_) {}));

    expect(find.text('Idioma do sistema'), findsOneWidget);
    expect(find.text('English'), findsNothing);
  });
}
