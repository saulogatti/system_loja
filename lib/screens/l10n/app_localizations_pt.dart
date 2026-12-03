// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Sistema de Gerenciamento de Loja';

  @override
  String get actionSave => 'Salvar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionDelete => 'Excluir';

  @override
  String actionDeleteItem(String item) {
    return 'Excluir $item';
  }

  @override
  String get actionConfirm => 'Confirmar';

  @override
  String get actionEdit => 'Editar';

  @override
  String get actionAdd => 'Adicionar';

  @override
  String get actionClose => 'Fechar';

  @override
  String get actionBack => 'Voltar';

  @override
  String get actionSearch => 'Buscar';

  @override
  String get actionRemove => 'Remover';

  @override
  String get actionRetry => 'Tentar novamente';

  @override
  String get actionYes => 'Sim';

  @override
  String get actionNo => 'Não';

  @override
  String get loading => 'Carregando...';

  @override
  String get fieldName => 'Nome';

  @override
  String get fieldEmail => 'Email';

  @override
  String get fieldPhone => 'Telefone';

  @override
  String get fieldCpf => 'CPF';

  @override
  String get fieldCnpj => 'CNPJ';

  @override
  String get fieldAddress => 'Endereço';

  @override
  String get fieldStreet => 'Rua';

  @override
  String get fieldZipCode => 'CEP';

  @override
  String get fieldNeighborhood => 'Bairro';

  @override
  String get fieldCity => 'Cidade';

  @override
  String get fieldState => 'Estado';

  @override
  String get fieldDescription => 'Descrição';

  @override
  String get fieldPrice => 'Preço';

  @override
  String get fieldStock => 'Estoque';

  @override
  String get fieldCode => 'Código';

  @override
  String get fieldCategory => 'Categoria';

  @override
  String get hintStreet => 'Ex: Rua das Flores, 123';

  @override
  String get hintNeighborhood => 'Ex: Centro';

  @override
  String get hintCity => 'Ex: São Paulo';

  @override
  String get hintState => 'Ex: SP';

  @override
  String get hintEmail => 'Ex: nome@exemplo.com';

  @override
  String get hintCpf => 'Ex: 000.000.000-00';

  @override
  String get hintPhone => 'Ex: (11) 99999-9999';

  @override
  String validationRequired(String field) {
    return '$field é obrigatório';
  }

  @override
  String validationMinLength(String field, int min) {
    return '$field deve ter no mínimo $min caracteres';
  }

  @override
  String validationMaxLength(String field, int max) {
    return '$field deve ter no máximo $max caracteres';
  }

  @override
  String get validationInvalidEmail => 'Email inválido';

  @override
  String get validationPriceInvalid => 'Preço inválido. Use apenas números (ex: 10.50)';

  @override
  String get validationPriceNegative => 'Preço não pode ser negativo';

  @override
  String get validationPriceDecimals => 'Preço deve ter no máximo 2 casas decimais';

  @override
  String get validationCodeChars => 'Código deve conter apenas letras, números e hífens';

  @override
  String get validationQuantityRequired => 'Quantidade é obrigatória';

  @override
  String get validationQuantityInvalid => 'Quantidade inválida. Use apenas números inteiros';

  @override
  String get validationQuantityNegative => 'Quantidade não pode ser negativa';

  @override
  String get validationStockInvalid => 'Estoque inválido. Use apenas números inteiros';

  @override
  String get validationStockNegative => 'Estoque não pode ser negativo';

  @override
  String get reportExportCsv => 'Exportar CSV';

  @override
  String get reportSharePdf => 'Compartilhar PDF';

  @override
  String get reportPrintPdf => 'Imprimir PDF';

  @override
  String get reportExportTooltip => 'Exportar relatório';

  @override
  String get reportNoDataTooltip => 'Cadastre itens para habilitar o relatório';

  @override
  String actionEditItem(String item) {
    return 'Editar $item';
  }

  @override
  String get issuerTitle => 'Empresa Emitente';

  @override
  String get issuerSavedSuccess => 'Dados da empresa emitente salvos com sucesso.';

  @override
  String issuerSaveError(String message) {
    return 'Erro ao salvar dados da empresa emitente: $message';
  }

  @override
  String get issuerAccessTitle => 'Acesso ao Sistema';

  @override
  String get issuerAccessReserved => 'Reservado para futura validação de chave de acesso';

  @override
  String get issuerAccessKeyLabel => 'Chave de Acesso';

  @override
  String get issuerAccessKeyHint => 'Disponível em breve';

  @override
  String get issuerAccessKeyVisibilityTooltip => 'Visibilidade da chave de acesso indisponível';

  @override
  String get issuerAccessKeyHelper => 'Este campo será habilitado em uma versão futura.';

  @override
  String get issuerCompanyData => 'Dados da Empresa';

  @override
  String get issuerFantasyNameLabel => 'Nome Fantasia *';

  @override
  String get issuerFantasyNameHint => 'Ex.: Minha Loja';

  @override
  String get issuerFantasyNameRequired => 'Informe o Nome Fantasia';

  @override
  String get issuerFantasyNameMinLength => 'Nome Fantasia deve ter ao menos 2 caracteres';

  @override
  String get issuerEmailHint => 'Ex.: contato@minhaloja.com';

  @override
  String get issuerEmailRequired => 'Informe o Email';

  @override
  String get issuerPhoneRequired => 'Informe o Telefone';

  @override
  String get issuerCnpjHint => 'Ex.: 12.345.678/0001-90';

  @override
  String get issuerCnpjRequired => 'Informe o CNPJ';

  @override
  String get issuerDescriptionHint =>
      'Descreva brevemente a empresa ou os produtos/serviços oferecidos';

  @override
  String get issuerLogoTitle => 'Logotipo';

  @override
  String get issuerLogoSelect => 'Selecionar Imagem';

  @override
  String get issuerLogoFormats => 'Formatos suportados: PNG, JPG. Tamanho máximo: 2 MB.';

  @override
  String get issuerLogoSoon => 'Seleção de logotipo disponível em breve.';

  @override
  String get issuerSaveSettings => 'Salvar Configurações';

  @override
  String get logsAnalyticsTitle => 'Análise de Logs';

  @override
  String logsEntryAction(String action) {
    return 'Ação: $action';
  }

  @override
  String logsEntrySubtitle(
    String user,
    String entity,
    String details,
    String timestamp,
    String createdAt,
  ) {
    return 'Usuário: $user - Entidade: $entity\nDetalhes: $details - Timestamp: $timestamp createdAt: $createdAt';
  }

  @override
  String logsEntrySemantics(
    String action,
    String user,
    String entity,
    String details,
    String timestamp,
    String createdAt,
  ) {
    return 'Ação: $action, Usuário: $user, Entidade: $entity, Detalhes: $details, Timestamp: $timestamp, Criado em: $createdAt';
  }

  @override
  String logsLoadError(String message) {
    return 'Erro ao carregar logs: $message\nToque para tentar novamente';
  }

  @override
  String get logsSystemTitle => 'Logs do Sistema';

  @override
  String get logsSystemClearAll => 'Limpar todos os logs';

  @override
  String get logsSystemClearTitle => 'Limpar Logs';

  @override
  String get logsSystemClearConfirm =>
      'Tem certeza que deseja limpar todos os logs do sistema? Esta ação não poderá ser desfeita.';

  @override
  String get logsSystemClearAction => 'Limpar';

  @override
  String get logsSystemClearedSuccess => 'Logs do sistema limpos com sucesso.';

  @override
  String get logsSystemClearedTitle => 'Logs limpos com sucesso';

  @override
  String get logsSystemClearedMessage => 'Todos os logs do sistema foram removidos.';

  @override
  String get logsSystemClearedSemantics => 'Logs limpos. Nenhum log registrado.';

  @override
  String get logsSystemLoadPrompt => 'Por favor, carregue os logs.';

  @override
  String get logsSystemEmptyTitle => 'Nenhum log registrado';

  @override
  String get logsSystemEmptyMessage => 'O sistema não possui erros registrados no momento.';

  @override
  String get logsSystemEmptySemantics => 'Lista de logs vazia. Nenhum log registrado.';

  @override
  String get logsSystemErrorDetailsTitle => 'Detalhes do Erro';

  @override
  String logsSystemErrorDetails(String code, String message, String details) {
    return 'Código: $code\nMensagem: $message\nDetalhes: $details';
  }

  @override
  String logsSystemErrorSemantics(String code, String message) {
    return 'Erro código $code. Mensagem: $message';
  }

  @override
  String get logsSystemViewDetailsHint => 'Ver detalhes do erro';

  @override
  String logsSystemErrorCode(String code) {
    return 'Código do Erro: $code';
  }

  @override
  String get settingsRestoreData => 'Restaurar Dados';

  @override
  String get settingsSystemSettings => 'Configurações do Sistema';

  @override
  String get settingsUsers => 'Usuários';

  @override
  String get settingsRestoreTitle => 'Restaurar Configurações';

  @override
  String get settingsRestoreConfirm =>
      'Deseja restaurar todas as configurações para os valores padrão?';

  @override
  String get settingsRestoreAction => 'Restaurar';

  @override
  String get settingsChooseColor => 'Escolher Cor';

  @override
  String get settingsRestoreDefaults => 'Restaurar Configurações Padrão';

  @override
  String get settingsRestoreFromBackup => 'Restaurar de Backup';

  @override
  String get settingsBackupFrequency => 'Frequência de Backup';

  @override
  String get settingsBackupFrequencyDaily => 'Diário';

  @override
  String get settingsBackupFrequencyWeekly => 'Semanal';

  @override
  String get settingsBackupFrequencyMonthly => 'Mensal';

  @override
  String get settingsBackupTitle => 'Backup de Dados';

  @override
  String get settingsAutoBackup => 'Backup automático';

  @override
  String get settingsAutoBackupHint => 'Realizar backups periodicamente';

  @override
  String get settingsBackupNow => 'Realizar backup agora';

  @override
  String get settingsBackupNowHint => 'Criar cópia dos dados manualmente';

  @override
  String get settingsNotificationsTitle => 'Notificações';

  @override
  String get settingsNotificationsEnable => 'Ativar notificações';

  @override
  String get settingsNotificationsEnableHint => 'Receber alertas do sistema';

  @override
  String get settingsNotifySales => 'Notificar vendas';

  @override
  String get settingsNotifySalesHint => 'Alertas sobre novas vendas';

  @override
  String get settingsNotifyLowStock => 'Notificar estoque baixo';

  @override
  String get settingsNotifyLowStockHint => 'Alertas quando estoque está baixo';

  @override
  String get settingsLowStockThreshold => 'Limite de estoque baixo';

  @override
  String settingsUnitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unidades',
      one: '1 unidade',
    );
    return '$_temp0';
  }

  @override
  String get settingsSecurityTitle => 'Segurança';

  @override
  String get settingsRequirePassword => 'Exigir senha';

  @override
  String get settingsRequirePasswordHint => 'Solicitar senha ao abrir o aplicativo';

  @override
  String get settingsLockTimeout => 'Tempo de bloqueio';

  @override
  String settingsMinutesShort(int count) {
    return '$count min';
  }

  @override
  String get settingsAllowMultiUser => 'Permitir múltiplos usuários';

  @override
  String get settingsAllowMultiUserHint => 'Habilitar gestão de usuários';

  @override
  String get settingsAppearanceTitle => 'Aparência';

  @override
  String get settingsDarkTheme => 'Tema escuro';

  @override
  String get settingsDarkThemeHint => 'Ativar modo escuro';

  @override
  String get settingsPrimaryColor => 'Cor primária';

  @override
  String get settingsPrimaryColorHint => 'Cor principal do aplicativo';

  @override
  String get settingsDataCleanupTitle => 'Limpeza de Dados';

  @override
  String get settingsAutoCleanLogs => 'Limpeza automática de logs';

  @override
  String get settingsAutoCleanLogsHint => 'Remover logs antigos automaticamente';

  @override
  String get settingsLogRetentionDays => 'Dias para manter logs';

  @override
  String settingsDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get settingsAnalyzeLogs => 'Analisar logs do sistema';

  @override
  String get settingsAnalyzeLogsHint => 'Abrir análise detalhada dos logs';

  @override
  String get settingsCleanOldLogsNow => 'Limpar logs antigos agora';

  @override
  String get settingsCleanOldLogsNowHint => 'Remover logs com base na configuração';

  @override
  String get settingsClearAllData => 'Limpar todos os dados';

  @override
  String get settingsClearAllDataHint => 'Remover TODOS os dados do sistema';

  @override
  String get usersTitle => 'Gestão de Usuários';

  @override
  String usersLoadError(String message) {
    return 'Erro ao carregar usuários: $message';
  }

  @override
  String usersDeleted(String name) {
    return 'Usuário \"$name\" excluído com sucesso!';
  }

  @override
  String usersAdded(String name) {
    return 'Usuário \"$name\" adicionado com sucesso!';
  }

  @override
  String usersUpdated(String name) {
    return 'Usuário \"$name\" atualizado com sucesso!';
  }

  @override
  String get usersDeleteConfirmTitle => 'Confirmar Exclusão';

  @override
  String usersDeleteConfirmMessage(String name) {
    return 'Deseja realmente excluir o usuário \"$name\"?';
  }

  @override
  String get usersNotAvailable => 'N/A';

  @override
  String get usersPermissionLevel => 'Nível de Permissão';

  @override
  String get usersRegistrationDate => 'Data de Cadastro';

  @override
  String get usersLastUpdate => 'Última Atualização';

  @override
  String get usersNewUser => 'Novo Usuário';

  @override
  String get usersEditUser => 'Editar Usuário';

  @override
  String get usersNameLabel => 'Nome *';

  @override
  String get usersNameHint => 'Ex: João da Silva';

  @override
  String get usersEmailLabel => 'Email *';

  @override
  String get usersPasswordLabel => 'Senha *';

  @override
  String get usersNewPasswordLabel => 'Nova Senha (deixe vazio para manter)';

  @override
  String get usersPasswordHint => 'Ex: S3nh@F0rt3';

  @override
  String get usersHidePassword => 'Ocultar senha';

  @override
  String get usersShowPassword => 'Mostrar senha';

  @override
  String get usersPasswordHelper => 'Mínimo 8 caracteres, com maiúscula, minúscula e número';

  @override
  String get usersPasswordRequired => 'Senha é obrigatória';

  @override
  String get usersPermissionLevelLabel => 'Nível de Permissão *';

  @override
  String get usersPermissionLevelHint => 'Ex: Usuário Comum';

  @override
  String get usersLevelCommon => 'Usuário Comum';

  @override
  String get usersLevelAdmin => 'Administrador';

  @override
  String get usersAddUser => 'Adicionar Usuário';

  @override
  String get usersSaveChanges => 'Salvar Alterações';

  @override
  String get usersRegisteredTitle => 'Usuários Cadastrados';

  @override
  String get usersEmptyTitle => 'Nenhum usuário cadastrado';

  @override
  String get usersEmptyMessage => 'Lista de usuários vazia.';

  @override
  String get usersEmptySemantics => 'Lista de usuários vazia. Nenhum usuário cadastrado.';

  @override
  String get systemConfigTitle => 'Configurações de Dados Padrão';

  @override
  String get systemConfigLoadingData => 'Carregando dados...';

  @override
  String get systemConfigUnitAlreadyAdded => 'Unidade de medida já adicionada.';

  @override
  String get systemConfigRestoreDefault => 'Restaurar padrão';

  @override
  String get systemConfigExport => 'Exportar';

  @override
  String get systemConfigImport => 'Importar';

  @override
  String get systemConfigProductCategories => 'Categorias de produtos';

  @override
  String get systemConfigProductCategoriesHint =>
      'O cadastro de categorias é centralizado e pode ser gerenciado em uma tela dedicada.';

  @override
  String get systemConfigMeasurementUnits => 'Unidades de medida padrão';

  @override
  String get systemConfigNewUnit => 'Nova unidade';

  @override
  String get systemConfigNewUnitHint => 'Ex.: UN, KG, CX';

  @override
  String get systemConfigAddUnit => 'Adicionar unidade';

  @override
  String get systemConfigNoUnits => 'Nenhuma unidade adicionada.';

  @override
  String get systemConfigNoUnitsMessage => 'Lista de unidades vazia.';

  @override
  String get systemConfigNoUnitsSemantics => 'Lista de unidades vazia. Nenhuma unidade adicionada.';

  @override
  String get systemConfigPaymentTypes => 'Tipos de pagamento padrão';

  @override
  String get systemConfigReportParams => 'Parâmetros técnicos de relatórios';

  @override
  String get systemConfigEnableSalesByPeriod => 'Habilitar vendas por período';

  @override
  String get systemConfigEnableTopProducts => 'Habilitar produtos mais vendidos';

  @override
  String get systemConfigDefaultPeriod => 'Período padrão (dias)';

  @override
  String get systemConfigDefaultPeriodHint => 'Ex: 30';

  @override
  String get systemConfigMaintenanceSecurity => 'Configurações de manutenção e segurança';

  @override
  String get systemConfigImportTitle => 'Importar configurações';

  @override
  String get systemConfigImportConfirm =>
      'Esta ação sobrescreve a configuração atual. Deseja continuar?';

  @override
  String get systemConfigCleanOldLogsTitle => 'Limpar Logs Antigos';

  @override
  String systemConfigCleanOldLogsConfirm(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Deseja remover logs com mais de $days dias?',
      one: 'Deseja remover logs com mais de 1 dia?',
    );
    return '$_temp0';
  }

  @override
  String get systemConfigWarningTitle => 'ATENÇÃO!';

  @override
  String get systemConfigClearAllConfirm =>
      'Esta ação irá REMOVER TODOS OS DADOS do sistema (clientes, produtos, notas fiscais, usuários e logs).\n\nEsta ação NÃO PODE ser desfeita!\n\nTem certeza que deseja continuar?';

  @override
  String get systemConfigClearAllAction => 'Sim, Limpar Tudo';

  @override
  String get systemConfigRestoreConfirm =>
      'Deseja restaurar as configurações para os valores padrão?';

  @override
  String get systemConfigInvalidPeriod => 'Informe um período padrão válido (maior que zero).';

  @override
  String get systemConfigLogAnalysisTitle => 'Análise de Logs do Sistema';

  @override
  String get systemConfigAnalyzeErrorLogs => 'Analisar logs de erro do sistema';

  @override
  String fieldRequiredMarker(String field) {
    return '$field *';
  }

  @override
  String semanticsLabelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get confirmDeleteTitle => 'Confirmar Exclusão';

  @override
  String get actionCreate => 'Criar';

  @override
  String get hintPrice => 'Ex: 10,50';

  @override
  String get hintStock => 'Ex: 10';

  @override
  String get hintProductCode => 'Ex: PROD-001';

  @override
  String get productsFieldProductName => 'Nome do Produto';

  @override
  String get productsFieldPriceBrl => 'Preço (R\$)';

  @override
  String get productsFieldId => 'ID';

  @override
  String get productsFieldRegistrationDate => 'Data de Cadastro';

  @override
  String get productsFieldUpdateDate => 'Data de Atualização';

  @override
  String get productsHintName => 'Ex: Smartphone';

  @override
  String get productsHintDescription => 'Ex: Smartphone com 128GB de armazenamento';

  @override
  String get productsPriceInvalid => 'Preço inválido';

  @override
  String get productsStockInvalid => 'Estoque inválido';

  @override
  String get productsSelectCategory => 'Selecione uma categoria';

  @override
  String get productsAddCategoryTooltip => 'Adicionar nova categoria';

  @override
  String get productsDetailsTitle => 'Detalhes do Produto';

  @override
  String get productsInfoTitle => 'Informações do Produto';

  @override
  String get productsSystemInfoTitle => 'Informações do Sistema';

  @override
  String get productsSaveChanges => 'Salvar Alterações';

  @override
  String get productsDeleteConfirm => 'Tem certeza que deseja excluir este produto?';

  @override
  String get productsUpdatedSuccess => 'Produto atualizado com sucesso!';

  @override
  String get productsDeletedSuccess => 'Produto deletado com sucesso!';

  @override
  String get productsRegisteredSuccess => 'Produto cadastrado com sucesso!';

  @override
  String get productsRegisterTitle => 'Cadastro de Produto';

  @override
  String get productsNew => 'Novo Produto';

  @override
  String get productsAddButton => 'Adicionar Produto';

  @override
  String get productsAdding => 'Adicionando...';

  @override
  String get productsCodeAutoOff => 'Desativar geração automática';

  @override
  String get productsCodeAutoOn => 'Gerar código automaticamente';

  @override
  String get productsListTitle => 'Produtos Cadastrados';

  @override
  String get productsEmptyTitle => 'Nenhum produto cadastrado';

  @override
  String get productsEmptyMessage => 'Lista de produtos vazia.';

  @override
  String get productsEmptySemantics => 'Lista de produtos vazia. Nenhum produto cadastrado.';

  @override
  String productsItemSubtitle(String code, String price, int stock) {
    return 'Código: $code\n$price - Estoque: $stock';
  }

  @override
  String get categoriesManageTitle => 'Gerenciar Categorias';

  @override
  String get categoriesNew => 'Nova Categoria';

  @override
  String get categoriesEdit => 'Editar Categoria';

  @override
  String get categoriesHintName => 'Ex: Eletrônicos';

  @override
  String get categoriesHintDescription => 'Ex: Produtos eletrônicos em geral';

  @override
  String get categoriesCreatedSuccess => 'Categoria criada com sucesso';

  @override
  String get categoriesUpdatedSuccess => 'Categoria atualizada com sucesso';

  @override
  String get categoriesDeletedSuccess => 'Categoria removida com sucesso';

  @override
  String get categoriesEmptyTitle => 'Nenhuma categoria cadastrada';

  @override
  String get categoriesEmptyMessage =>
      'Lista de categorias vazia. Nenhuma categoria cadastrada. Toque no botão + para adicionar.';

  @override
  String get categoriesLoadError => 'Erro ao carregar categorias';

  @override
  String categoriesLoadErrorWithMessage(String message) {
    return 'Erro ao carregar categorias: $message';
  }

  @override
  String categoriesDeleteConfirm(String name) {
    return 'Tem certeza que deseja excluir a categoria \"$name\"?\n\nEsta ação não poderá ser desfeita e falhará se houver produtos associados.';
  }

  @override
  String get actionSaveChanges => 'Salvar Alterações';

  @override
  String get actionOk => 'OK';

  @override
  String actionRemoveItem(String item) {
    return 'Remover $item';
  }

  @override
  String get fieldFullName => 'Nome Completo';

  @override
  String get fieldCompanyName => 'Razão Social';

  @override
  String get fieldRegistrationDate => 'Data de Cadastro';

  @override
  String get fieldLastUpdate => 'Última Atualização';

  @override
  String get hintFullName => 'Ex: João da Silva';

  @override
  String get hintCnpj => 'Ex: 00.000.000/0000-00';

  @override
  String get hintDate => 'Ex: 01/01/2023';

  @override
  String get hintCompanyName => 'Ex: Empresa Silva LTDA';

  @override
  String get listEmptySubMessage => 'Lista vazia.';

  @override
  String listEmptySemantic(String message) {
    return 'Lista vazia. $message';
  }

  @override
  String errorWithMessage(String error) {
    return 'Erro: $error';
  }

  @override
  String get personTypeIndividual => 'Pessoa Física';

  @override
  String get personTypeCompany => 'Pessoa Jurídica';

  @override
  String get personRegistrationTitle => 'Cadastro de Pessoa';

  @override
  String get personRegistrationSuccess => 'Cadastro realizado com sucesso!';

  @override
  String get personValidateData => 'Validar Dados';

  @override
  String personDeleteConfirm(String name) {
    return 'Deseja realmente excluir \"$name\"?';
  }

  @override
  String get customerEditTitle => 'Editar Pessoa Física';

  @override
  String get customerDeleteTitle => 'Excluir pessoa física';

  @override
  String get companyEditTitle => 'Editar Pessoa Jurídica';

  @override
  String get companyDeleteTitle => 'Excluir pessoa jurídica';

  @override
  String get companyEditNameHint => 'Ex: Loja de Departamentos S.A.';

  @override
  String get customerListEmpty => 'Nenhuma pessoa física cadastrada.';

  @override
  String get companyListEmpty => 'Nenhuma pessoa jurídica cadastrada.';

  @override
  String customerListSubtitle(String cpf, String email, String phone) {
    return 'CPF: $cpf • E-mail: $email • Telefone: $phone';
  }

  @override
  String companyListSubtitle(String cnpj, String email, String phone) {
    return 'CNPJ: $cnpj • E-mail: $email • Telefone: $phone';
  }

  @override
  String get salesInvoiceTitle => 'Cadastro de Nota Fiscal';

  @override
  String get salesInvoiceNumberLabel => 'Número da Nota';

  @override
  String get salesInvoiceNumberFieldName => 'Número da nota';

  @override
  String get salesInvoiceNumberHint => 'Ex: 123456';

  @override
  String get salesAutoNumberDisable => 'Desativar geração automática';

  @override
  String get salesAutoNumberEnable => 'Gerar número automaticamente';

  @override
  String get salesTypeExit => 'Saída (Venda)';

  @override
  String get salesTypeEntry => 'Entrada (Compra)';

  @override
  String get salesPersonLabel => 'Cliente ou Empresa';

  @override
  String get salesPersonRequired => 'Selecione um cliente ou empresa';

  @override
  String get salesPaymentMethodLabel => 'Forma de Pagamento';

  @override
  String get salesPaymentMethodHint => 'Ex: Dinheiro, Cartão, Pix';

  @override
  String get salesPaymentMethodRequired => 'Selecione uma forma de pagamento';

  @override
  String get salesItemsTitle => 'Itens';

  @override
  String get salesAddItem => 'Adicionar Item';

  @override
  String get salesNoItems => 'Nenhum item adicionado';

  @override
  String get salesNoItemsSub => 'Lista de itens vazia.';

  @override
  String get salesNoItemsSemantic => 'Lista de itens vazia. Nenhum item adicionado.';

  @override
  String get salesSaveInvoice => 'Salvar Nota Fiscal';

  @override
  String get salesRemoveItemTitle => 'Remover Item';

  @override
  String salesRemoveItemConfirm(String product) {
    return 'Tem certeza que deseja remover o item \"$product\" da nota?';
  }

  @override
  String get salesConfirmRemovalTitle => 'Confirmar Remoção';

  @override
  String salesConfirmRemovalMessage(String product) {
    return 'Tem certeza que deseja remover $product da nota?';
  }

  @override
  String salesLineSemantic(String product, int quantity, String price) {
    return '$product, $quantity vezes $price';
  }

  @override
  String salesLineSubtitle(int quantity, String price) {
    return '${quantity}x $price';
  }

  @override
  String salesQuantityTitle(String product) {
    return 'Quantidade de $product';
  }

  @override
  String get salesQuantityLabel => 'Quantidade';

  @override
  String salesStockAvailable(int count) {
    return 'Estoque disponível: $count';
  }

  @override
  String salesStockCurrent(int count) {
    return 'Estoque atual: $count';
  }

  @override
  String get salesNoStockAvailable => 'Sem estoque disponível';

  @override
  String get salesTotalValue => 'Valor Total';

  @override
  String get salesTotalValueColon => 'Valor Total:';

  @override
  String salesTotalSemantic(String total) {
    return 'Valor Total: $total';
  }

  @override
  String get salesSelectProductTitle => 'Selecionar Produto';

  @override
  String get salesNoProductsAvailable => 'Nenhum produto disponível';

  @override
  String get salesNoProductsToAdd => 'Não há produtos para adicionar.';

  @override
  String get salesNoProductsSemantic =>
      'Não há produtos para adicionar. Nenhum produto disponível.';

  @override
  String salesAddProductSemantic(String product, String price, int stock) {
    return 'Adicionar produto: $product, preço: $price, estoque: $stock';
  }

  @override
  String get salesAddProductHint => 'Adicionar produto à nota';

  @override
  String salesProductSubtitle(String price, int stock) {
    return '$price - Estoque: $stock';
  }

  @override
  String salesLoadInvoicesError(String message) {
    return 'Erro ao carregar notas fiscais! $message';
  }

  @override
  String salesLoadProductsError(String message) {
    return 'Erro ao carregar produtos! $message';
  }

  @override
  String salesSavedSuccess(String number) {
    return 'Nota Fiscal \"$number\" cadastrada com sucesso!';
  }

  @override
  String get salesTotalSalesValue => 'Valor Total das Vendas';

  @override
  String salesInvoiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notas fiscais',
      one: '1 nota fiscal',
    );
    return '$_temp0';
  }

  @override
  String get salesEmptyInvoices => 'Nenhuma nota fiscal cadastrada';

  @override
  String get salesEmptyInvoicesSub => 'Lista de notas fiscais vazia.';

  @override
  String get salesEmptyInvoicesSemantic =>
      'Lista de notas fiscais vazia. Nenhuma nota fiscal cadastrada.';

  @override
  String get salesLoadingSales => 'Carregando vendas...';

  @override
  String get salesLoadingProducts => 'Carregando produtos...';

  @override
  String get salesNewInvoice => 'Nova Nota Fiscal';

  @override
  String get salesWaitForData => 'Aguarde o carregamento completo dos dados para continuar.';

  @override
  String get salesNoPeopleRegistered => 'Erro: Nenhum cliente ou empresa cadastrada!';

  @override
  String get salesNoProductsRegistered => 'Erro: Nenhum produto cadastrado!';

  @override
  String salesInvoiceShort(String number) {
    return 'NF $number';
  }

  @override
  String salesInvoiceId(String id) {
    return 'ID: $id';
  }

  @override
  String salesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String salesCardSemantic(
    String number,
    String customer,
    String date,
    String items,
    String total,
  ) {
    return 'Nota Fiscal $number, Cliente: $customer, Data: $date, $items, Valor total: $total';
  }

  @override
  String get salesViewDetailsHint => 'Ver detalhes da nota fiscal';

  @override
  String get salesCustomer => 'Cliente';

  @override
  String get salesCompany => 'Empresa';

  @override
  String get salesIssueDate => 'Data de Emissão';

  @override
  String salesItemsWithCount(int count) {
    return 'Itens ($count)';
  }

  @override
  String salesItemSemantic(int quantity, String product, String total) {
    return '$quantity vezes $product, $total';
  }

  @override
  String get fieldTotal => 'Total';

  @override
  String get noRecordsFound => 'Nenhum registro encontrado.';

  @override
  String get notInformed => 'Não informado';

  @override
  String labelWithValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navRegister => 'Cadastro';

  @override
  String get navSales => 'Vendas';

  @override
  String get navReports => 'Relatórios';

  @override
  String get navSettings => 'Configurações';

  @override
  String get routeSalesPurchaseCharts => 'Gráficos de Vendas e Compras';

  @override
  String get routePersonList => 'Lista de Pessoas';

  @override
  String get routeProductList => 'Lista de Produtos';

  @override
  String get routeSalesInvoice => 'Nota de Venda';

  @override
  String get routePersonRegistration => 'Cadastro de Pessoa';

  @override
  String get routeCustomerEdit => 'Editar Pessoa Física';

  @override
  String get routeCompanyEdit => 'Editar Pessoa Jurídica';

  @override
  String get routeProductRegistration => 'Cadastro de Produto';

  @override
  String get routeProductDetail => 'Detalhes do Produto';

  @override
  String get routeCategoryManagement => 'Gerenciar Categorias';

  @override
  String get routeSystemLogs => 'Logs do Sistema';

  @override
  String get routeLogsAnalytics => 'Análise de Logs';

  @override
  String get routeSystemConfig => 'Configurações do Sistema';

  @override
  String get routeUsers => 'Usuários';

  @override
  String get routeIssuerConfig => 'Empresa Emitente';

  @override
  String get hostTabPeople => 'Pessoas';

  @override
  String get hostTabProducts => 'Produtos';

  @override
  String get hostRegisterPerson => 'Cadastrar Pessoa';

  @override
  String get hostRegisterProduct => 'Cadastrar Produto';

  @override
  String get homeWelcome => 'Bem-vindo!';

  @override
  String get homeLicenseTitle => 'Licença do Sistema';

  @override
  String get homeActivationKey => 'Chave de Ativação';

  @override
  String get homeActivationKeyHint => 'Ex: ABCD-1234-WXYZ-5678';

  @override
  String get homeActivate => 'Ativar';

  @override
  String homeValidUntil(String date) {
    return 'Válido até: $date';
  }

  @override
  String get homeKeyRequired => 'Por favor, insira uma chave válida.';

  @override
  String get homeKeyActivated => 'Chave ativada com sucesso!';

  @override
  String get reportsExportTitle => 'Exportar Relatório';

  @override
  String get reportsTabInvoices => 'Notas Fiscais';

  @override
  String reportsProductsCount(int count) {
    return 'Produtos ($count)';
  }

  @override
  String get reportsNoProducts => 'Nenhum produto cadastrado';

  @override
  String get reportsProductListEmpty => 'Lista de produtos vazia.';

  @override
  String get reportsProductListEmptySemantic =>
      'Lista de produtos vazia. Nenhum produto cadastrado.';

  @override
  String get reportsNoCategory => 'Sem categoria';

  @override
  String reportsCategoryNumber(int id) {
    return 'Categoria #$id';
  }

  @override
  String reportsInvoiceSemantic(String number, String destination, String date, String total) {
    return 'Nota Fiscal $number, Destino: $destination, Data: $date, Valor total: $total';
  }

  @override
  String get reportsViewInvoiceDetails => 'Ver detalhes da nota fiscal';

  @override
  String reportsInvoiceShort(String number) {
    return 'NF $number';
  }

  @override
  String reportsSectionCount(String title, int count) {
    return '$title ($count)';
  }

  @override
  String get reportsNoMovements => 'Nenhuma movimentação registrada.';

  @override
  String get reportsNoMovementsSemantic =>
      'Nenhuma movimentação registrada. Nenhum registro encontrado.';

  @override
  String reportsMovementSemantic(
    String number,
    String customer,
    String date,
    int quantity,
    String unitPrice,
    String total,
  ) {
    return 'Nota Fiscal $number, Cliente $customer, Data $date, Quantidade $quantity, Preço unitário $unitPrice, Valor total $total';
  }

  @override
  String reportsMovementTitle(String number, String person) {
    return 'NF $number • $person';
  }

  @override
  String reportsMovementSubtitle(String date, int quantity, String unitPrice) {
    return '$date • Qtd: $quantity • Unit: $unitPrice';
  }

  @override
  String reportsEntryInvoices(int count) {
    return 'Notas de Entrada ($count)';
  }

  @override
  String reportsExitInvoices(int count) {
    return 'Notas de Saída ($count)';
  }

  @override
  String get reportsNoEntryInvoices => 'Nenhuma nota de entrada cadastrada';

  @override
  String get reportsNoExitInvoices => 'Nenhuma nota de saída cadastrada';

  @override
  String get reportsListEmpty => 'Lista vazia.';

  @override
  String reportsListEmptySemantic(String message) {
    return 'Lista vazia. $message';
  }

  @override
  String reportsProductCode(String code) {
    return 'Código: $code';
  }

  @override
  String reportsProductCategory(String category) {
    return 'Categoria: $category';
  }

  @override
  String reportsProductPrice(String price) {
    return 'Preço: $price';
  }

  @override
  String reportsCurrentStock(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unidades',
      one: '1 unidade',
    );
    return 'Estoque atual: $_temp0';
  }

  @override
  String get reportsProductEntries => 'Entradas do produto';

  @override
  String get reportsProductExits => 'Saídas do produto';

  @override
  String get reportsMovementSummary => 'Resumo de Movimentação';

  @override
  String get reportsEntries => 'Entradas';

  @override
  String get reportsExits => 'Saídas';

  @override
  String get reportsBalance => 'Saldo';

  @override
  String reportsUnitsShort(int count) {
    return '$count un.';
  }

  @override
  String reportsProductSemantic(
    String name,
    String code,
    String category,
    int stock,
    String price,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      stock,
      locale: localeName,
      other: '$stock unidades',
      one: '1 unidade',
    );
    return 'Produto: $name, Código: $code, Categoria: $category, Estoque: $_temp0, Preço: $price';
  }

  @override
  String get reportsViewProductDetails => 'Ver detalhes do produto';

  @override
  String reportsProductSubtitle(String code, String category) {
    return 'Código: $code\nCategoria: $category';
  }

  @override
  String reportsSummaryCardSemantic(String title, String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notas',
      one: '1 nota',
    );
    return '$title: $value. $_temp0';
  }

  @override
  String reportsInvoiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notas',
      one: '1 nota',
    );
    return '$_temp0';
  }

  @override
  String get reportsLowStock => 'Estoque baixo';

  @override
  String get reportsOutOfStock => 'Sem estoque';

  @override
  String reportsFilterSemantic(String title) {
    return 'Filtro: $title';
  }

  @override
  String get reportsApplyFilter => 'Aplicar filtro';

  @override
  String reportsSummaryLineSemantic(String label, String quantity, String value) {
    return '$label. $quantity. $value';
  }

  @override
  String get analyticsSale => 'Venda';

  @override
  String get analyticsPurchase => 'Compra';

  @override
  String get analyticsSales => 'Vendas';

  @override
  String get analyticsPurchases => 'Compras';

  @override
  String get analyticsProducts => 'Produtos';

  @override
  String analyticsPointSemantic(String date, String sales, String purchases, int count) {
    return 'Data: $date. Vendas: $sales. Compras: $purchases. Produtos movimentados: $count';
  }

  @override
  String analyticsProductsMoved(int count) {
    return 'Produtos movimentados: $count';
  }

  @override
  String get analyticsChartNoValues => 'Sem valores para exibir no gráfico.';

  @override
  String get analyticsDonutTitle => 'Distribuição: Vendas x Compras';

  @override
  String analyticsDonutSemanticEmpty(String message) {
    return 'Gráfico de distribuição: $message';
  }

  @override
  String analyticsDonutSemantic(
    String total,
    String sales,
    String salesPercent,
    String purchases,
    String purchasesPercent,
  ) {
    return 'Gráfico de distribuição de vendas e compras. Total: $total. Vendas: $sales ($salesPercent%). Compras: $purchases ($purchasesPercent%).';
  }

  @override
  String get analyticsDonutZoom => 'Ampliar gráfico de distribuição';

  @override
  String analyticsValueWithPercent(String value, String percent) {
    return '$value • $percent%';
  }

  @override
  String get analyticsSortRecent => 'Recentes';

  @override
  String get analyticsSortOldest => 'Antigos';

  @override
  String get analyticsGroupByDate => 'Por Data';

  @override
  String get analyticsGroupByProduct => 'Por Produto';

  @override
  String get analyticsItemsByDate => 'Itens movimentados por data';

  @override
  String get analyticsNoData => 'Sem dados para exibir.';

  @override
  String analyticsBarSemantic(String date, int count) {
    return 'Data: $date. Produtos movimentados: $count';
  }

  @override
  String get analyticsEmptyByDate => 'Nenhum dado encontrado por data.';

  @override
  String get analyticsEmptyByProduct => 'Nenhum dado encontrado por produto.';

  @override
  String get analyticsReload => 'Recarregar';

  @override
  String get personCpfInvalidLength => 'CPF deve conter 11 dígitos';

  @override
  String get personCnpjInvalidLength => 'CNPJ deve conter 14 dígitos';

  @override
  String get customerSaveError => 'Erro ao salvar cliente.';

  @override
  String get companySaveError => 'Erro ao salvar empresa.';

  @override
  String get customerDeleteSuccess => 'Pessoa física excluída com sucesso.';

  @override
  String get customerUpdateSuccess => 'Pessoa física atualizada com sucesso.';

  @override
  String get customerDeleteFailed => 'Não foi possível excluir a pessoa física.';

  @override
  String get customerUpdateFailed => 'Não foi possível atualizar a pessoa física.';

  @override
  String get companyDeleteSuccess => 'Pessoa jurídica excluída com sucesso.';

  @override
  String get companyUpdateSuccess => 'Pessoa jurídica atualizada com sucesso.';

  @override
  String get companyDeleteFailed => 'Não foi possível excluir a pessoa jurídica.';

  @override
  String get companyUpdateFailed => 'Não foi possível atualizar a pessoa jurídica.';

  @override
  String get settingsBackupNoDirectory => 'Nenhum diretório selecionado para backup.';

  @override
  String get settingsRestoreNoDirectory => 'Nenhum diretório selecionado para restaurar o backup.';

  @override
  String settingsDirectoryPickError(String detail) {
    return 'Erro ao selecionar diretório de backup: $detail';
  }

  @override
  String get settingsUpdatedSuccess => 'Configurações atualizadas com sucesso!';

  @override
  String get settingsBackupSuccess => 'Backup realizado com sucesso!';

  @override
  String get settingsRestoredToDefaultSuccess =>
      'Configurações restauradas para o padrão com sucesso!';

  @override
  String get settingsBackupRestoredSuccess => 'Backup restaurado com sucesso!';

  @override
  String get usersAddFailed => 'Não foi possível adicionar o usuário.';

  @override
  String usersAddError(String detail) {
    return 'Falha ao adicionar usuário: $detail';
  }

  @override
  String get usersRemoveFailed => 'Falha ao remover usuário.';

  @override
  String usersRemoveError(String detail) {
    return 'Falha ao remover usuário: $detail';
  }

  @override
  String get usersUpdateFailed => 'Falha ao atualizar usuário.';

  @override
  String usersUpdateError(String detail) {
    return 'Falha ao atualizar usuário: $detail';
  }

  @override
  String get logsSystemClearFailed => 'Falha ao limpar logs do sistema.';

  @override
  String get logsSystemLoadFailed => 'Falha ao carregar logs do sistema.';

  @override
  String productsAddError(String detail) {
    return 'Erro ao adicionar produto: $detail';
  }

  @override
  String get productsAddFailed => 'Erro ao adicionar produto: operação falhou';

  @override
  String productsLoadError(String detail) {
    return 'Erro ao carregar produtos: $detail';
  }

  @override
  String productsDeleteError(String detail) {
    return 'Erro ao deletar produto: $detail';
  }

  @override
  String productsDeleteReloadError(String detail) {
    return 'Erro ao carregar produtos após exclusão: $detail';
  }

  @override
  String productsUpdateError(String detail) {
    return 'Erro ao atualizar produto: $detail';
  }

  @override
  String productsUpdateReloadError(String detail) {
    return 'Erro ao carregar produtos após atualização: $detail';
  }

  @override
  String productsFindError(String detail) {
    return 'Erro ao buscar produto: $detail';
  }

  @override
  String productsFindNotImplemented(String name) {
    return 'Funcionalidade não implementada: $name';
  }

  @override
  String reportsLoadCategoriesError(String detail) {
    return 'Erro ao carregar categorias: $detail';
  }

  @override
  String reportsLoadEntryInvoicesError(String detail) {
    return 'Erro ao carregar notas de entrada: $detail';
  }

  @override
  String reportsLoadExitInvoicesError(String detail) {
    return 'Erro ao carregar notas de saída: $detail';
  }

  @override
  String reportsLoadProductsError(String detail) {
    return 'Erro ao carregar produtos: $detail';
  }

  @override
  String salesInsufficientStock(int available) {
    return 'Estoque insuficiente! Disponível: $available';
  }

  @override
  String get salesAddAtLeastOneItem => 'Erro: Adicione pelo menos um item!';

  @override
  String salesLoadCustomersError(String detail) {
    return 'Erro ao carregar clientes: $detail';
  }

  @override
  String salesLoadSalesError(String detail) {
    return 'Erro ao carregar vendas: $detail';
  }

  @override
  String salesLoadCompaniesError(String detail) {
    return 'Erro ao carregar empresas: $detail';
  }

  @override
  String get systemConfigSelectPaymentMethod => 'Selecione pelo menos um tipo de pagamento.';

  @override
  String get systemConfigDuplicatePaymentMethods =>
      'Existem tipos de pagamento duplicados na seleção.';

  @override
  String get systemConfigAddAtLeastOneUnit => 'Adicione pelo menos uma unidade de medida.';

  @override
  String repositoryLoadFailed(String entity) {
    String _temp0 = intl.Intl.selectLogic(entity, {
      'analytics': 'análises',
      'category': 'categorias',
      'company': 'empresas',
      'configuration': 'configurações',
      'customer': 'clientes',
      'entryInvoice': 'notas de entrada',
      'exitInvoice': 'notas de saída',
      'log': 'logs',
      'product': 'produtos',
      'sale': 'vendas',
      'user': 'usuários',
      'other': 'dados',
    });
    return 'Erro ao carregar $_temp0';
  }

  @override
  String repositoryRecordFailed(String operation, String entity) {
    String _temp0 = intl.Intl.selectLogic(operation, {
      'find': 'buscar',
      'create': 'salvar',
      'update': 'atualizar',
      'delete': 'excluir',
      'other': 'processar',
    });
    String _temp1 = intl.Intl.selectLogic(entity, {
      'analytics': 'análise',
      'category': 'categoria',
      'company': 'empresa',
      'configuration': 'configurações',
      'customer': 'cliente',
      'entryInvoice': 'nota de entrada',
      'exitInvoice': 'nota de saída',
      'log': 'log',
      'product': 'produto',
      'sale': 'venda',
      'user': 'usuário',
      'other': 'registro',
    });
    return 'Erro ao $_temp0 $_temp1';
  }

  @override
  String repositoryOperationFailed(String operation) {
    String _temp0 = intl.Intl.selectLogic(operation, {
      'clearData': 'Erro ao limpar todos os dados do sistema',
      'clearOldLogs': 'Erro ao limpar os logs antigos',
      'backup': 'Erro ao realizar o backup',
      'restoreBackup': 'Erro ao restaurar o backup',
      'restoreDefaults': 'Erro ao restaurar as configurações padrão',
      'exportConfiguration': 'Erro ao exportar a configuração',
      'importConfiguration': 'Erro ao importar a configuração',
      'generateInvoiceNumber': 'Erro ao gerar o número da nota fiscal',
      'nextId': 'Erro ao obter o próximo ID',
      'other': 'Erro ao concluir a operação',
    });
    return '$_temp0';
  }

  @override
  String repositoryErrorDetail(String message, String detail) {
    return '$message: $detail';
  }

  @override
  String repositoryNotFound(String entity) {
    String _temp0 = intl.Intl.selectLogic(entity, {
      'analytics': 'Análise não encontrada',
      'category': 'Categoria não encontrada',
      'company': 'Empresa não encontrada',
      'configuration': 'Configuração não encontrada',
      'customer': 'Cliente não encontrado',
      'entryInvoice': 'Nota de entrada não encontrada',
      'exitInvoice': 'Nota de saída não encontrada',
      'log': 'Log não encontrado',
      'product': 'Produto não encontrado',
      'sale': 'Venda não encontrada',
      'user': 'Usuário não encontrado',
      'other': 'Registro não encontrado',
    });
    return '$_temp0';
  }

  @override
  String repositoryNotFoundWithKey(String entity, String key) {
    String _temp0 = intl.Intl.selectLogic(entity, {
      'analytics': 'Análise $key não encontrada',
      'category': 'Categoria $key não encontrada',
      'company': 'Empresa $key não encontrada',
      'configuration': 'Configuração $key não encontrada',
      'customer': 'Cliente $key não encontrado',
      'entryInvoice': 'Nota de entrada $key não encontrada',
      'exitInvoice': 'Nota de saída $key não encontrada',
      'log': 'Log $key não encontrado',
      'product': 'Produto $key não encontrado',
      'sale': 'Venda $key não encontrada',
      'user': 'Usuário $key não encontrado',
      'other': 'Registro $key não encontrado',
    });
    return '$_temp0';
  }

  @override
  String repositoryAlreadyExists(String entity, String key) {
    String _temp0 = intl.Intl.selectLogic(entity, {
      'category': 'Já existe uma categoria com o nome $key',
      'company': 'Já existe uma empresa com o CNPJ $key',
      'customer': 'Já existe um cliente com o CPF $key',
      'product': 'Já existe um produto com o código $key',
      'user': 'Já existe um usuário com $key',
      'other': 'Já existe um registro com $key',
    });
    return '$_temp0';
  }

  @override
  String get repositoryCategoryInUse =>
      'Não é possível remover esta categoria porque há produtos associados a ela';

  @override
  String repositoryInsufficientStock(String product) {
    return 'Estoque insuficiente para o produto $product';
  }

  @override
  String get repositoryBackupFailed =>
      'Não foi possível concluir o backup no diretório selecionado';

  @override
  String get repositoryInvalidData => 'Dados inválidos ou em formato não suportado';

  @override
  String get repositoryCancelled => 'Operação cancelada';
}
