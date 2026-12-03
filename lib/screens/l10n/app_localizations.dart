import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('pt')];

  /// Título do aplicativo (janela e alternador de tarefas).
  ///
  /// In pt, this message translates to:
  /// **'Sistema de Gerenciamento de Loja'**
  String get appTitle;

  /// Ação comum: salvar.
  ///
  /// In pt, this message translates to:
  /// **'Salvar'**
  String get actionSave;

  /// Ação comum: cancelar.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get actionCancel;

  /// Ação comum: excluir.
  ///
  /// In pt, this message translates to:
  /// **'Excluir'**
  String get actionDelete;

  /// Dica do botão que exclui um item nomeado.
  ///
  /// In pt, this message translates to:
  /// **'Excluir {item}'**
  String actionDeleteItem(String item);

  /// Ação comum: confirmar.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar'**
  String get actionConfirm;

  /// Ação comum: editar.
  ///
  /// In pt, this message translates to:
  /// **'Editar'**
  String get actionEdit;

  /// Ação comum: adicionar.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar'**
  String get actionAdd;

  /// Ação comum: fechar.
  ///
  /// In pt, this message translates to:
  /// **'Fechar'**
  String get actionClose;

  /// Ação comum: voltar.
  ///
  /// In pt, this message translates to:
  /// **'Voltar'**
  String get actionBack;

  /// Ação comum: buscar.
  ///
  /// In pt, this message translates to:
  /// **'Buscar'**
  String get actionSearch;

  /// Ação comum: remover.
  ///
  /// In pt, this message translates to:
  /// **'Remover'**
  String get actionRemove;

  /// Ação comum: repetir a operação que falhou.
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get actionRetry;

  /// Resposta afirmativa.
  ///
  /// In pt, this message translates to:
  /// **'Sim'**
  String get actionYes;

  /// Resposta negativa.
  ///
  /// In pt, this message translates to:
  /// **'Não'**
  String get actionNo;

  /// Texto genérico de carregamento.
  ///
  /// In pt, this message translates to:
  /// **'Carregando...'**
  String get loading;

  /// Rótulo do campo nome.
  ///
  /// In pt, this message translates to:
  /// **'Nome'**
  String get fieldName;

  /// Rótulo do campo e-mail.
  ///
  /// In pt, this message translates to:
  /// **'Email'**
  String get fieldEmail;

  /// Rótulo do campo telefone.
  ///
  /// In pt, this message translates to:
  /// **'Telefone'**
  String get fieldPhone;

  /// Rótulo do campo CPF (documento brasileiro de pessoa física).
  ///
  /// In pt, this message translates to:
  /// **'CPF'**
  String get fieldCpf;

  /// Rótulo do campo CNPJ (documento brasileiro de pessoa jurídica).
  ///
  /// In pt, this message translates to:
  /// **'CNPJ'**
  String get fieldCnpj;

  /// Título da seção de endereço.
  ///
  /// In pt, this message translates to:
  /// **'Endereço'**
  String get fieldAddress;

  /// Rótulo do campo rua do endereço.
  ///
  /// In pt, this message translates to:
  /// **'Rua'**
  String get fieldStreet;

  /// Rótulo do campo CEP (código postal brasileiro).
  ///
  /// In pt, this message translates to:
  /// **'CEP'**
  String get fieldZipCode;

  /// Rótulo do campo bairro do endereço.
  ///
  /// In pt, this message translates to:
  /// **'Bairro'**
  String get fieldNeighborhood;

  /// Rótulo do campo cidade do endereço.
  ///
  /// In pt, this message translates to:
  /// **'Cidade'**
  String get fieldCity;

  /// Rótulo do campo estado (UF) do endereço.
  ///
  /// In pt, this message translates to:
  /// **'Estado'**
  String get fieldState;

  /// Rótulo do campo descrição.
  ///
  /// In pt, this message translates to:
  /// **'Descrição'**
  String get fieldDescription;

  /// Rótulo do campo preço.
  ///
  /// In pt, this message translates to:
  /// **'Preço'**
  String get fieldPrice;

  /// Rótulo do campo estoque.
  ///
  /// In pt, this message translates to:
  /// **'Estoque'**
  String get fieldStock;

  /// Rótulo do campo código.
  ///
  /// In pt, this message translates to:
  /// **'Código'**
  String get fieldCode;

  /// Rótulo do campo categoria.
  ///
  /// In pt, this message translates to:
  /// **'Categoria'**
  String get fieldCategory;

  /// Exemplo no campo rua.
  ///
  /// In pt, this message translates to:
  /// **'Ex: Rua das Flores, 123'**
  String get hintStreet;

  /// Exemplo no campo bairro.
  ///
  /// In pt, this message translates to:
  /// **'Ex: Centro'**
  String get hintNeighborhood;

  /// Exemplo no campo cidade.
  ///
  /// In pt, this message translates to:
  /// **'Ex: São Paulo'**
  String get hintCity;

  /// Exemplo no campo estado (sigla da UF).
  ///
  /// In pt, this message translates to:
  /// **'Ex: SP'**
  String get hintState;

  /// Exemplo no campo e-mail.
  ///
  /// In pt, this message translates to:
  /// **'Ex: nome@exemplo.com'**
  String get hintEmail;

  /// Exemplo de máscara do CPF.
  ///
  /// In pt, this message translates to:
  /// **'Ex: 000.000.000-00'**
  String get hintCpf;

  /// Exemplo de máscara de telefone brasileiro.
  ///
  /// In pt, this message translates to:
  /// **'Ex: (11) 99999-9999'**
  String get hintPhone;

  /// Erro de campo obrigatório vazio.
  ///
  /// In pt, this message translates to:
  /// **'{field} é obrigatório'**
  String validationRequired(String field);

  /// Erro de texto mais curto que o mínimo.
  ///
  /// In pt, this message translates to:
  /// **'{field} deve ter no mínimo {min} caracteres'**
  String validationMinLength(String field, int min);

  /// Erro de texto mais longo que o máximo.
  ///
  /// In pt, this message translates to:
  /// **'{field} deve ter no máximo {max} caracteres'**
  String validationMaxLength(String field, int max);

  /// Erro de e-mail com formato inválido.
  ///
  /// In pt, this message translates to:
  /// **'Email inválido'**
  String get validationInvalidEmail;

  /// Erro de preço que não é número.
  ///
  /// In pt, this message translates to:
  /// **'Preço inválido. Use apenas números (ex: 10.50)'**
  String get validationPriceInvalid;

  /// Erro de preço negativo.
  ///
  /// In pt, this message translates to:
  /// **'Preço não pode ser negativo'**
  String get validationPriceNegative;

  /// Erro de preço com mais de duas casas decimais.
  ///
  /// In pt, this message translates to:
  /// **'Preço deve ter no máximo 2 casas decimais'**
  String get validationPriceDecimals;

  /// Erro de código com caractere não permitido.
  ///
  /// In pt, this message translates to:
  /// **'Código deve conter apenas letras, números e hífens'**
  String get validationCodeChars;

  /// Erro de quantidade vazia.
  ///
  /// In pt, this message translates to:
  /// **'Quantidade é obrigatória'**
  String get validationQuantityRequired;

  /// Erro de quantidade que não é número inteiro.
  ///
  /// In pt, this message translates to:
  /// **'Quantidade inválida. Use apenas números inteiros'**
  String get validationQuantityInvalid;

  /// Erro de quantidade negativa.
  ///
  /// In pt, this message translates to:
  /// **'Quantidade não pode ser negativa'**
  String get validationQuantityNegative;

  /// Erro de estoque que não é número inteiro.
  ///
  /// In pt, this message translates to:
  /// **'Estoque inválido. Use apenas números inteiros'**
  String get validationStockInvalid;

  /// Erro de estoque negativo.
  ///
  /// In pt, this message translates to:
  /// **'Estoque não pode ser negativo'**
  String get validationStockNegative;

  /// Opção do menu de relatório: exportar CSV.
  ///
  /// In pt, this message translates to:
  /// **'Exportar CSV'**
  String get reportExportCsv;

  /// Opção do menu de relatório: compartilhar PDF.
  ///
  /// In pt, this message translates to:
  /// **'Compartilhar PDF'**
  String get reportSharePdf;

  /// Opção do menu de relatório: imprimir PDF.
  ///
  /// In pt, this message translates to:
  /// **'Imprimir PDF'**
  String get reportPrintPdf;

  /// Dica do botão de exportar relatório.
  ///
  /// In pt, this message translates to:
  /// **'Exportar relatório'**
  String get reportExportTooltip;

  /// Dica do botão de relatório desabilitado por falta de dados.
  ///
  /// In pt, this message translates to:
  /// **'Cadastre itens para habilitar o relatório'**
  String get reportNoDataTooltip;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
