import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/default/authorization_level.dart';
import 'package:system_loja/core/settings/enum_color_app_theme_settings.dart';
import 'package:system_loja/core/utils/string_extensions.dart';
import 'package:system_loja/screens/utils/domain_texts.dart';

import '../../support/localized_app.dart';

void main() {
  final pt = testL10n();
  final en = testL10n(const Locale('en'));

  test('PasswordIssue traduz cada problema', () {
    expect(PasswordIssue.empty.text(pt), 'Senha é obrigatória');
    expect(PasswordIssue.tooShort.text(pt), 'Senha deve ter no mínimo 8 caracteres');
    expect(
      PasswordIssue.missingUppercase.text(pt),
      'Senha deve conter pelo menos uma letra maiúscula',
    );
    expect(
      PasswordIssue.missingLowercase.text(pt),
      'Senha deve conter pelo menos uma letra minúscula',
    );
    expect(PasswordIssue.missingDigit.text(pt), 'Senha deve conter pelo menos um número');
    expect(PasswordIssue.tooShort.text(en), 'Password must have at least 8 characters');
  });

  test('nível de permissão e cor do tema são traduzidos', () {
    expect(AuthorizationLevel.administrador.text(pt), 'Administrador');
    expect(AuthorizationLevel.usuarioComum.text(pt), 'Usuário Comum');
    expect(AuthorizationLevel.administrador.text(en), 'Administrator');
    expect(EnumColorAppThemeSettings.laranka.text(pt), 'Laranja');
    expect(EnumColorAppThemeSettings.laranka.text(en), 'Orange');
    for (final cor in EnumColorAppThemeSettings.values) {
      expect(cor.text(pt), isNotEmpty);
    }
  });
}
