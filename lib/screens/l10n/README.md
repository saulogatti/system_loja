# Traduções da camada de telas

Texto que o usuário vê numa tela vem de `context.l10n` (`import 'package:system_loja/screens/l10n/l10n.dart'`),
não de literal no widget. Idiomas: português (base) e inglês.

## Arquivos

- `app_pt.arb`: base. Toda chave nasce aqui, com `@chave.description`.
- `app_en.arb`: mesma chave, em inglês. O teste `test/screens/l10n/l10n_test.dart` falha se faltar chave.
- `app_localizations*.dart`: **gerados** por `flutter gen-l10n` (também rodam no `flutter pub get`).
  Não edite à mão; depois de gerar, `dart format lib/screens/l10n`.
- `l10n.dart`: `AppL10n.delegates`/`supportedLocales`, a extensão `context.l10n` e `previewLocalizations`
  para `@Preview`. Os delegates do Material vêm do `material_ui`, por isso o app não usa
  `AppLocalizations.localizationsDelegates`.

## Nomes das chaves

Antes de criar uma chave, procure uma que já sirva: texto repetido usa a mesma chave.

| Prefixo | Uso | Exemplo |
|---|---|---|
| `action*` | botões e ações comuns | `actionSave`, `actionDeleteItem(item)` |
| `field*` | rótulo de campo | `fieldName`, `fieldPrice` |
| `hint*` | exemplo dentro do campo | `hintEmail` |
| `validation*` | erro de formulário | `validationRequired(field)` |
| `<módulo>*` | texto que só existe numa tela | `reportExportCsv` |

Frase com valor variável usa placeholder ICU (`{field} é obrigatório`), nunca concatenação; contagem usa
`{count, plural, ...}`.

## O que não se traduz

Log (`logInfo`/`logError`), SQL e nomes de coluna, chaves de cache e JSON, nomes de rota e texto que é
gravado no banco (detalhes do log de atividade, nomes de estado gravados pelo `AddressForm`). Por enquanto,
as mensagens que vêm de `domain`, `data` e `core` (`ResultStatus.error('...')`) também continuam em
português.

## Testes

Teste de widget monta o app com `localizedApp(child)` de `test/support/localized_app.dart` (fixa `pt`).
Teste sem widget pega as traduções com `testL10n()`.
