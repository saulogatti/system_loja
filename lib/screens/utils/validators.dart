import 'package:system_loja/core/constants/app_constants.dart';
import 'package:system_loja/screens/l10n/l10n.dart';

/// Combina múltiplos validadores em um único.
///
/// Retorna a primeira mensagem de erro encontrada, ou `null` se todos
/// os validadores passarem.
///
/// Exemplo:
/// ```dart
/// validator: combineValidators([
///   (value) => validateRequired(l10n, value, l10n.fieldName),
///   (value) => validateMinLength(l10n, value, 3, l10n.fieldName),
/// ]),
/// ```
String? Function(String? value) combineValidators(List<String? Function(String?)> validators) =>
    (value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) return error;
      }
      return null;
    };

/// Valida se um texto tem um comprimento mínimo.
///
/// Retorna `null` se o valor for válido, ou uma mensagem de erro no idioma de [l10n].
///
/// Parâmetros:
/// - [minLength]: Comprimento mínimo requerido
/// - [fieldName]: Nome do campo, já traduzido, exibido na mensagem de erro
///
/// Exemplo:
/// ```dart
/// validator: (value) => validateMinLength(l10n, value, 3, l10n.fieldName),
/// ```
String? validateMinLength(AppLocalizations l10n, String? value, int minLength, String fieldName) {
  if (value == null || value.trim().isEmpty) {
    return l10n.validationRequired(fieldName);
  }

  if (value.trim().length < minLength) {
    return l10n.validationMinLength(fieldName, minLength);
  }

  return null;
}

/// Valida se um texto representa um preço válido.
///
/// Retorna `null` se o valor for válido, ou uma mensagem de erro no idioma de [l10n].
///
/// Validações aplicadas:
/// - Não pode ser vazio
/// - Deve ser um número válido
/// - Não pode ser negativo
/// - Máximo de 2 casas decimais
///
/// Exemplo:
/// ```dart
/// validator: (value) => validatePrice(l10n, value),
/// ```
String? validatePrice(AppLocalizations l10n, String? value) {
  if (value == null || value.trim().isEmpty) {
    return l10n.validationRequired(l10n.fieldPrice);
  }

  // Substitui vírgula por ponto para parsing
  final normalizedValue = value.trim().replaceAll(',', '.');

  final price = double.tryParse(normalizedValue);

  if (price == null) {
    return l10n.validationPriceInvalid;
  }

  if (price < 0) {
    return l10n.validationPriceNegative;
  }

  // Verifica se tem mais de 2 casas decimais
  final parts = normalizedValue.split('.');
  if (parts.length > 1 && parts[1].isNotEmpty && parts[1].length > 2) {
    return l10n.validationPriceDecimals;
  }

  return null;
}

/// Valida se um texto representa um código de produto válido.
///
/// Retorna `null` se o valor for válido, ou uma mensagem de erro no idioma de [l10n].
///
/// Validações aplicadas:
/// - Não pode ser vazio
/// - Deve conter apenas letras, números e hífens
/// - Mínimo de 3 caracteres
/// - Máximo de 20 caracteres
///
/// Exemplo:
/// ```dart
/// validator: (value) => validateProductCode(l10n, value),
/// ```
String? validateProductCode(AppLocalizations l10n, String? value) {
  if (value == null || value.trim().isEmpty) {
    return l10n.validationRequired(l10n.fieldCode);
  }

  final code = value.trim();

  if (code.length < 3) {
    return l10n.validationMinLength(l10n.fieldCode, 3);
  }

  if (code.length > 20) {
    return l10n.validationMaxLength(l10n.fieldCode, 20);
  }

  // Permite apenas letras, números e hífens
  if (!Constants.productCodeValidRegExp.hasMatch(code)) {
    return l10n.validationCodeChars;
  }

  return null;
}

/// Valida se um texto representa uma quantidade válida.
///
/// Retorna `null` se o valor for válido, ou uma mensagem de erro no idioma de [l10n].
///
/// Validações aplicadas:
/// - Não pode ser vazio
/// - Deve ser um número inteiro válido
/// - Não pode ser negativo
///
/// Exemplo:
/// ```dart
/// validator: (value) => validateQuantity(l10n, value),
/// ```
String? validateQuantity(AppLocalizations l10n, String? value) {
  if (value == null || value.trim().isEmpty) {
    return l10n.validationQuantityRequired;
  }

  final quantity = int.tryParse(value.trim());

  if (quantity == null) {
    return l10n.validationQuantityInvalid;
  }

  if (quantity < 0) {
    return l10n.validationQuantityNegative;
  }

  return null;
}

/// Valida se um texto não está vazio.
///
/// Retorna `null` se o valor for válido, ou uma mensagem de erro no idioma de [l10n].
///
/// Parâmetros:
/// - [fieldName]: Nome do campo, já traduzido, exibido na mensagem de erro
///
/// Exemplo:
/// ```dart
/// validator: (value) => validateRequired(l10n, value, l10n.fieldName),
/// ```
String? validateRequired(AppLocalizations l10n, String? value, String fieldName) {
  if (value == null || value.trim().isEmpty) {
    return l10n.validationRequired(fieldName);
  }
  return null;
}

/// Valida se um texto representa um estoque válido.
///
/// Retorna `null` se o valor for válido, ou uma mensagem de erro no idioma de [l10n].
///
/// Validações aplicadas:
/// - Não pode ser vazio
/// - Deve ser um número inteiro válido
/// - Não pode ser negativo
///
/// Exemplo:
/// ```dart
/// validator: (value) => validateStock(l10n, value),
/// ```
String? validateStock(AppLocalizations l10n, String? value) {
  if (value == null || value.trim().isEmpty) {
    return l10n.validationRequired(l10n.fieldStock);
  }

  final stock = int.tryParse(value.trim());

  if (stock == null) {
    return l10n.validationStockInvalid;
  }

  if (stock < 0) {
    return l10n.validationStockNegative;
  }

  return null;
}
