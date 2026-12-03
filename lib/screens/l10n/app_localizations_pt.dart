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
}
