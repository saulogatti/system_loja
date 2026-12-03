import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/utils/validators.dart';

import 'support/localized_app.dart';

/// Testes para os validadores de campos.
///
/// Valida que os validadores rejeitam valores inválidos e aceitam valores válidos,
/// com mensagens de erro apropriadas no idioma recebido.
void main() {
  final l10n = testL10n();

  group('validatePrice', () {
    test('deve retornar null para preço válido com ponto', () {
      expect(validatePrice(l10n, '10.50'), isNull);
      expect(validatePrice(l10n, '100.00'), isNull);
      expect(validatePrice(l10n, '0.01'), isNull);
    });

    test('deve retornar null para preço válido com vírgula', () {
      expect(validatePrice(l10n, '10,50'), isNull);
      expect(validatePrice(l10n, '100,00'), isNull);
      expect(validatePrice(l10n, '0,01'), isNull);
    });

    test('deve retornar null para preço zero', () {
      expect(validatePrice(l10n, '0'), isNull);
      expect(validatePrice(l10n, '0.00'), isNull);
    });

    test('deve retornar null para preço sem decimais', () {
      expect(validatePrice(l10n, '10'), isNull);
      expect(validatePrice(l10n, '100'), isNull);
    });

    test('deve retornar erro para valor vazio', () {
      expect(validatePrice(l10n, ''), 'Preço é obrigatório');
      expect(validatePrice(l10n, null), isNotNull);
      expect(validatePrice(l10n, '   '), isNotNull);
    });

    test('deve retornar erro para valor não numérico', () {
      expect(validatePrice(l10n, 'abc'), l10n.validationPriceInvalid);
      expect(validatePrice(l10n, '10.5a'), isNotNull);
      expect(validatePrice(l10n, r'R$ 10.50'), isNotNull);
    });

    test('deve retornar erro para valor negativo', () {
      final error = validatePrice(l10n, '-10.50');
      expect(error, l10n.validationPriceNegative);
      expect(error, contains('negativo'));
    });

    test('deve retornar erro para mais de 2 casas decimais', () {
      final error = validatePrice(l10n, '10.505');
      expect(error, l10n.validationPriceDecimals);
      expect(error, contains('2 casas decimais'));
    });
  });

  group('validateQuantity', () {
    test('deve retornar null para quantidade válida', () {
      expect(validateQuantity(l10n, '0'), isNull);
      expect(validateQuantity(l10n, '1'), isNull);
      expect(validateQuantity(l10n, '100'), isNull);
      expect(validateQuantity(l10n, '9999'), isNull);
    });

    test('deve retornar erro para valor vazio', () {
      expect(validateQuantity(l10n, ''), l10n.validationQuantityRequired);
      expect(validateQuantity(l10n, null), isNotNull);
      expect(validateQuantity(l10n, '   '), isNotNull);
    });

    test('deve retornar erro para valor não numérico', () {
      expect(validateQuantity(l10n, 'abc'), isNotNull);
      expect(validateQuantity(l10n, '10a'), isNotNull);
    });

    test('deve retornar erro para valor decimal', () {
      final error = validateQuantity(l10n, '10.5');
      expect(error, l10n.validationQuantityInvalid);
      expect(error, contains('números inteiros'));
    });

    test('deve retornar erro para valor negativo', () {
      final error = validateQuantity(l10n, '-10');
      expect(error, l10n.validationQuantityNegative);
      expect(error, contains('negativa'));
    });
  });

  group('validateStock', () {
    test('deve retornar null para estoque válido', () {
      expect(validateStock(l10n, '0'), isNull);
      expect(validateStock(l10n, '1'), isNull);
      expect(validateStock(l10n, '100'), isNull);
      expect(validateStock(l10n, '9999'), isNull);
    });

    test('deve retornar erro para valor vazio', () {
      expect(validateStock(l10n, ''), 'Estoque é obrigatório');
      expect(validateStock(l10n, null), isNotNull);
      expect(validateStock(l10n, '   '), isNotNull);
    });

    test('deve retornar erro para valor não numérico', () {
      expect(validateStock(l10n, 'abc'), isNotNull);
      expect(validateStock(l10n, '10a'), isNotNull);
    });

    test('deve retornar erro para valor decimal', () {
      final error = validateStock(l10n, '10.5');
      expect(error, l10n.validationStockInvalid);
      expect(error, contains('números inteiros'));
    });

    test('deve retornar erro para valor negativo', () {
      final error = validateStock(l10n, '-10');
      expect(error, l10n.validationStockNegative);
      expect(error, contains('negativo'));
    });
  });

  group('validateProductCode', () {
    test('deve retornar null para código válido', () {
      expect(validateProductCode(l10n, 'ABC'), isNull);
      expect(validateProductCode(l10n, 'ABC-123'), isNull);
      expect(validateProductCode(l10n, 'PROD-001'), isNull);
      expect(validateProductCode(l10n, '12345'), isNull);
      expect(validateProductCode(l10n, 'A1B2C3'), isNull);
    });

    test('deve retornar erro para valor vazio', () {
      expect(validateProductCode(l10n, ''), 'Código é obrigatório');
      expect(validateProductCode(l10n, null), isNotNull);
      expect(validateProductCode(l10n, '   '), isNotNull);
    });

    test('deve retornar erro para código muito curto', () {
      final error = validateProductCode(l10n, 'AB');
      expect(error, 'Código deve ter no mínimo 3 caracteres');
    });

    test('deve retornar erro para código muito longo', () {
      final error = validateProductCode(l10n, 'A' * 21);
      expect(error, 'Código deve ter no máximo 20 caracteres');
    });

    test('deve retornar erro para caracteres especiais inválidos', () {
      expect(validateProductCode(l10n, 'ABC@123'), l10n.validationCodeChars);
      expect(validateProductCode(l10n, 'ABC 123'), isNotNull);
      expect(validateProductCode(l10n, 'ABC_123'), isNotNull);
      expect(validateProductCode(l10n, 'ABC.123'), isNotNull);
    });

    test('deve aceitar hífens', () {
      expect(validateProductCode(l10n, 'ABC-123'), isNull);
      expect(validateProductCode(l10n, 'PROD-001-X'), isNull);
    });
  });

  group('validateRequired', () {
    test('deve retornar null para valor válido', () {
      expect(validateRequired(l10n, 'algum texto', 'Campo'), isNull);
      expect(validateRequired(l10n, 'a', 'Campo'), isNull);
    });

    test('deve retornar erro para valor vazio', () {
      final error = validateRequired(l10n, '', 'Nome');
      expect(error, 'Nome é obrigatório');
    });

    test('deve retornar erro para valor null', () {
      final error = validateRequired(l10n, null, 'Email');
      expect(error, isNotNull);
      expect(error, contains('Email'));
    });

    test('deve retornar erro para valor apenas com espaços', () {
      final error = validateRequired(l10n, '   ', 'Endereço');
      expect(error, isNotNull);
      expect(error, contains('Endereço'));
    });
  });

  group('validateMinLength', () {
    test('deve retornar null para comprimento válido', () {
      expect(validateMinLength(l10n, 'abc', 3, 'Nome'), isNull);
      expect(validateMinLength(l10n, 'abcd', 3, 'Nome'), isNull);
      expect(validateMinLength(l10n, '12345', 5, 'Código'), isNull);
    });

    test('deve retornar erro para comprimento insuficiente', () {
      final error = validateMinLength(l10n, 'ab', 3, 'Nome');
      expect(error, 'Nome deve ter no mínimo 3 caracteres');
    });

    test('deve retornar erro para valor vazio', () {
      final error = validateMinLength(l10n, '', 3, 'Campo');
      expect(error, isNotNull);
      expect(error, contains('obrigatório'));
    });
  });

  group('combineValidators', () {
    test('deve retornar null quando todos os validadores passam', () {
      final validator = combineValidators([
        (value) => validateRequired(l10n, value, 'Nome'),
        (value) => validateMinLength(l10n, value, 3, 'Nome'),
      ]);

      expect(validator('João'), isNull);
      expect(validator('Maria Silva'), isNull);
    });

    test('deve retornar primeiro erro encontrado', () {
      final validator = combineValidators([
        (value) => validateRequired(l10n, value, 'Nome'),
        (value) => validateMinLength(l10n, value, 3, 'Nome'),
      ]);

      final error = validator('');
      expect(error, isNotNull);
      expect(error, contains('obrigatório'));
    });

    test('deve retornar erro do segundo validador', () {
      final validator = combineValidators([
        (value) => validateRequired(l10n, value, 'Nome'),
        (value) => validateMinLength(l10n, value, 5, 'Nome'),
      ]);

      final error = validator('João');
      expect(error, isNotNull);
      expect(error, contains('mínimo 5'));
    });

    test('deve funcionar com validadores customizados', () {
      final validator = combineValidators([
        (value) => validateRequired(l10n, value, 'Email'),
        (value) {
          if (value != null && !value.contains('@')) {
            return 'Email inválido';
          }
          return null;
        },
      ]);

      expect(validator(''), isNotNull);
      expect(validator('invalido'), contains('Email inválido'));
      expect(validator('teste@email.com'), isNull);
    });
  });

  group('em inglês', () {
    final en = testL10n(const Locale('en'));

    test('mensagens saem no idioma recebido', () {
      expect(validateRequired(en, '', en.fieldName), 'Name is required');
      expect(validateMinLength(en, 'ab', 3, en.fieldName), 'Name must be at least 3 characters');
      expect(validatePrice(en, '-1'), 'Price cannot be negative');
      expect(validateProductCode(en, 'A' * 21), 'Code must be at most 20 characters');
    });
  });
}
