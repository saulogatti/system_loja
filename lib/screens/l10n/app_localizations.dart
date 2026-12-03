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

  /// Dica do botão que edita um item nomeado.
  ///
  /// In pt, this message translates to:
  /// **'Editar {item}'**
  String actionEditItem(String item);

  /// Título da tela e botão da empresa emitente.
  ///
  /// In pt, this message translates to:
  /// **'Empresa Emitente'**
  String get issuerTitle;

  /// Aviso de sucesso ao salvar a empresa emitente.
  ///
  /// In pt, this message translates to:
  /// **'Dados da empresa emitente salvos com sucesso.'**
  String get issuerSavedSuccess;

  /// Aviso de erro ao salvar a empresa emitente.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao salvar dados da empresa emitente: {message}'**
  String issuerSaveError(String message);

  /// Título da seção de chave de acesso.
  ///
  /// In pt, this message translates to:
  /// **'Acesso ao Sistema'**
  String get issuerAccessTitle;

  /// Descrição da seção de chave de acesso.
  ///
  /// In pt, this message translates to:
  /// **'Reservado para futura validação de chave de acesso'**
  String get issuerAccessReserved;

  /// Rótulo do campo de chave de acesso.
  ///
  /// In pt, this message translates to:
  /// **'Chave de Acesso'**
  String get issuerAccessKeyLabel;

  /// Dica do campo de chave de acesso desabilitado.
  ///
  /// In pt, this message translates to:
  /// **'Disponível em breve'**
  String get issuerAccessKeyHint;

  /// Dica do botão de visibilidade da chave, desabilitado.
  ///
  /// In pt, this message translates to:
  /// **'Visibilidade da chave de acesso indisponível'**
  String get issuerAccessKeyVisibilityTooltip;

  /// Texto de ajuda do campo de chave de acesso.
  ///
  /// In pt, this message translates to:
  /// **'Este campo será habilitado em uma versão futura.'**
  String get issuerAccessKeyHelper;

  /// Título da seção de dados da empresa.
  ///
  /// In pt, this message translates to:
  /// **'Dados da Empresa'**
  String get issuerCompanyData;

  /// Rótulo do campo nome fantasia (obrigatório).
  ///
  /// In pt, this message translates to:
  /// **'Nome Fantasia *'**
  String get issuerFantasyNameLabel;

  /// Exemplo do campo nome fantasia.
  ///
  /// In pt, this message translates to:
  /// **'Ex.: Minha Loja'**
  String get issuerFantasyNameHint;

  /// Erro quando o nome fantasia está vazio.
  ///
  /// In pt, this message translates to:
  /// **'Informe o Nome Fantasia'**
  String get issuerFantasyNameRequired;

  /// Erro quando o nome fantasia é curto demais.
  ///
  /// In pt, this message translates to:
  /// **'Nome Fantasia deve ter ao menos 2 caracteres'**
  String get issuerFantasyNameMinLength;

  /// Exemplo do campo email da empresa.
  ///
  /// In pt, this message translates to:
  /// **'Ex.: contato@minhaloja.com'**
  String get issuerEmailHint;

  /// Erro quando o email da empresa está vazio.
  ///
  /// In pt, this message translates to:
  /// **'Informe o Email'**
  String get issuerEmailRequired;

  /// Erro quando o telefone da empresa está vazio.
  ///
  /// In pt, this message translates to:
  /// **'Informe o Telefone'**
  String get issuerPhoneRequired;

  /// Exemplo do campo CNPJ.
  ///
  /// In pt, this message translates to:
  /// **'Ex.: 12.345.678/0001-90'**
  String get issuerCnpjHint;

  /// Erro quando o CNPJ está vazio.
  ///
  /// In pt, this message translates to:
  /// **'Informe o CNPJ'**
  String get issuerCnpjRequired;

  /// Exemplo do campo descrição da empresa.
  ///
  /// In pt, this message translates to:
  /// **'Descreva brevemente a empresa ou os produtos/serviços oferecidos'**
  String get issuerDescriptionHint;

  /// Título da seção do logotipo.
  ///
  /// In pt, this message translates to:
  /// **'Logotipo'**
  String get issuerLogoTitle;

  /// Botão que seleciona a imagem do logotipo.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar Imagem'**
  String get issuerLogoSelect;

  /// Texto sobre formatos e tamanho do logotipo.
  ///
  /// In pt, this message translates to:
  /// **'Formatos suportados: PNG, JPG. Tamanho máximo: 2 MB.'**
  String get issuerLogoFormats;

  /// Aviso de que a seleção de logotipo ainda não existe.
  ///
  /// In pt, this message translates to:
  /// **'Seleção de logotipo disponível em breve.'**
  String get issuerLogoSoon;

  /// Botão que salva as configurações.
  ///
  /// In pt, this message translates to:
  /// **'Salvar Configurações'**
  String get issuerSaveSettings;

  /// Título da tela de análise de logs de atividade.
  ///
  /// In pt, this message translates to:
  /// **'Análise de Logs'**
  String get logsAnalyticsTitle;

  /// Título do item do log de atividade.
  ///
  /// In pt, this message translates to:
  /// **'Ação: {action}'**
  String logsEntryAction(String action);

  /// Subtítulo do item do log de atividade.
  ///
  /// In pt, this message translates to:
  /// **'Usuário: {user} - Entidade: {entity}\nDetalhes: {details} - Timestamp: {timestamp} createdAt: {createdAt}'**
  String logsEntrySubtitle(
    String user,
    String entity,
    String details,
    String timestamp,
    String createdAt,
  );

  /// Rótulo de acessibilidade do item do log de atividade.
  ///
  /// In pt, this message translates to:
  /// **'Ação: {action}, Usuário: {user}, Entidade: {entity}, Detalhes: {details}, Timestamp: {timestamp}, Criado em: {createdAt}'**
  String logsEntrySemantics(
    String action,
    String user,
    String entity,
    String details,
    String timestamp,
    String createdAt,
  );

  /// Botão de erro da lista de logs, com a mensagem do erro.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar logs: {message}\nToque para tentar novamente'**
  String logsLoadError(String message);

  /// Título da tela de logs de erro do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Logs do Sistema'**
  String get logsSystemTitle;

  /// Dica do botão que limpa todos os logs.
  ///
  /// In pt, this message translates to:
  /// **'Limpar todos os logs'**
  String get logsSystemClearAll;

  /// Título do diálogo de limpar logs.
  ///
  /// In pt, this message translates to:
  /// **'Limpar Logs'**
  String get logsSystemClearTitle;

  /// Pergunta de confirmação para limpar os logs.
  ///
  /// In pt, this message translates to:
  /// **'Tem certeza que deseja limpar todos os logs do sistema? Esta ação não poderá ser desfeita.'**
  String get logsSystemClearConfirm;

  /// Botão de confirmar a limpeza.
  ///
  /// In pt, this message translates to:
  /// **'Limpar'**
  String get logsSystemClearAction;

  /// Aviso de sucesso ao limpar os logs.
  ///
  /// In pt, this message translates to:
  /// **'Logs do sistema limpos com sucesso.'**
  String get logsSystemClearedSuccess;

  /// Título do estado vazio após limpar os logs.
  ///
  /// In pt, this message translates to:
  /// **'Logs limpos com sucesso'**
  String get logsSystemClearedTitle;

  /// Mensagem do estado vazio após limpar os logs.
  ///
  /// In pt, this message translates to:
  /// **'Todos os logs do sistema foram removidos.'**
  String get logsSystemClearedMessage;

  /// Rótulo de acessibilidade do estado após limpar os logs.
  ///
  /// In pt, this message translates to:
  /// **'Logs limpos. Nenhum log registrado.'**
  String get logsSystemClearedSemantics;

  /// Texto do estado inicial da tela de logs.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, carregue os logs.'**
  String get logsSystemLoadPrompt;

  /// Título do estado vazio da lista de logs.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum log registrado'**
  String get logsSystemEmptyTitle;

  /// Mensagem do estado vazio da lista de logs.
  ///
  /// In pt, this message translates to:
  /// **'O sistema não possui erros registrados no momento.'**
  String get logsSystemEmptyMessage;

  /// Rótulo de acessibilidade da lista de logs vazia.
  ///
  /// In pt, this message translates to:
  /// **'Lista de logs vazia. Nenhum log registrado.'**
  String get logsSystemEmptySemantics;

  /// Título do diálogo de detalhes do erro.
  ///
  /// In pt, this message translates to:
  /// **'Detalhes do Erro'**
  String get logsSystemErrorDetailsTitle;

  /// Conteúdo do diálogo de detalhes do erro.
  ///
  /// In pt, this message translates to:
  /// **'Código: {code}\nMensagem: {message}\nDetalhes: {details}'**
  String logsSystemErrorDetails(String code, String message, String details);

  /// Rótulo de acessibilidade do item de erro.
  ///
  /// In pt, this message translates to:
  /// **'Erro código {code}. Mensagem: {message}'**
  String logsSystemErrorSemantics(String code, String message);

  /// Dica de acessibilidade do toque no item de erro.
  ///
  /// In pt, this message translates to:
  /// **'Ver detalhes do erro'**
  String get logsSystemViewDetailsHint;

  /// Título do item de erro na lista.
  ///
  /// In pt, this message translates to:
  /// **'Código do Erro: {code}'**
  String logsSystemErrorCode(String code);

  /// Botão do rodapé que abre as opções de restauração.
  ///
  /// In pt, this message translates to:
  /// **'Restaurar Dados'**
  String get settingsRestoreData;

  /// Botão do rodapé que abre as configurações do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Configurações do Sistema'**
  String get settingsSystemSettings;

  /// Botão do rodapé que abre a gestão de usuários.
  ///
  /// In pt, this message translates to:
  /// **'Usuários'**
  String get settingsUsers;

  /// Título do diálogo de restaurar configurações.
  ///
  /// In pt, this message translates to:
  /// **'Restaurar Configurações'**
  String get settingsRestoreTitle;

  /// Pergunta de confirmação para restaurar as configurações.
  ///
  /// In pt, this message translates to:
  /// **'Deseja restaurar todas as configurações para os valores padrão?'**
  String get settingsRestoreConfirm;

  /// Botão de confirmar a restauração.
  ///
  /// In pt, this message translates to:
  /// **'Restaurar'**
  String get settingsRestoreAction;

  /// Título do diálogo de escolha da cor primária.
  ///
  /// In pt, this message translates to:
  /// **'Escolher Cor'**
  String get settingsChooseColor;

  /// Opção que restaura os valores padrão.
  ///
  /// In pt, this message translates to:
  /// **'Restaurar Configurações Padrão'**
  String get settingsRestoreDefaults;

  /// Opção que restaura os dados de um backup.
  ///
  /// In pt, this message translates to:
  /// **'Restaurar de Backup'**
  String get settingsRestoreFromBackup;

  /// Título da frequência de backup (seção e diálogo).
  ///
  /// In pt, this message translates to:
  /// **'Frequência de Backup'**
  String get settingsBackupFrequency;

  /// Frequência de backup diária.
  ///
  /// In pt, this message translates to:
  /// **'Diário'**
  String get settingsBackupFrequencyDaily;

  /// Frequência de backup semanal.
  ///
  /// In pt, this message translates to:
  /// **'Semanal'**
  String get settingsBackupFrequencyWeekly;

  /// Frequência de backup mensal.
  ///
  /// In pt, this message translates to:
  /// **'Mensal'**
  String get settingsBackupFrequencyMonthly;

  /// Título da seção de backup.
  ///
  /// In pt, this message translates to:
  /// **'Backup de Dados'**
  String get settingsBackupTitle;

  /// Título do interruptor de backup automático.
  ///
  /// In pt, this message translates to:
  /// **'Backup automático'**
  String get settingsAutoBackup;

  /// Descrição do interruptor de backup automático.
  ///
  /// In pt, this message translates to:
  /// **'Realizar backups periodicamente'**
  String get settingsAutoBackupHint;

  /// Título da ação de backup manual.
  ///
  /// In pt, this message translates to:
  /// **'Realizar backup agora'**
  String get settingsBackupNow;

  /// Descrição da ação de backup manual.
  ///
  /// In pt, this message translates to:
  /// **'Criar cópia dos dados manualmente'**
  String get settingsBackupNowHint;

  /// Título da seção de notificações.
  ///
  /// In pt, this message translates to:
  /// **'Notificações'**
  String get settingsNotificationsTitle;

  /// Título do interruptor de notificações.
  ///
  /// In pt, this message translates to:
  /// **'Ativar notificações'**
  String get settingsNotificationsEnable;

  /// Descrição do interruptor de notificações.
  ///
  /// In pt, this message translates to:
  /// **'Receber alertas do sistema'**
  String get settingsNotificationsEnableHint;

  /// Título do interruptor de notificar vendas.
  ///
  /// In pt, this message translates to:
  /// **'Notificar vendas'**
  String get settingsNotifySales;

  /// Descrição do interruptor de notificar vendas.
  ///
  /// In pt, this message translates to:
  /// **'Alertas sobre novas vendas'**
  String get settingsNotifySalesHint;

  /// Título do interruptor de notificar estoque baixo.
  ///
  /// In pt, this message translates to:
  /// **'Notificar estoque baixo'**
  String get settingsNotifyLowStock;

  /// Descrição do interruptor de notificar estoque baixo.
  ///
  /// In pt, this message translates to:
  /// **'Alertas quando estoque está baixo'**
  String get settingsNotifyLowStockHint;

  /// Título do controle do limite de estoque baixo.
  ///
  /// In pt, this message translates to:
  /// **'Limite de estoque baixo'**
  String get settingsLowStockThreshold;

  /// Quantidade de unidades exibida no controle deslizante.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 unidade} other{{count} unidades}}'**
  String settingsUnitsCount(int count);

  /// Título da seção de segurança.
  ///
  /// In pt, this message translates to:
  /// **'Segurança'**
  String get settingsSecurityTitle;

  /// Título do interruptor de exigir senha.
  ///
  /// In pt, this message translates to:
  /// **'Exigir senha'**
  String get settingsRequirePassword;

  /// Descrição do interruptor de exigir senha.
  ///
  /// In pt, this message translates to:
  /// **'Solicitar senha ao abrir o aplicativo'**
  String get settingsRequirePasswordHint;

  /// Título do controle do tempo de bloqueio.
  ///
  /// In pt, this message translates to:
  /// **'Tempo de bloqueio'**
  String get settingsLockTimeout;

  /// Minutos abreviados exibidos no controle deslizante.
  ///
  /// In pt, this message translates to:
  /// **'{count} min'**
  String settingsMinutesShort(int count);

  /// Título do interruptor de múltiplos usuários.
  ///
  /// In pt, this message translates to:
  /// **'Permitir múltiplos usuários'**
  String get settingsAllowMultiUser;

  /// Descrição do interruptor de múltiplos usuários.
  ///
  /// In pt, this message translates to:
  /// **'Habilitar gestão de usuários'**
  String get settingsAllowMultiUserHint;

  /// Título da seção de aparência.
  ///
  /// In pt, this message translates to:
  /// **'Aparência'**
  String get settingsAppearanceTitle;

  /// Título do interruptor de tema escuro.
  ///
  /// In pt, this message translates to:
  /// **'Tema escuro'**
  String get settingsDarkTheme;

  /// Descrição do interruptor de tema escuro.
  ///
  /// In pt, this message translates to:
  /// **'Ativar modo escuro'**
  String get settingsDarkThemeHint;

  /// Título da escolha da cor primária.
  ///
  /// In pt, this message translates to:
  /// **'Cor primária'**
  String get settingsPrimaryColor;

  /// Descrição da escolha da cor primária.
  ///
  /// In pt, this message translates to:
  /// **'Cor principal do aplicativo'**
  String get settingsPrimaryColorHint;

  /// Título da seção de limpeza de dados.
  ///
  /// In pt, this message translates to:
  /// **'Limpeza de Dados'**
  String get settingsDataCleanupTitle;

  /// Título do interruptor de limpeza automática de logs.
  ///
  /// In pt, this message translates to:
  /// **'Limpeza automática de logs'**
  String get settingsAutoCleanLogs;

  /// Descrição do interruptor de limpeza automática.
  ///
  /// In pt, this message translates to:
  /// **'Remover logs antigos automaticamente'**
  String get settingsAutoCleanLogsHint;

  /// Título do controle de retenção de logs.
  ///
  /// In pt, this message translates to:
  /// **'Dias para manter logs'**
  String get settingsLogRetentionDays;

  /// Quantidade de dias exibida no controle deslizante.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 dia} other{{count} dias}}'**
  String settingsDaysCount(int count);

  /// Título da ação que abre a análise de logs.
  ///
  /// In pt, this message translates to:
  /// **'Analisar logs do sistema'**
  String get settingsAnalyzeLogs;

  /// Descrição da ação que abre a análise de logs.
  ///
  /// In pt, this message translates to:
  /// **'Abrir análise detalhada dos logs'**
  String get settingsAnalyzeLogsHint;

  /// Título da ação de limpar logs antigos.
  ///
  /// In pt, this message translates to:
  /// **'Limpar logs antigos agora'**
  String get settingsCleanOldLogsNow;

  /// Descrição da ação de limpar logs antigos.
  ///
  /// In pt, this message translates to:
  /// **'Remover logs com base na configuração'**
  String get settingsCleanOldLogsNowHint;

  /// Título da ação de limpar todos os dados.
  ///
  /// In pt, this message translates to:
  /// **'Limpar todos os dados'**
  String get settingsClearAllData;

  /// Descrição da ação de limpar todos os dados.
  ///
  /// In pt, this message translates to:
  /// **'Remover TODOS os dados do sistema'**
  String get settingsClearAllDataHint;

  /// Título da tela de usuários.
  ///
  /// In pt, this message translates to:
  /// **'Gestão de Usuários'**
  String get usersTitle;

  /// Aviso de erro ao carregar os usuários.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar usuários: {message}'**
  String usersLoadError(String message);

  /// Aviso de usuário excluído.
  ///
  /// In pt, this message translates to:
  /// **'Usuário \"{name}\" excluído com sucesso!'**
  String usersDeleted(String name);

  /// Aviso de usuário adicionado.
  ///
  /// In pt, this message translates to:
  /// **'Usuário \"{name}\" adicionado com sucesso!'**
  String usersAdded(String name);

  /// Aviso de usuário atualizado.
  ///
  /// In pt, this message translates to:
  /// **'Usuário \"{name}\" atualizado com sucesso!'**
  String usersUpdated(String name);

  /// Título do diálogo de excluir usuário.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar Exclusão'**
  String get usersDeleteConfirmTitle;

  /// Pergunta de confirmação para excluir um usuário.
  ///
  /// In pt, this message translates to:
  /// **'Deseja realmente excluir o usuário \"{name}\"?'**
  String usersDeleteConfirmMessage(String name);

  /// Valor exibido quando o usuário não tem email.
  ///
  /// In pt, this message translates to:
  /// **'N/A'**
  String get usersNotAvailable;

  /// Rótulo do nível de permissão nos detalhes do usuário.
  ///
  /// In pt, this message translates to:
  /// **'Nível de Permissão'**
  String get usersPermissionLevel;

  /// Rótulo da data de cadastro nos detalhes do usuário.
  ///
  /// In pt, this message translates to:
  /// **'Data de Cadastro'**
  String get usersRegistrationDate;

  /// Rótulo da última atualização nos detalhes do usuário.
  ///
  /// In pt, this message translates to:
  /// **'Última Atualização'**
  String get usersLastUpdate;

  /// Título do formulário ao criar usuário.
  ///
  /// In pt, this message translates to:
  /// **'Novo Usuário'**
  String get usersNewUser;

  /// Título do formulário ao editar usuário.
  ///
  /// In pt, this message translates to:
  /// **'Editar Usuário'**
  String get usersEditUser;

  /// Rótulo do campo nome do usuário (obrigatório).
  ///
  /// In pt, this message translates to:
  /// **'Nome *'**
  String get usersNameLabel;

  /// Exemplo do campo nome do usuário.
  ///
  /// In pt, this message translates to:
  /// **'Ex: João da Silva'**
  String get usersNameHint;

  /// Rótulo do campo email do usuário (obrigatório).
  ///
  /// In pt, this message translates to:
  /// **'Email *'**
  String get usersEmailLabel;

  /// Rótulo do campo senha ao criar usuário.
  ///
  /// In pt, this message translates to:
  /// **'Senha *'**
  String get usersPasswordLabel;

  /// Rótulo do campo senha ao editar usuário.
  ///
  /// In pt, this message translates to:
  /// **'Nova Senha (deixe vazio para manter)'**
  String get usersNewPasswordLabel;

  /// Exemplo do campo senha.
  ///
  /// In pt, this message translates to:
  /// **'Ex: S3nh@F0rt3'**
  String get usersPasswordHint;

  /// Dica do botão que oculta a senha.
  ///
  /// In pt, this message translates to:
  /// **'Ocultar senha'**
  String get usersHidePassword;

  /// Dica do botão que mostra a senha.
  ///
  /// In pt, this message translates to:
  /// **'Mostrar senha'**
  String get usersShowPassword;

  /// Texto de ajuda do campo senha.
  ///
  /// In pt, this message translates to:
  /// **'Mínimo 8 caracteres, com maiúscula, minúscula e número'**
  String get usersPasswordHelper;

  /// Erro quando a senha está vazia.
  ///
  /// In pt, this message translates to:
  /// **'Senha é obrigatória'**
  String get usersPasswordRequired;

  /// Rótulo do seletor de nível de permissão.
  ///
  /// In pt, this message translates to:
  /// **'Nível de Permissão *'**
  String get usersPermissionLevelLabel;

  /// Exemplo do seletor de nível de permissão.
  ///
  /// In pt, this message translates to:
  /// **'Ex: Usuário Comum'**
  String get usersPermissionLevelHint;

  /// Nível de permissão de usuário comum.
  ///
  /// In pt, this message translates to:
  /// **'Usuário Comum'**
  String get usersLevelCommon;

  /// Nível de permissão de administrador.
  ///
  /// In pt, this message translates to:
  /// **'Administrador'**
  String get usersLevelAdmin;

  /// Botão que adiciona o usuário.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar Usuário'**
  String get usersAddUser;

  /// Botão que salva as alterações do usuário.
  ///
  /// In pt, this message translates to:
  /// **'Salvar Alterações'**
  String get usersSaveChanges;

  /// Título da lista de usuários.
  ///
  /// In pt, this message translates to:
  /// **'Usuários Cadastrados'**
  String get usersRegisteredTitle;

  /// Título do estado vazio da lista de usuários.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum usuário cadastrado'**
  String get usersEmptyTitle;

  /// Mensagem do estado vazio da lista de usuários.
  ///
  /// In pt, this message translates to:
  /// **'Lista de usuários vazia.'**
  String get usersEmptyMessage;

  /// Rótulo de acessibilidade da lista de usuários vazia.
  ///
  /// In pt, this message translates to:
  /// **'Lista de usuários vazia. Nenhum usuário cadastrado.'**
  String get usersEmptySemantics;

  /// Título da tela de configurações de dados padrão.
  ///
  /// In pt, this message translates to:
  /// **'Configurações de Dados Padrão'**
  String get systemConfigTitle;

  /// Texto exibido antes dos dados carregarem.
  ///
  /// In pt, this message translates to:
  /// **'Carregando dados...'**
  String get systemConfigLoadingData;

  /// Aviso de unidade de medida duplicada.
  ///
  /// In pt, this message translates to:
  /// **'Unidade de medida já adicionada.'**
  String get systemConfigUnitAlreadyAdded;

  /// Botão e título do diálogo de restaurar o padrão.
  ///
  /// In pt, this message translates to:
  /// **'Restaurar padrão'**
  String get systemConfigRestoreDefault;

  /// Botão que exporta a configuração.
  ///
  /// In pt, this message translates to:
  /// **'Exportar'**
  String get systemConfigExport;

  /// Botão que importa a configuração.
  ///
  /// In pt, this message translates to:
  /// **'Importar'**
  String get systemConfigImport;

  /// Título do atalho para as categorias de produtos.
  ///
  /// In pt, this message translates to:
  /// **'Categorias de produtos'**
  String get systemConfigProductCategories;

  /// Descrição do atalho para as categorias de produtos.
  ///
  /// In pt, this message translates to:
  /// **'O cadastro de categorias é centralizado e pode ser gerenciado em uma tela dedicada.'**
  String get systemConfigProductCategoriesHint;

  /// Título da seção de unidades de medida.
  ///
  /// In pt, this message translates to:
  /// **'Unidades de medida padrão'**
  String get systemConfigMeasurementUnits;

  /// Rótulo do campo de nova unidade de medida.
  ///
  /// In pt, this message translates to:
  /// **'Nova unidade'**
  String get systemConfigNewUnit;

  /// Exemplo do campo de nova unidade de medida.
  ///
  /// In pt, this message translates to:
  /// **'Ex.: UN, KG, CX'**
  String get systemConfigNewUnitHint;

  /// Dica do botão que adiciona a unidade.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar unidade'**
  String get systemConfigAddUnit;

  /// Título do estado vazio das unidades.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma unidade adicionada.'**
  String get systemConfigNoUnits;

  /// Mensagem do estado vazio das unidades.
  ///
  /// In pt, this message translates to:
  /// **'Lista de unidades vazia.'**
  String get systemConfigNoUnitsMessage;

  /// Rótulo de acessibilidade da lista de unidades vazia.
  ///
  /// In pt, this message translates to:
  /// **'Lista de unidades vazia. Nenhuma unidade adicionada.'**
  String get systemConfigNoUnitsSemantics;

  /// Título da seção de tipos de pagamento.
  ///
  /// In pt, this message translates to:
  /// **'Tipos de pagamento padrão'**
  String get systemConfigPaymentTypes;

  /// Título da seção de parâmetros de relatórios.
  ///
  /// In pt, this message translates to:
  /// **'Parâmetros técnicos de relatórios'**
  String get systemConfigReportParams;

  /// Interruptor do relatório de vendas por período.
  ///
  /// In pt, this message translates to:
  /// **'Habilitar vendas por período'**
  String get systemConfigEnableSalesByPeriod;

  /// Interruptor do relatório de produtos mais vendidos.
  ///
  /// In pt, this message translates to:
  /// **'Habilitar produtos mais vendidos'**
  String get systemConfigEnableTopProducts;

  /// Rótulo do campo de período padrão.
  ///
  /// In pt, this message translates to:
  /// **'Período padrão (dias)'**
  String get systemConfigDefaultPeriod;

  /// Exemplo do campo de período padrão.
  ///
  /// In pt, this message translates to:
  /// **'Ex: 30'**
  String get systemConfigDefaultPeriodHint;

  /// Título da seção de manutenção e segurança.
  ///
  /// In pt, this message translates to:
  /// **'Configurações de manutenção e segurança'**
  String get systemConfigMaintenanceSecurity;

  /// Título do diálogo de importar configurações.
  ///
  /// In pt, this message translates to:
  /// **'Importar configurações'**
  String get systemConfigImportTitle;

  /// Pergunta de confirmação para importar configurações.
  ///
  /// In pt, this message translates to:
  /// **'Esta ação sobrescreve a configuração atual. Deseja continuar?'**
  String get systemConfigImportConfirm;

  /// Título do diálogo de limpar logs antigos.
  ///
  /// In pt, this message translates to:
  /// **'Limpar Logs Antigos'**
  String get systemConfigCleanOldLogsTitle;

  /// Pergunta de confirmação para limpar logs antigos.
  ///
  /// In pt, this message translates to:
  /// **'{days, plural, =1{Deseja remover logs com mais de 1 dia?} other{Deseja remover logs com mais de {days} dias?}}'**
  String systemConfigCleanOldLogsConfirm(int days);

  /// Título do diálogo de limpar todos os dados.
  ///
  /// In pt, this message translates to:
  /// **'ATENÇÃO!'**
  String get systemConfigWarningTitle;

  /// Pergunta de confirmação para limpar todos os dados.
  ///
  /// In pt, this message translates to:
  /// **'Esta ação irá REMOVER TODOS OS DADOS do sistema (clientes, produtos, notas fiscais, usuários e logs).\n\nEsta ação NÃO PODE ser desfeita!\n\nTem certeza que deseja continuar?'**
  String get systemConfigClearAllConfirm;

  /// Botão de confirmar a limpeza de todos os dados.
  ///
  /// In pt, this message translates to:
  /// **'Sim, Limpar Tudo'**
  String get systemConfigClearAllAction;

  /// Pergunta de confirmação para restaurar o padrão.
  ///
  /// In pt, this message translates to:
  /// **'Deseja restaurar as configurações para os valores padrão?'**
  String get systemConfigRestoreConfirm;

  /// Aviso de período padrão inválido.
  ///
  /// In pt, this message translates to:
  /// **'Informe um período padrão válido (maior que zero).'**
  String get systemConfigInvalidPeriod;

  /// Título da seção de análise de logs do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Análise de Logs do Sistema'**
  String get systemConfigLogAnalysisTitle;

  /// Título da ação que abre os logs de erro.
  ///
  /// In pt, this message translates to:
  /// **'Analisar logs de erro do sistema'**
  String get systemConfigAnalyzeErrorLogs;

  /// Rótulo de campo obrigatório: o nome do campo seguido de asterisco.
  ///
  /// In pt, this message translates to:
  /// **'{field} *'**
  String fieldRequiredMarker(String field);

  /// Texto lido por leitor de tela para um par rótulo e valor.
  ///
  /// In pt, this message translates to:
  /// **'{label}: {value}'**
  String semanticsLabelValue(String label, String value);

  /// Título dos diálogos de confirmação de exclusão.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar Exclusão'**
  String get confirmDeleteTitle;

  /// Botão que cria um novo registro.
  ///
  /// In pt, this message translates to:
  /// **'Criar'**
  String get actionCreate;

  /// Exemplo de preço em reais.
  ///
  /// In pt, this message translates to:
  /// **'Ex: 10,50'**
  String get hintPrice;

  /// Exemplo de quantidade em estoque.
  ///
  /// In pt, this message translates to:
  /// **'Ex: 10'**
  String get hintStock;

  /// Exemplo de código de produto.
  ///
  /// In pt, this message translates to:
  /// **'Ex: PROD-001'**
  String get hintProductCode;

  /// Rótulo do campo de nome no cadastro de produto.
  ///
  /// In pt, this message translates to:
  /// **'Nome do Produto'**
  String get productsFieldProductName;

  /// Rótulo do campo de preço do produto, com a moeda.
  ///
  /// In pt, this message translates to:
  /// **'Preço (R\$)'**
  String get productsFieldPriceBrl;

  /// Rótulo do identificador do produto nas informações do sistema.
  ///
  /// In pt, this message translates to:
  /// **'ID'**
  String get productsFieldId;

  /// Rótulo da data em que o produto foi cadastrado.
  ///
  /// In pt, this message translates to:
  /// **'Data de Cadastro'**
  String get productsFieldRegistrationDate;

  /// Rótulo da data da última atualização do produto.
  ///
  /// In pt, this message translates to:
  /// **'Data de Atualização'**
  String get productsFieldUpdateDate;

  /// Exemplo de nome de produto.
  ///
  /// In pt, this message translates to:
  /// **'Ex: Smartphone'**
  String get productsHintName;

  /// Exemplo de descrição de produto.
  ///
  /// In pt, this message translates to:
  /// **'Ex: Smartphone com 128GB de armazenamento'**
  String get productsHintDescription;

  /// Erro de preço que não é um número válido ou é negativo.
  ///
  /// In pt, this message translates to:
  /// **'Preço inválido'**
  String get productsPriceInvalid;

  /// Erro de estoque que não é um inteiro válido ou é negativo.
  ///
  /// In pt, this message translates to:
  /// **'Estoque inválido'**
  String get productsStockInvalid;

  /// Dica e erro do seletor de categoria do produto.
  ///
  /// In pt, this message translates to:
  /// **'Selecione uma categoria'**
  String get productsSelectCategory;

  /// Dica do botão que abre o diálogo de nova categoria no cadastro de produto.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar nova categoria'**
  String get productsAddCategoryTooltip;

  /// Título da tela de detalhes do produto.
  ///
  /// In pt, this message translates to:
  /// **'Detalhes do Produto'**
  String get productsDetailsTitle;

  /// Título do cartão com os dados editáveis do produto.
  ///
  /// In pt, this message translates to:
  /// **'Informações do Produto'**
  String get productsInfoTitle;

  /// Título do cartão com ID e datas do produto.
  ///
  /// In pt, this message translates to:
  /// **'Informações do Sistema'**
  String get productsSystemInfoTitle;

  /// Botão que salva a edição do produto.
  ///
  /// In pt, this message translates to:
  /// **'Salvar Alterações'**
  String get productsSaveChanges;

  /// Mensagem do diálogo de confirmação de exclusão de produto.
  ///
  /// In pt, this message translates to:
  /// **'Tem certeza que deseja excluir este produto?'**
  String get productsDeleteConfirm;

  /// Aviso de produto atualizado.
  ///
  /// In pt, this message translates to:
  /// **'Produto atualizado com sucesso!'**
  String get productsUpdatedSuccess;

  /// Aviso de produto excluído.
  ///
  /// In pt, this message translates to:
  /// **'Produto deletado com sucesso!'**
  String get productsDeletedSuccess;

  /// Aviso de produto cadastrado.
  ///
  /// In pt, this message translates to:
  /// **'Produto cadastrado com sucesso!'**
  String get productsRegisteredSuccess;

  /// Título da tela de cadastro de produto.
  ///
  /// In pt, this message translates to:
  /// **'Cadastro de Produto'**
  String get productsRegisterTitle;

  /// Cabeçalho do formulário de produto novo.
  ///
  /// In pt, this message translates to:
  /// **'Novo Produto'**
  String get productsNew;

  /// Botão que envia o formulário de produto novo.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar Produto'**
  String get productsAddButton;

  /// Rótulo do botão de adicionar produto enquanto salva.
  ///
  /// In pt, this message translates to:
  /// **'Adicionando...'**
  String get productsAdding;

  /// Dica do botão de código quando a geração automática está ligada.
  ///
  /// In pt, this message translates to:
  /// **'Desativar geração automática'**
  String get productsCodeAutoOff;

  /// Dica do botão de código quando a geração automática está desligada.
  ///
  /// In pt, this message translates to:
  /// **'Gerar código automaticamente'**
  String get productsCodeAutoOn;

  /// Título da lista de produtos.
  ///
  /// In pt, this message translates to:
  /// **'Produtos Cadastrados'**
  String get productsListTitle;

  /// Título do estado vazio da lista de produtos.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum produto cadastrado'**
  String get productsEmptyTitle;

  /// Mensagem do estado vazio da lista de produtos.
  ///
  /// In pt, this message translates to:
  /// **'Lista de produtos vazia.'**
  String get productsEmptyMessage;

  /// Texto de leitor de tela do estado vazio da lista de produtos.
  ///
  /// In pt, this message translates to:
  /// **'Lista de produtos vazia. Nenhum produto cadastrado.'**
  String get productsEmptySemantics;

  /// Subtítulo do cartão de produto na lista: código, preço já formatado e estoque.
  ///
  /// In pt, this message translates to:
  /// **'Código: {code}\n{price} - Estoque: {stock}'**
  String productsItemSubtitle(String code, String price, int stock);

  /// Título da tela de gerenciamento de categorias.
  ///
  /// In pt, this message translates to:
  /// **'Gerenciar Categorias'**
  String get categoriesManageTitle;

  /// Botão e título do diálogo de categoria nova.
  ///
  /// In pt, this message translates to:
  /// **'Nova Categoria'**
  String get categoriesNew;

  /// Título do diálogo de edição de categoria.
  ///
  /// In pt, this message translates to:
  /// **'Editar Categoria'**
  String get categoriesEdit;

  /// Exemplo de nome de categoria.
  ///
  /// In pt, this message translates to:
  /// **'Ex: Eletrônicos'**
  String get categoriesHintName;

  /// Exemplo de descrição de categoria.
  ///
  /// In pt, this message translates to:
  /// **'Ex: Produtos eletrônicos em geral'**
  String get categoriesHintDescription;

  /// Aviso de categoria criada.
  ///
  /// In pt, this message translates to:
  /// **'Categoria criada com sucesso'**
  String get categoriesCreatedSuccess;

  /// Aviso de categoria atualizada.
  ///
  /// In pt, this message translates to:
  /// **'Categoria atualizada com sucesso'**
  String get categoriesUpdatedSuccess;

  /// Aviso de categoria removida.
  ///
  /// In pt, this message translates to:
  /// **'Categoria removida com sucesso'**
  String get categoriesDeletedSuccess;

  /// Título do estado vazio da lista de categorias.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma categoria cadastrada'**
  String get categoriesEmptyTitle;

  /// Mensagem do estado vazio da lista de categorias.
  ///
  /// In pt, this message translates to:
  /// **'Lista de categorias vazia. Nenhuma categoria cadastrada. Toque no botão + para adicionar.'**
  String get categoriesEmptyMessage;

  /// Título do erro ao carregar a lista de categorias.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar categorias'**
  String get categoriesLoadError;

  /// Erro ao carregar categorias no seletor do produto, com a mensagem do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar categorias: {message}'**
  String categoriesLoadErrorWithMessage(String message);

  /// Mensagem do diálogo de confirmação de exclusão de categoria.
  ///
  /// In pt, this message translates to:
  /// **'Tem certeza que deseja excluir a categoria \"{name}\"?\n\nEsta ação não poderá ser desfeita e falhará se houver produtos associados.'**
  String categoriesDeleteConfirm(String name);

  /// Botão que salva as alterações de um cadastro em edição.
  ///
  /// In pt, this message translates to:
  /// **'Salvar Alterações'**
  String get actionSaveChanges;

  /// Botão de confirmação simples de diálogo.
  ///
  /// In pt, this message translates to:
  /// **'OK'**
  String get actionOk;

  /// Dica do botão que remove um item nomeado.
  ///
  /// In pt, this message translates to:
  /// **'Remover {item}'**
  String actionRemoveItem(String item);

  /// Rótulo do campo nome completo de pessoa física.
  ///
  /// In pt, this message translates to:
  /// **'Nome Completo'**
  String get fieldFullName;

  /// Rótulo do campo razão social de pessoa jurídica.
  ///
  /// In pt, this message translates to:
  /// **'Razão Social'**
  String get fieldCompanyName;

  /// Rótulo da data em que o cadastro foi criado.
  ///
  /// In pt, this message translates to:
  /// **'Data de Cadastro'**
  String get fieldRegistrationDate;

  /// Rótulo da data da última atualização do cadastro.
  ///
  /// In pt, this message translates to:
  /// **'Última Atualização'**
  String get fieldLastUpdate;

  /// Exemplo no campo nome completo.
  ///
  /// In pt, this message translates to:
  /// **'Ex: João da Silva'**
  String get hintFullName;

  /// Exemplo no campo CNPJ.
  ///
  /// In pt, this message translates to:
  /// **'Ex: 00.000.000/0000-00'**
  String get hintCnpj;

  /// Exemplo em campo de data somente leitura.
  ///
  /// In pt, this message translates to:
  /// **'Ex: 01/01/2023'**
  String get hintDate;

  /// Exemplo no campo razão social do cadastro de pessoa.
  ///
  /// In pt, this message translates to:
  /// **'Ex: Empresa Silva LTDA'**
  String get hintCompanyName;

  /// Texto secundário de estado vazio de uma lista.
  ///
  /// In pt, this message translates to:
  /// **'Lista vazia.'**
  String get listEmptySubMessage;

  /// Descrição de acessibilidade do estado vazio de uma lista.
  ///
  /// In pt, this message translates to:
  /// **'Lista vazia. {message}'**
  String listEmptySemantic(String message);

  /// Mensagem de erro genérica seguida do detalhe vindo do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Erro: {error}'**
  String errorWithMessage(String error);

  /// Tipo de pessoa: pessoa física.
  ///
  /// In pt, this message translates to:
  /// **'Pessoa Física'**
  String get personTypeIndividual;

  /// Tipo de pessoa: pessoa jurídica.
  ///
  /// In pt, this message translates to:
  /// **'Pessoa Jurídica'**
  String get personTypeCompany;

  /// Título da tela de cadastro de pessoa.
  ///
  /// In pt, this message translates to:
  /// **'Cadastro de Pessoa'**
  String get personRegistrationTitle;

  /// Aviso de cadastro de pessoa concluído.
  ///
  /// In pt, this message translates to:
  /// **'Cadastro realizado com sucesso!'**
  String get personRegistrationSuccess;

  /// Botão que valida o formulário de cadastro de pessoa.
  ///
  /// In pt, this message translates to:
  /// **'Validar Dados'**
  String get personValidateData;

  /// Pergunta de confirmação para excluir uma pessoa.
  ///
  /// In pt, this message translates to:
  /// **'Deseja realmente excluir \"{name}\"?'**
  String personDeleteConfirm(String name);

  /// Título da tela de edição de pessoa física.
  ///
  /// In pt, this message translates to:
  /// **'Editar Pessoa Física'**
  String get customerEditTitle;

  /// Título do diálogo de exclusão de pessoa física.
  ///
  /// In pt, this message translates to:
  /// **'Excluir pessoa física'**
  String get customerDeleteTitle;

  /// Título da tela de edição de pessoa jurídica.
  ///
  /// In pt, this message translates to:
  /// **'Editar Pessoa Jurídica'**
  String get companyEditTitle;

  /// Título do diálogo de exclusão de pessoa jurídica.
  ///
  /// In pt, this message translates to:
  /// **'Excluir pessoa jurídica'**
  String get companyDeleteTitle;

  /// Exemplo no campo razão social da edição de pessoa jurídica.
  ///
  /// In pt, this message translates to:
  /// **'Ex: Loja de Departamentos S.A.'**
  String get companyEditNameHint;

  /// Estado vazio da lista de pessoas físicas.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma pessoa física cadastrada.'**
  String get customerListEmpty;

  /// Estado vazio da lista de pessoas jurídicas.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma pessoa jurídica cadastrada.'**
  String get companyListEmpty;

  /// Subtítulo do cartão de pessoa física na lista.
  ///
  /// In pt, this message translates to:
  /// **'CPF: {cpf} • E-mail: {email} • Telefone: {phone}'**
  String customerListSubtitle(String cpf, String email, String phone);

  /// Subtítulo do cartão de pessoa jurídica na lista.
  ///
  /// In pt, this message translates to:
  /// **'CNPJ: {cnpj} • E-mail: {email} • Telefone: {phone}'**
  String companyListSubtitle(String cnpj, String email, String phone);

  /// Título da tela de cadastro de nota fiscal.
  ///
  /// In pt, this message translates to:
  /// **'Cadastro de Nota Fiscal'**
  String get salesInvoiceTitle;

  /// Rótulo do campo número da nota.
  ///
  /// In pt, this message translates to:
  /// **'Número da Nota'**
  String get salesInvoiceNumberLabel;

  /// Nome do campo número da nota usado em mensagens de validação.
  ///
  /// In pt, this message translates to:
  /// **'Número da nota'**
  String get salesInvoiceNumberFieldName;

  /// Exemplo no campo número da nota.
  ///
  /// In pt, this message translates to:
  /// **'Ex: 123456'**
  String get salesInvoiceNumberHint;

  /// Dica do botão que desliga a geração automática do número da nota.
  ///
  /// In pt, this message translates to:
  /// **'Desativar geração automática'**
  String get salesAutoNumberDisable;

  /// Dica do botão que liga a geração automática do número da nota.
  ///
  /// In pt, this message translates to:
  /// **'Gerar número automaticamente'**
  String get salesAutoNumberEnable;

  /// Tipo de nota de saída, uma venda.
  ///
  /// In pt, this message translates to:
  /// **'Saída (Venda)'**
  String get salesTypeExit;

  /// Tipo de nota de entrada, uma compra.
  ///
  /// In pt, this message translates to:
  /// **'Entrada (Compra)'**
  String get salesTypeEntry;

  /// Rótulo do seletor de cliente ou empresa da nota.
  ///
  /// In pt, this message translates to:
  /// **'Cliente ou Empresa'**
  String get salesPersonLabel;

  /// Erro do seletor de cliente ou empresa vazio.
  ///
  /// In pt, this message translates to:
  /// **'Selecione um cliente ou empresa'**
  String get salesPersonRequired;

  /// Rótulo da forma de pagamento.
  ///
  /// In pt, this message translates to:
  /// **'Forma de Pagamento'**
  String get salesPaymentMethodLabel;

  /// Exemplo no seletor de forma de pagamento.
  ///
  /// In pt, this message translates to:
  /// **'Ex: Dinheiro, Cartão, Pix'**
  String get salesPaymentMethodHint;

  /// Erro do seletor de forma de pagamento vazio.
  ///
  /// In pt, this message translates to:
  /// **'Selecione uma forma de pagamento'**
  String get salesPaymentMethodRequired;

  /// Título da seção de itens da nota.
  ///
  /// In pt, this message translates to:
  /// **'Itens'**
  String get salesItemsTitle;

  /// Botão que adiciona um item à nota.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar Item'**
  String get salesAddItem;

  /// Estado vazio da lista de itens da nota.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum item adicionado'**
  String get salesNoItems;

  /// Texto secundário do estado vazio da lista de itens.
  ///
  /// In pt, this message translates to:
  /// **'Lista de itens vazia.'**
  String get salesNoItemsSub;

  /// Descrição de acessibilidade do estado vazio da lista de itens.
  ///
  /// In pt, this message translates to:
  /// **'Lista de itens vazia. Nenhum item adicionado.'**
  String get salesNoItemsSemantic;

  /// Botão que salva a nota fiscal.
  ///
  /// In pt, this message translates to:
  /// **'Salvar Nota Fiscal'**
  String get salesSaveInvoice;

  /// Título do diálogo de remoção de item da nota.
  ///
  /// In pt, this message translates to:
  /// **'Remover Item'**
  String get salesRemoveItemTitle;

  /// Confirmação de remoção de item da nota.
  ///
  /// In pt, this message translates to:
  /// **'Tem certeza que deseja remover o item \"{product}\" da nota?'**
  String salesRemoveItemConfirm(String product);

  /// Título do diálogo de confirmação de remoção de linha.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar Remoção'**
  String get salesConfirmRemovalTitle;

  /// Confirmação de remoção de linha da nota.
  ///
  /// In pt, this message translates to:
  /// **'Tem certeza que deseja remover {product} da nota?'**
  String salesConfirmRemovalMessage(String product);

  /// Descrição de acessibilidade de uma linha da nota.
  ///
  /// In pt, this message translates to:
  /// **'{product}, {quantity} vezes {price}'**
  String salesLineSemantic(String product, int quantity, String price);

  /// Subtítulo de uma linha da nota com quantidade e preço.
  ///
  /// In pt, this message translates to:
  /// **'{quantity}x {price}'**
  String salesLineSubtitle(int quantity, String price);

  /// Título do diálogo de quantidade de um produto.
  ///
  /// In pt, this message translates to:
  /// **'Quantidade de {product}'**
  String salesQuantityTitle(String product);

  /// Descrição de acessibilidade do seletor de quantidade.
  ///
  /// In pt, this message translates to:
  /// **'Quantidade'**
  String get salesQuantityLabel;

  /// Estoque disponível numa nota de saída.
  ///
  /// In pt, this message translates to:
  /// **'Estoque disponível: {count}'**
  String salesStockAvailable(int count);

  /// Estoque atual numa nota de entrada.
  ///
  /// In pt, this message translates to:
  /// **'Estoque atual: {count}'**
  String salesStockCurrent(int count);

  /// Aviso de produto sem estoque para saída.
  ///
  /// In pt, this message translates to:
  /// **'Sem estoque disponível'**
  String get salesNoStockAvailable;

  /// Rótulo do valor total da nota.
  ///
  /// In pt, this message translates to:
  /// **'Valor Total'**
  String get salesTotalValue;

  /// Rótulo do valor total na faixa de total da nota.
  ///
  /// In pt, this message translates to:
  /// **'Valor Total:'**
  String get salesTotalValueColon;

  /// Descrição de acessibilidade da faixa de total da nota.
  ///
  /// In pt, this message translates to:
  /// **'Valor Total: {total}'**
  String salesTotalSemantic(String total);

  /// Título do diálogo de escolha de produto.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar Produto'**
  String get salesSelectProductTitle;

  /// Estado vazio do diálogo de produtos.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum produto disponível'**
  String get salesNoProductsAvailable;

  /// Texto secundário do estado vazio do diálogo de produtos.
  ///
  /// In pt, this message translates to:
  /// **'Não há produtos para adicionar.'**
  String get salesNoProductsToAdd;

  /// Descrição de acessibilidade do estado vazio do diálogo de produtos.
  ///
  /// In pt, this message translates to:
  /// **'Não há produtos para adicionar. Nenhum produto disponível.'**
  String get salesNoProductsSemantic;

  /// Descrição de acessibilidade de um produto no diálogo de escolha.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar produto: {product}, preço: {price}, estoque: {stock}'**
  String salesAddProductSemantic(String product, String price, int stock);

  /// Dica de acessibilidade ao tocar num produto do diálogo de escolha.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar produto à nota'**
  String get salesAddProductHint;

  /// Subtítulo de um produto no diálogo de escolha.
  ///
  /// In pt, this message translates to:
  /// **'{price} - Estoque: {stock}'**
  String salesProductSubtitle(String price, int stock);

  /// Erro ao carregar a lista de notas, seguido do detalhe do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar notas fiscais! {message}'**
  String salesLoadInvoicesError(String message);

  /// Erro ao carregar os produtos, seguido do detalhe do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar produtos! {message}'**
  String salesLoadProductsError(String message);

  /// Aviso de nota fiscal cadastrada.
  ///
  /// In pt, this message translates to:
  /// **'Nota Fiscal \"{number}\" cadastrada com sucesso!'**
  String salesSavedSuccess(String number);

  /// Rótulo do total de todas as notas da lista.
  ///
  /// In pt, this message translates to:
  /// **'Valor Total das Vendas'**
  String get salesTotalSalesValue;

  /// Quantidade de notas fiscais na lista.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 nota fiscal} other{{count} notas fiscais}}'**
  String salesInvoiceCount(int count);

  /// Estado vazio da lista de notas fiscais.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma nota fiscal cadastrada'**
  String get salesEmptyInvoices;

  /// Texto secundário do estado vazio da lista de notas.
  ///
  /// In pt, this message translates to:
  /// **'Lista de notas fiscais vazia.'**
  String get salesEmptyInvoicesSub;

  /// Descrição de acessibilidade do estado vazio da lista de notas.
  ///
  /// In pt, this message translates to:
  /// **'Lista de notas fiscais vazia. Nenhuma nota fiscal cadastrada.'**
  String get salesEmptyInvoicesSemantic;

  /// Mensagem de carregamento da lista de notas.
  ///
  /// In pt, this message translates to:
  /// **'Carregando vendas...'**
  String get salesLoadingSales;

  /// Mensagem de carregamento dos produtos.
  ///
  /// In pt, this message translates to:
  /// **'Carregando produtos...'**
  String get salesLoadingProducts;

  /// Botão flutuante que abre o cadastro de nota fiscal.
  ///
  /// In pt, this message translates to:
  /// **'Nova Nota Fiscal'**
  String get salesNewInvoice;

  /// Aviso ao tentar criar nota antes de os dados carregarem.
  ///
  /// In pt, this message translates to:
  /// **'Aguarde o carregamento completo dos dados para continuar.'**
  String get salesWaitForData;

  /// Erro ao criar nota sem clientes nem empresas.
  ///
  /// In pt, this message translates to:
  /// **'Erro: Nenhum cliente ou empresa cadastrada!'**
  String get salesNoPeopleRegistered;

  /// Erro ao criar nota sem produtos.
  ///
  /// In pt, this message translates to:
  /// **'Erro: Nenhum produto cadastrado!'**
  String get salesNoProductsRegistered;

  /// Título curto da nota no cartão.
  ///
  /// In pt, this message translates to:
  /// **'NF {number}'**
  String salesInvoiceShort(String number);

  /// Identificador da nota no cartão.
  ///
  /// In pt, this message translates to:
  /// **'ID: {id}'**
  String salesInvoiceId(String id);

  /// Quantidade de itens de uma nota.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} itens}}'**
  String salesItemCount(int count);

  /// Descrição de acessibilidade do cartão da nota.
  ///
  /// In pt, this message translates to:
  /// **'Nota Fiscal {number}, Cliente: {customer}, Data: {date}, {items}, Valor total: {total}'**
  String salesCardSemantic(String number, String customer, String date, String items, String total);

  /// Dica de acessibilidade ao tocar no cartão da nota.
  ///
  /// In pt, this message translates to:
  /// **'Ver detalhes da nota fiscal'**
  String get salesViewDetailsHint;

  /// Rótulo do cliente da nota.
  ///
  /// In pt, this message translates to:
  /// **'Cliente'**
  String get salesCustomer;

  /// Rótulo da empresa da nota.
  ///
  /// In pt, this message translates to:
  /// **'Empresa'**
  String get salesCompany;

  /// Rótulo da data de emissão da nota.
  ///
  /// In pt, this message translates to:
  /// **'Data de Emissão'**
  String get salesIssueDate;

  /// Título da lista de itens com a contagem.
  ///
  /// In pt, this message translates to:
  /// **'Itens ({count})'**
  String salesItemsWithCount(int count);

  /// Descrição de acessibilidade de um item da nota.
  ///
  /// In pt, this message translates to:
  /// **'{quantity} vezes {product}, {total}'**
  String salesItemSemantic(int quantity, String product, String total);

  /// Rótulo de campo/cartão: total.
  ///
  /// In pt, this message translates to:
  /// **'Total'**
  String get fieldTotal;

  /// Mensagem de lista vazia genérica.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum registro encontrado.'**
  String get noRecordsFound;

  /// Valor exibido quando o dado não foi informado.
  ///
  /// In pt, this message translates to:
  /// **'Não informado'**
  String get notInformed;

  /// Rótulo seguido do valor, usado em leitores de tela.
  ///
  /// In pt, this message translates to:
  /// **'{label}: {value}'**
  String labelWithValue(String label, String value);

  /// Item de navegação e título de rota: início.
  ///
  /// In pt, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Item de navegação e título de rota: cadastros.
  ///
  /// In pt, this message translates to:
  /// **'Cadastro'**
  String get navRegister;

  /// Item de navegação e título de rota: vendas.
  ///
  /// In pt, this message translates to:
  /// **'Vendas'**
  String get navSales;

  /// Item de navegação e título de rota: relatórios.
  ///
  /// In pt, this message translates to:
  /// **'Relatórios'**
  String get navReports;

  /// Item de navegação e título de rota: configurações.
  ///
  /// In pt, this message translates to:
  /// **'Configurações'**
  String get navSettings;

  /// Título da rota dos gráficos de vendas e compras.
  ///
  /// In pt, this message translates to:
  /// **'Gráficos de Vendas e Compras'**
  String get routeSalesPurchaseCharts;

  /// Título da rota da lista de pessoas.
  ///
  /// In pt, this message translates to:
  /// **'Lista de Pessoas'**
  String get routePersonList;

  /// Título da rota da lista de produtos.
  ///
  /// In pt, this message translates to:
  /// **'Lista de Produtos'**
  String get routeProductList;

  /// Título da rota da nota fiscal de venda.
  ///
  /// In pt, this message translates to:
  /// **'Nota de Venda'**
  String get routeSalesInvoice;

  /// Título da rota de cadastro de pessoa.
  ///
  /// In pt, this message translates to:
  /// **'Cadastro de Pessoa'**
  String get routePersonRegistration;

  /// Título da rota de edição de pessoa física.
  ///
  /// In pt, this message translates to:
  /// **'Editar Pessoa Física'**
  String get routeCustomerEdit;

  /// Título da rota de edição de pessoa jurídica.
  ///
  /// In pt, this message translates to:
  /// **'Editar Pessoa Jurídica'**
  String get routeCompanyEdit;

  /// Título da rota de cadastro de produto.
  ///
  /// In pt, this message translates to:
  /// **'Cadastro de Produto'**
  String get routeProductRegistration;

  /// Título da rota de detalhes do produto.
  ///
  /// In pt, this message translates to:
  /// **'Detalhes do Produto'**
  String get routeProductDetail;

  /// Título da rota de gerenciamento de categorias.
  ///
  /// In pt, this message translates to:
  /// **'Gerenciar Categorias'**
  String get routeCategoryManagement;

  /// Título da rota de logs do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Logs do Sistema'**
  String get routeSystemLogs;

  /// Título da rota de análise de logs.
  ///
  /// In pt, this message translates to:
  /// **'Análise de Logs'**
  String get routeLogsAnalytics;

  /// Título da rota de configurações do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Configurações do Sistema'**
  String get routeSystemConfig;

  /// Título da rota de usuários.
  ///
  /// In pt, this message translates to:
  /// **'Usuários'**
  String get routeUsers;

  /// Título da rota de configuração da empresa emitente.
  ///
  /// In pt, this message translates to:
  /// **'Empresa Emitente'**
  String get routeIssuerConfig;

  /// Aba do grupo Cadastro: pessoas.
  ///
  /// In pt, this message translates to:
  /// **'Pessoas'**
  String get hostTabPeople;

  /// Aba do grupo Cadastro: produtos.
  ///
  /// In pt, this message translates to:
  /// **'Produtos'**
  String get hostTabProducts;

  /// Botão flutuante para cadastrar pessoa.
  ///
  /// In pt, this message translates to:
  /// **'Cadastrar Pessoa'**
  String get hostRegisterPerson;

  /// Botão flutuante para cadastrar produto.
  ///
  /// In pt, this message translates to:
  /// **'Cadastrar Produto'**
  String get hostRegisterProduct;

  /// Saudação na tela inicial.
  ///
  /// In pt, this message translates to:
  /// **'Bem-vindo!'**
  String get homeWelcome;

  /// Título do cartão de licença na tela inicial.
  ///
  /// In pt, this message translates to:
  /// **'Licença do Sistema'**
  String get homeLicenseTitle;

  /// Rótulo do campo da chave de ativação.
  ///
  /// In pt, this message translates to:
  /// **'Chave de Ativação'**
  String get homeActivationKey;

  /// Exemplo dentro do campo da chave de ativação.
  ///
  /// In pt, this message translates to:
  /// **'Ex: ABCD-1234-WXYZ-5678'**
  String get homeActivationKeyHint;

  /// Botão que ativa a chave de licença.
  ///
  /// In pt, this message translates to:
  /// **'Ativar'**
  String get homeActivate;

  /// Validade da licença.
  ///
  /// In pt, this message translates to:
  /// **'Válido até: {date}'**
  String homeValidUntil(String date);

  /// Aviso quando a chave de ativação está vazia.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, insira uma chave válida.'**
  String get homeKeyRequired;

  /// Confirmação de ativação da chave.
  ///
  /// In pt, this message translates to:
  /// **'Chave ativada com sucesso!'**
  String get homeKeyActivated;

  /// Título da tela de exportação de relatório.
  ///
  /// In pt, this message translates to:
  /// **'Exportar Relatório'**
  String get reportsExportTitle;

  /// Aba de notas fiscais na tela de relatórios.
  ///
  /// In pt, this message translates to:
  /// **'Notas Fiscais'**
  String get reportsTabInvoices;

  /// Cabeçalho da lista de produtos com a quantidade.
  ///
  /// In pt, this message translates to:
  /// **'Produtos ({count})'**
  String reportsProductsCount(int count);

  /// Mensagem da lista de produtos vazia no relatório.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum produto cadastrado'**
  String get reportsNoProducts;

  /// Submensagem da lista de produtos vazia.
  ///
  /// In pt, this message translates to:
  /// **'Lista de produtos vazia.'**
  String get reportsProductListEmpty;

  /// Descrição para leitor de tela da lista de produtos vazia.
  ///
  /// In pt, this message translates to:
  /// **'Lista de produtos vazia. Nenhum produto cadastrado.'**
  String get reportsProductListEmptySemantic;

  /// Texto quando o produto não tem categoria.
  ///
  /// In pt, this message translates to:
  /// **'Sem categoria'**
  String get reportsNoCategory;

  /// Categoria sem nome conhecido, identificada pelo número.
  ///
  /// In pt, this message translates to:
  /// **'Categoria #{id}'**
  String reportsCategoryNumber(int id);

  /// Descrição para leitor de tela de uma nota fiscal na lista.
  ///
  /// In pt, this message translates to:
  /// **'Nota Fiscal {number}, Destino: {destination}, Data: {date}, Valor total: {total}'**
  String reportsInvoiceSemantic(String number, String destination, String date, String total);

  /// Dica de acessibilidade do toque em uma nota fiscal.
  ///
  /// In pt, this message translates to:
  /// **'Ver detalhes da nota fiscal'**
  String get reportsViewInvoiceDetails;

  /// Número da nota fiscal abreviado.
  ///
  /// In pt, this message translates to:
  /// **'NF {number}'**
  String reportsInvoiceShort(String number);

  /// Título de seção seguido da quantidade de itens.
  ///
  /// In pt, this message translates to:
  /// **'{title} ({count})'**
  String reportsSectionCount(String title, int count);

  /// Submensagem quando o produto não tem movimentação.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma movimentação registrada.'**
  String get reportsNoMovements;

  /// Descrição para leitor de tela quando não há movimentação.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma movimentação registrada. Nenhum registro encontrado.'**
  String get reportsNoMovementsSemantic;

  /// Descrição para leitor de tela de uma movimentação de produto.
  ///
  /// In pt, this message translates to:
  /// **'Nota Fiscal {number}, Cliente {customer}, Data {date}, Quantidade {quantity}, Preço unitário {unitPrice}, Valor total {total}'**
  String reportsMovementSemantic(
    String number,
    String customer,
    String date,
    int quantity,
    String unitPrice,
    String total,
  );

  /// Título de uma movimentação: nota e pessoa.
  ///
  /// In pt, this message translates to:
  /// **'NF {number} • {person}'**
  String reportsMovementTitle(String number, String person);

  /// Subtítulo de uma movimentação: data, quantidade e preço unitário.
  ///
  /// In pt, this message translates to:
  /// **'{date} • Qtd: {quantity} • Unit: {unitPrice}'**
  String reportsMovementSubtitle(String date, int quantity, String unitPrice);

  /// Cabeçalho/filtro das notas de entrada com a quantidade.
  ///
  /// In pt, this message translates to:
  /// **'Notas de Entrada ({count})'**
  String reportsEntryInvoices(int count);

  /// Cabeçalho/filtro das notas de saída com a quantidade.
  ///
  /// In pt, this message translates to:
  /// **'Notas de Saída ({count})'**
  String reportsExitInvoices(int count);

  /// Mensagem da lista de notas de entrada vazia.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma nota de entrada cadastrada'**
  String get reportsNoEntryInvoices;

  /// Mensagem da lista de notas de saída vazia.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma nota de saída cadastrada'**
  String get reportsNoExitInvoices;

  /// Submensagem de lista vazia.
  ///
  /// In pt, this message translates to:
  /// **'Lista vazia.'**
  String get reportsListEmpty;

  /// Descrição para leitor de tela de lista vazia.
  ///
  /// In pt, this message translates to:
  /// **'Lista vazia. {message}'**
  String reportsListEmptySemantic(String message);

  /// Código do produto nos detalhes.
  ///
  /// In pt, this message translates to:
  /// **'Código: {code}'**
  String reportsProductCode(String code);

  /// Categoria do produto nos detalhes.
  ///
  /// In pt, this message translates to:
  /// **'Categoria: {category}'**
  String reportsProductCategory(String category);

  /// Preço do produto nos detalhes.
  ///
  /// In pt, this message translates to:
  /// **'Preço: {price}'**
  String reportsProductPrice(String price);

  /// Estoque atual do produto nos detalhes.
  ///
  /// In pt, this message translates to:
  /// **'Estoque atual: {count, plural, =1{1 unidade} other{{count} unidades}}'**
  String reportsCurrentStock(int count);

  /// Título da seção de entradas do produto.
  ///
  /// In pt, this message translates to:
  /// **'Entradas do produto'**
  String get reportsProductEntries;

  /// Título da seção de saídas do produto.
  ///
  /// In pt, this message translates to:
  /// **'Saídas do produto'**
  String get reportsProductExits;

  /// Título do cartão de resumo de movimentação.
  ///
  /// In pt, this message translates to:
  /// **'Resumo de Movimentação'**
  String get reportsMovementSummary;

  /// Rótulo de entradas.
  ///
  /// In pt, this message translates to:
  /// **'Entradas'**
  String get reportsEntries;

  /// Rótulo de saídas.
  ///
  /// In pt, this message translates to:
  /// **'Saídas'**
  String get reportsExits;

  /// Rótulo do saldo (entradas menos saídas).
  ///
  /// In pt, this message translates to:
  /// **'Saldo'**
  String get reportsBalance;

  /// Quantidade abreviada em unidades.
  ///
  /// In pt, this message translates to:
  /// **'{count} un.'**
  String reportsUnitsShort(int count);

  /// Descrição para leitor de tela de um produto na lista de estoque.
  ///
  /// In pt, this message translates to:
  /// **'Produto: {name}, Código: {code}, Categoria: {category}, Estoque: {stock, plural, =1{1 unidade} other{{stock} unidades}}, Preço: {price}'**
  String reportsProductSemantic(String name, String code, String category, int stock, String price);

  /// Dica de acessibilidade do toque em um produto.
  ///
  /// In pt, this message translates to:
  /// **'Ver detalhes do produto'**
  String get reportsViewProductDetails;

  /// Subtítulo do produto na lista de estoque (duas linhas).
  ///
  /// In pt, this message translates to:
  /// **'Código: {code}\nCategoria: {category}'**
  String reportsProductSubtitle(String code, String category);

  /// Descrição para leitor de tela do cartão de resumo de notas.
  ///
  /// In pt, this message translates to:
  /// **'{title}: {value}. {count, plural, =1{1 nota} other{{count} notas}}'**
  String reportsSummaryCardSemantic(String title, String value, int count);

  /// Quantidade de notas fiscais.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 nota} other{{count} notas}}'**
  String reportsInvoiceCount(int count);

  /// Rótulo do cartão de produtos com estoque baixo.
  ///
  /// In pt, this message translates to:
  /// **'Estoque baixo'**
  String get reportsLowStock;

  /// Rótulo do cartão de produtos sem estoque.
  ///
  /// In pt, this message translates to:
  /// **'Sem estoque'**
  String get reportsOutOfStock;

  /// Descrição para leitor de tela de um filtro de notas.
  ///
  /// In pt, this message translates to:
  /// **'Filtro: {title}'**
  String reportsFilterSemantic(String title);

  /// Dica de acessibilidade do toque em um filtro.
  ///
  /// In pt, this message translates to:
  /// **'Aplicar filtro'**
  String get reportsApplyFilter;

  /// Descrição para leitor de tela de uma linha do resumo de movimentação.
  ///
  /// In pt, this message translates to:
  /// **'{label}. {quantity}. {value}'**
  String reportsSummaryLineSemantic(String label, String quantity, String value);

  /// Legenda singular de venda nos gráficos.
  ///
  /// In pt, this message translates to:
  /// **'Venda'**
  String get analyticsSale;

  /// Legenda singular de compra nos gráficos.
  ///
  /// In pt, this message translates to:
  /// **'Compra'**
  String get analyticsPurchase;

  /// Rótulo plural de vendas nos gráficos.
  ///
  /// In pt, this message translates to:
  /// **'Vendas'**
  String get analyticsSales;

  /// Rótulo plural de compras nos gráficos.
  ///
  /// In pt, this message translates to:
  /// **'Compras'**
  String get analyticsPurchases;

  /// Rótulo do cartão de total de produtos.
  ///
  /// In pt, this message translates to:
  /// **'Produtos'**
  String get analyticsProducts;

  /// Descrição para leitor de tela de um par de barras de vendas e compras.
  ///
  /// In pt, this message translates to:
  /// **'Data: {date}. Vendas: {sales}. Compras: {purchases}. Produtos movimentados: {count}'**
  String analyticsPointSemantic(String date, String sales, String purchases, int count);

  /// Quantidade de produtos movimentados.
  ///
  /// In pt, this message translates to:
  /// **'Produtos movimentados: {count}'**
  String analyticsProductsMoved(int count);

  /// Mensagem do gráfico de distribuição sem valores.
  ///
  /// In pt, this message translates to:
  /// **'Sem valores para exibir no gráfico.'**
  String get analyticsChartNoValues;

  /// Título do gráfico de distribuição de vendas e compras.
  ///
  /// In pt, this message translates to:
  /// **'Distribuição: Vendas x Compras'**
  String get analyticsDonutTitle;

  /// Descrição para leitor de tela do gráfico de distribuição sem valores.
  ///
  /// In pt, this message translates to:
  /// **'Gráfico de distribuição: {message}'**
  String analyticsDonutSemanticEmpty(String message);

  /// Descrição para leitor de tela do gráfico de distribuição.
  ///
  /// In pt, this message translates to:
  /// **'Gráfico de distribuição de vendas e compras. Total: {total}. Vendas: {sales} ({salesPercent}%). Compras: {purchases} ({purchasesPercent}%).'**
  String analyticsDonutSemantic(
    String total,
    String sales,
    String salesPercent,
    String purchases,
    String purchasesPercent,
  );

  /// Dica/tooltip para ampliar o gráfico de distribuição.
  ///
  /// In pt, this message translates to:
  /// **'Ampliar gráfico de distribuição'**
  String get analyticsDonutZoom;

  /// Valor monetário seguido do percentual.
  ///
  /// In pt, this message translates to:
  /// **'{value} • {percent}%'**
  String analyticsValueWithPercent(String value, String percent);

  /// Ordenação: mais recentes primeiro.
  ///
  /// In pt, this message translates to:
  /// **'Recentes'**
  String get analyticsSortRecent;

  /// Ordenação: mais antigos primeiro.
  ///
  /// In pt, this message translates to:
  /// **'Antigos'**
  String get analyticsSortOldest;

  /// Agrupamento por data.
  ///
  /// In pt, this message translates to:
  /// **'Por Data'**
  String get analyticsGroupByDate;

  /// Agrupamento por produto.
  ///
  /// In pt, this message translates to:
  /// **'Por Produto'**
  String get analyticsGroupByProduct;

  /// Título do gráfico de itens movimentados por data.
  ///
  /// In pt, this message translates to:
  /// **'Itens movimentados por data'**
  String get analyticsItemsByDate;

  /// Mensagem de gráfico sem dados.
  ///
  /// In pt, this message translates to:
  /// **'Sem dados para exibir.'**
  String get analyticsNoData;

  /// Descrição para leitor de tela de uma barra do gráfico de itens por data.
  ///
  /// In pt, this message translates to:
  /// **'Data: {date}. Produtos movimentados: {count}'**
  String analyticsBarSemantic(String date, int count);

  /// Mensagem sem dados no agrupamento por data.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum dado encontrado por data.'**
  String get analyticsEmptyByDate;

  /// Mensagem sem dados no agrupamento por produto.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum dado encontrado por produto.'**
  String get analyticsEmptyByProduct;

  /// Botão para recarregar os dados do gráfico.
  ///
  /// In pt, this message translates to:
  /// **'Recarregar'**
  String get analyticsReload;

  /// Erro quando o CPF do cadastro de pessoa não tem 11 dígitos.
  ///
  /// In pt, this message translates to:
  /// **'CPF deve conter 11 dígitos'**
  String get personCpfInvalidLength;

  /// Erro quando o CNPJ do cadastro de pessoa não tem 14 dígitos.
  ///
  /// In pt, this message translates to:
  /// **'CNPJ deve conter 14 dígitos'**
  String get personCnpjInvalidLength;

  /// Erro quando o cadastro de pessoa física não é salvo.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao salvar cliente.'**
  String get customerSaveError;

  /// Erro quando o cadastro de pessoa jurídica não é salvo.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao salvar empresa.'**
  String get companySaveError;

  /// Aviso de sucesso ao excluir uma pessoa física.
  ///
  /// In pt, this message translates to:
  /// **'Pessoa física excluída com sucesso.'**
  String get customerDeleteSuccess;

  /// Aviso de sucesso ao atualizar uma pessoa física.
  ///
  /// In pt, this message translates to:
  /// **'Pessoa física atualizada com sucesso.'**
  String get customerUpdateSuccess;

  /// Erro quando a exclusão da pessoa física não é concluída.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível excluir a pessoa física.'**
  String get customerDeleteFailed;

  /// Erro quando a atualização da pessoa física não é concluída.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível atualizar a pessoa física.'**
  String get customerUpdateFailed;

  /// Aviso de sucesso ao excluir uma pessoa jurídica.
  ///
  /// In pt, this message translates to:
  /// **'Pessoa jurídica excluída com sucesso.'**
  String get companyDeleteSuccess;

  /// Aviso de sucesso ao atualizar uma pessoa jurídica.
  ///
  /// In pt, this message translates to:
  /// **'Pessoa jurídica atualizada com sucesso.'**
  String get companyUpdateSuccess;

  /// Erro quando a exclusão da pessoa jurídica não é concluída.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível excluir a pessoa jurídica.'**
  String get companyDeleteFailed;

  /// Erro quando a atualização da pessoa jurídica não é concluída.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível atualizar a pessoa jurídica.'**
  String get companyUpdateFailed;

  /// Erro quando o usuário não escolhe um diretório para o backup.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum diretório selecionado para backup.'**
  String get settingsBackupNoDirectory;

  /// Erro quando o usuário não escolhe um diretório para restaurar o backup.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum diretório selecionado para restaurar o backup.'**
  String get settingsRestoreNoDirectory;

  /// Erro da plataforma ao abrir o seletor de diretório de backup.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao selecionar diretório de backup: {detail}'**
  String settingsDirectoryPickError(String detail);

  /// Aviso de configurações atualizadas.
  ///
  /// In pt, this message translates to:
  /// **'Configurações atualizadas com sucesso!'**
  String get settingsUpdatedSuccess;

  /// Aviso de backup concluído.
  ///
  /// In pt, this message translates to:
  /// **'Backup realizado com sucesso!'**
  String get settingsBackupSuccess;

  /// Aviso de configurações restauradas para o padrão.
  ///
  /// In pt, this message translates to:
  /// **'Configurações restauradas para o padrão com sucesso!'**
  String get settingsRestoredToDefaultSuccess;

  /// Aviso de backup restaurado.
  ///
  /// In pt, this message translates to:
  /// **'Backup restaurado com sucesso!'**
  String get settingsBackupRestoredSuccess;

  /// Falha ao adicionar usuário, sem detalhe do repositório.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível adicionar o usuário.'**
  String get usersAddFailed;

  /// Falha ao adicionar usuário, com o detalhe do repositório.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao adicionar usuário: {detail}'**
  String usersAddError(String detail);

  /// Falha ao remover usuário, sem detalhe do repositório.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao remover usuário.'**
  String get usersRemoveFailed;

  /// Falha ao remover usuário, com o detalhe do repositório.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao remover usuário: {detail}'**
  String usersRemoveError(String detail);

  /// Falha ao atualizar usuário, sem detalhe do repositório.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao atualizar usuário.'**
  String get usersUpdateFailed;

  /// Falha ao atualizar usuário, com o detalhe do repositório.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao atualizar usuário: {detail}'**
  String usersUpdateError(String detail);

  /// Falha ao limpar os logs do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao limpar logs do sistema.'**
  String get logsSystemClearFailed;

  /// Falha ao carregar os logs do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao carregar logs do sistema.'**
  String get logsSystemLoadFailed;

  /// Falha ao adicionar produto, com o detalhe vindo do repositório.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao adicionar produto: {detail}'**
  String productsAddError(String detail);

  /// Falha ao adicionar produto sem detalhe do repositório.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao adicionar produto: operação falhou'**
  String get productsAddFailed;

  /// Falha ao carregar a lista de produtos.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar produtos: {detail}'**
  String productsLoadError(String detail);

  /// Falha ao excluir um produto.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao deletar produto: {detail}'**
  String productsDeleteError(String detail);

  /// Falha ao recarregar a lista depois de excluir um produto.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar produtos após exclusão: {detail}'**
  String productsDeleteReloadError(String detail);

  /// Falha ao atualizar um produto.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao atualizar produto: {detail}'**
  String productsUpdateError(String detail);

  /// Falha ao recarregar a lista depois de atualizar um produto.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar produtos após atualização: {detail}'**
  String productsUpdateReloadError(String detail);

  /// Falha ao buscar um produto pelo código.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao buscar produto: {detail}'**
  String productsFindError(String detail);

  /// Busca por código ainda sem tela; {name} é o nome do produto achado.
  ///
  /// In pt, this message translates to:
  /// **'Funcionalidade não implementada: {name}'**
  String productsFindNotImplemented(String name);

  /// Falha ao carregar categorias na tela de relatórios.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar categorias: {detail}'**
  String reportsLoadCategoriesError(String detail);

  /// Falha ao carregar notas de entrada nos relatórios.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar notas de entrada: {detail}'**
  String reportsLoadEntryInvoicesError(String detail);

  /// Falha ao carregar notas de saída nos relatórios.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar notas de saída: {detail}'**
  String reportsLoadExitInvoicesError(String detail);

  /// Falha ao carregar produtos nos relatórios.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar produtos: {detail}'**
  String reportsLoadProductsError(String detail);

  /// Aviso ao adicionar item de saída acima do estoque.
  ///
  /// In pt, this message translates to:
  /// **'Estoque insuficiente! Disponível: {available}'**
  String salesInsufficientStock(int available);

  /// Erro ao registrar nota sem nenhum item.
  ///
  /// In pt, this message translates to:
  /// **'Erro: Adicione pelo menos um item!'**
  String get salesAddAtLeastOneItem;

  /// Erro ao carregar os clientes, seguido do detalhe do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar clientes: {detail}'**
  String salesLoadCustomersError(String detail);

  /// Erro ao carregar as vendas, seguido do detalhe do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar vendas: {detail}'**
  String salesLoadSalesError(String detail);

  /// Erro ao carregar as empresas, seguido do detalhe do sistema.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar empresas: {detail}'**
  String salesLoadCompaniesError(String detail);

  /// Erro ao salvar a configuração sem nenhum tipo de pagamento.
  ///
  /// In pt, this message translates to:
  /// **'Selecione pelo menos um tipo de pagamento.'**
  String get systemConfigSelectPaymentMethod;

  /// Erro ao salvar a configuração com tipos de pagamento repetidos.
  ///
  /// In pt, this message translates to:
  /// **'Existem tipos de pagamento duplicados na seleção.'**
  String get systemConfigDuplicatePaymentMethods;

  /// Erro ao salvar a configuração sem nenhuma unidade de medida.
  ///
  /// In pt, this message translates to:
  /// **'Adicione pelo menos uma unidade de medida.'**
  String get systemConfigAddAtLeastOneUnit;

  /// Erro de um repositório ao carregar uma lista (RepositoryOperation.load). entity é o nome de RepositoryEntity.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar {entity, select, analytics{análises} category{categorias} company{empresas} configuration{configurações} customer{clientes} entryInvoice{notas de entrada} exitInvoice{notas de saída} log{logs} product{produtos} sale{vendas} user{usuários} other{dados}}'**
  String repositoryLoadFailed(String entity);

  /// Erro de um repositório numa operação de cadastro (find, create, update, delete) sobre uma entidade.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao {operation, select, find{buscar} create{salvar} update{atualizar} delete{excluir} other{processar}} {entity, select, analytics{análise} category{categoria} company{empresa} configuration{configurações} customer{cliente} entryInvoice{nota de entrada} exitInvoice{nota de saída} log{log} product{produto} sale{venda} user{usuário} other{registro}}'**
  String repositoryRecordFailed(String operation, String entity);

  /// Erro de um repositório numa operação que não é de cadastro (RepositoryOperation).
  ///
  /// In pt, this message translates to:
  /// **'{operation, select, clearData{Erro ao limpar todos os dados do sistema} clearOldLogs{Erro ao limpar os logs antigos} backup{Erro ao realizar o backup} restoreBackup{Erro ao restaurar o backup} restoreDefaults{Erro ao restaurar as configurações padrão} exportConfiguration{Erro ao exportar a configuração} importConfiguration{Erro ao importar a configuração} generateInvoiceNumber{Erro ao gerar o número da nota fiscal} nextId{Erro ao obter o próximo ID} other{Erro ao concluir a operação}}'**
  String repositoryOperationFailed(String operation);

  /// Junta a frase do erro com o registro afetado ou com o texto técnico da exceção.
  ///
  /// In pt, this message translates to:
  /// **'{message}: {detail}'**
  String repositoryErrorDetail(String message, String detail);

  /// O registro procurado não existe. entity é o nome de RepositoryEntity.
  ///
  /// In pt, this message translates to:
  /// **'{entity, select, analytics{Análise não encontrada} category{Categoria não encontrada} company{Empresa não encontrada} configuration{Configuração não encontrada} customer{Cliente não encontrado} entryInvoice{Nota de entrada não encontrada} exitInvoice{Nota de saída não encontrada} log{Log não encontrado} product{Produto não encontrado} sale{Venda não encontrada} user{Usuário não encontrado} other{Registro não encontrado}}'**
  String repositoryNotFound(String entity);

  /// O registro procurado não existe; key é o id, código ou nome procurado.
  ///
  /// In pt, this message translates to:
  /// **'{entity, select, analytics{Análise {key} não encontrada} category{Categoria {key} não encontrada} company{Empresa {key} não encontrada} configuration{Configuração {key} não encontrada} customer{Cliente {key} não encontrado} entryInvoice{Nota de entrada {key} não encontrada} exitInvoice{Nota de saída {key} não encontrada} log{Log {key} não encontrado} product{Produto {key} não encontrado} sale{Venda {key} não encontrada} user{Usuário {key} não encontrado} other{Registro {key} não encontrado}}'**
  String repositoryNotFoundWithKey(String entity, String key);

  /// Já existe um registro com a mesma chave única; key é o valor repetido.
  ///
  /// In pt, this message translates to:
  /// **'{entity, select, category{Já existe uma categoria com o nome {key}} company{Já existe uma empresa com o CNPJ {key}} customer{Já existe um cliente com o CPF {key}} product{Já existe um produto com o código {key}} user{Já existe um usuário com {key}} other{Já existe um registro com {key}}}'**
  String repositoryAlreadyExists(String entity, String key);

  /// Tentativa de remover uma categoria que ainda tem produtos.
  ///
  /// In pt, this message translates to:
  /// **'Não é possível remover esta categoria porque há produtos associados a ela'**
  String get repositoryCategoryInUse;

  /// A venda pede mais do que há em estoque.
  ///
  /// In pt, this message translates to:
  /// **'Estoque insuficiente para o produto {product}'**
  String repositoryInsufficientStock(String product);

  /// O backup não foi gravado no diretório escolhido.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível concluir o backup no diretório selecionado'**
  String get repositoryBackupFailed;

  /// Dados (JSON, tipos) em formato inválido.
  ///
  /// In pt, this message translates to:
  /// **'Dados inválidos ou em formato não suportado'**
  String get repositoryInvalidData;

  /// O usuário cancelou a operação; em geral a tela não mostra nada.
  ///
  /// In pt, this message translates to:
  /// **'Operação cancelada'**
  String get repositoryCancelled;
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
