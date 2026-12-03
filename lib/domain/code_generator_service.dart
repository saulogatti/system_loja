import 'package:system_loja/data/database/dao/invoice_dao.dart';
import 'package:system_loja/data/database/dao/product_dao.dart';

/// Serviço para geração de códigos únicos para produtos e notas fiscais.
///
/// {@category servicos}
/// {@subCategory Cadastros}
///
/// Consulta unicidade via [ProductDao] e [InvoiceDao] (Drift) e gera códigos
/// sequenciais.
///
/// Consumido pelos repositórios de produto e vendas; resolver com
/// `appInjection.get<CodeGeneratorService>()`.
class CodeGeneratorService {
  CodeGeneratorService({required this._productDao, required this._invoiceDao});
  final ProductDao _productDao;
  final InvoiceDao _invoiceDao;

  /// Verifica se um número de nota fiscal já existe no banco de dados.
  ///
  /// [invoiceNumber] Número da nota fiscal a ser verificado.
  /// Retorna true se o número já existe, false caso contrário.
  Future<bool> checkInvoiceNumberExists(String invoiceNumber) async {
    final invoice = await _invoiceDao.getByInvoiceNumber(invoiceNumber);
    return invoice != null;
  }

  /// Verifica se um código de produto já existe no banco de dados.
  ///
  /// [code] Código do produto a ser verificado.
  /// Retorna true se o código já existe, false caso contrário.
  Future<bool> checkProductCodeExists(String code) async {
    final product = await _productDao.getByCode(code);
    return product != null;
  }

  /// Gera um número único para nota fiscal baseado no timestamp e contador.
  ///
  /// Formato: NF-YYYYMMDD-NNNN
  /// Exemplo: NF-20260123-0001
  ///
  /// Verifica se o número já existe no banco antes de retornar.
  /// Se existir, incrementa o contador até encontrar um número disponível.
  Future<String> generateInvoiceNumber() async {
    final now = DateTime.now();
    final datePrefix = 'NF-${now.year}${_padLeft(now.month)}${_padLeft(now.day)}';

    var counter = 1;
    String invoiceNumber;

    do {
      invoiceNumber = '$datePrefix-${_padLeft(counter, 4)}';
      final exists = await checkInvoiceNumberExists(invoiceNumber);
      if (!exists) {
        return invoiceNumber;
      }
      counter++;
    } while (counter < 10000); // Limite de segurança

    // Se atingir o limite, adiciona timestamp em milissegundos
    return '$datePrefix-${now.millisecondsSinceEpoch % 10000}';
  }

  /// Gera um código único para produto baseado no timestamp e contador.
  ///
  /// Formato: PRD-YYYYMMDD-NNNN
  /// Exemplo: PRD-20260123-0001
  ///
  /// Verifica se o código já existe no banco antes de retornar.
  /// Se existir, incrementa o contador até encontrar um código disponível.
  Future<String> generateProductCode() async {
    final now = DateTime.now();
    final datePrefix = 'PRD-${now.year}${_padLeft(now.month)}${_padLeft(now.day)}';

    var counter = 1;
    String code;

    do {
      code = '$datePrefix-${_padLeft(counter, 4)}';
      final exists = await checkProductCodeExists(code);
      if (!exists) {
        return code;
      }
      counter++;
    } while (counter < 10000); // Limite de segurança

    // Se atingir o limite, adiciona timestamp em milissegundos
    return '$datePrefix-${now.millisecondsSinceEpoch % 10000}';
  }

  /// Método auxiliar para adicionar zeros à esquerda.
  String _padLeft(int value, [int width = 2]) => value.toString().padLeft(width, '0');
}
