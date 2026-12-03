# Traduções da camada de telas

Texto que o usuário vê numa tela vem de `context.l10n` (`import 'package:system_loja/screens/l10n/l10n.dart'`),
não de literal no widget. Idiomas: português (base) e inglês.

O usuário escolhe o idioma em Configurações → Aparência (`AppSettings.idioma`). O
`ConfigurationRepository` repassa a escolha ao `SettingsService.currentLocaleNotifier`, que alimenta
o `locale` do `MaterialApp` em `lib/main.dart`. "Idioma do sistema" (`AppLanguage.system`) passa
`null` e segue o sistema operacional; idioma fora da lista cai no primeiro de `supportedLocales` (pt).
Idioma novo entra no ARB, em `AppL10n.supportedLocales` e no enum `AppLanguage`.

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

## Dinheiro e data

Valor em reais e data/hora exibidos na tela passam por `context.formatCurrency(valor)` e
`context.formatDateTime(data)` (`lib/screens/utils/locale_format.dart`), nunca por
`'R\$ ${x.toStringAsFixed(2)}'` ou `DateFormat` com padrão fixo. A moeda é sempre o real; o idioma
muda só a forma (`pt`: `R$ 1.234,50` e `15/10/2023 14:30`; `en`: `R$1,234.50` e `10/15/2023 14:30`).
Dentro de frase, o valor formatado entra como placeholder `String`. Campo editável de preço ainda usa
ponto decimal (`toStringAsFixed(2)` e `PriceInputFormatter`): mudar a entrada exige mudar o parse junto.

## O que não se traduz

Log (`logInfo`/`logError`), SQL e nomes de coluna, chaves de cache e JSON, nomes de rota e texto que é
gravado no banco (detalhes do log de atividade, nomes de estado gravados pelo `AddressForm`).

Os repositórios não devolvem frase: o erro vem como `RepositoryError`
(`lib/core/utils/repository_error.dart`) e o cubit o guarda no estado. A tela traduz com
`error.text(context.l10n)` (`lib/screens/utils/repository_error_text.dart`). Só o texto técnico da
exceção (`cause`) aparece sem tradução.

## Testes

Teste de widget monta o app com `localizedApp(child)` de `test/support/localized_app.dart` (fixa `pt`).
Teste sem widget pega as traduções com `testL10n()`.
