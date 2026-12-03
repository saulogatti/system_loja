import 'package:system_loja/application/system_error_manager.dart';
import 'package:system_loja/core/interface/i_sales_repository.dart';
import 'package:system_loja/core/models/invoice.dart';
import 'package:system_loja/core/models/invoice_type.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/database/dao/invoice_dao.dart';
import 'package:system_loja/data/database/dao/invoice_item_dao.dart';
import 'package:system_loja/data/database/dao/product_dao.dart';
import 'package:system_loja/domain/code_generator_service.dart';

/// Repositório para gerenciamento de vendas usando Drift.
///
/// {@category repositorios}
/// {@subCategory Vendas}
///
/// Coordena CRUD de [Invoice] via [InvoiceDao] e [InvoiceItemDao],
/// atualização de estoque e geração de número único via
/// [CodeGeneratorService]. Todos os erros são capturados internamente
/// e devolvidos como [ResultStatus.error] com um [RepositoryError].
///
/// Resolver com `appInjection.get<ISalesRepository>()`.
///
/// ```dart
/// final repository = appInjection.get<ISalesRepository>();
/// final numero = await repository.generateInvoiceNumber();
/// numero.when(
///   onSuccess: (valor) => print(valor),
///   onError: (erro) => print(erro),
/// );
/// ```
///
/// Veja também:
/// - [ISalesRepository] - contrato da interface
/// - [InvoiceDao] - DAO do Drift
class SalesRepository implements ISalesRepository {
  SalesRepository({
    required this._invoiceDao,
    required this._invoiceItemDao,
    required this._productDao,
    required this._codeGeneratorService,
  });
  final InvoiceDao _invoiceDao;
  final InvoiceItemDao _invoiceItemDao;
  final ProductDao _productDao;
  final CodeGeneratorService _codeGeneratorService;

  /// Deleta uma venda pelo ID
  ///
  /// Remove a nota fiscal e seus itens (cascade).
  /// Retorna sucesso ou erro.
  @override
  Future<ResultStatus<bool, RepositoryError>> deleteSale(int id) async {
    try {
      await _invoiceDao.deleteInvoice(id);
      return ResultSuccess(true);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        const OperationFailed(RepositoryOperation.delete, entity: RepositoryEntity.sale),
      );
    }
  }

  /// Gera um número único para uma nova nota fiscal.
  ///
  /// Retorna um número no formato NF-YYYYMMDD-NNNN que não existe no banco.
  @override
  Future<ResultStatus<String, RepositoryError>> generateInvoiceNumber() async {
    try {
      final invoiceNumber = await _codeGeneratorService.generateInvoiceNumber();
      return ResultSuccess(invoiceNumber);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(const OperationFailed(RepositoryOperation.generateInvoiceNumber));
    }
  }

  /// Obtém o próximo ID disponível para uma nova venda
  ///
  /// Retorna 1 se não houver vendas, caso contrário retorna o maior ID + 1.
  @override
  Future<ResultStatus<int, RepositoryError>> getNextSaleId() async {
    try {
      final result = await loadAllSales();
      if (result.hasError) {
        return ResultError(result.asError);
      }
      final allInvoices = result.asSuccess;
      if (allInvoices.isEmpty) {
        return ResultSuccess(1);
      }
      final maxId = allInvoices.keys.reduce((a, b) => a > b ? a : b);
      return ResultSuccess(maxId + 1);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(const OperationFailed(RepositoryOperation.nextId));
    }
  }

  /// Busca uma venda por ID
  ///
  /// Retorna a venda encontrada ou erro se não existir.
  @override
  Future<ResultStatus<Invoice, RepositoryError>> getSaleById(int id) async {
    try {
      final invoice = await _invoiceDao.getById(id);
      if (invoice != null) {
        return ResultSuccess(invoice);
      }
      return ResultError(NotFound(RepositoryEntity.sale, key: '$id'));
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        const OperationFailed(RepositoryOperation.find, entity: RepositoryEntity.sale),
      );
    }
  }

  /// Carrega todas as vendas do banco de dados
  ///
  /// Retorna um Map com ID como chave e Invoice como valor.
  /// Retorna sucesso com o mapa ou erro se houver falha no carregamento.
  @override
  Future<ResultStatus<Map<int, Invoice>, RepositoryError>> loadAllSales() async {
    try {
      final invoices = await _invoiceDao.getAll();
      final sales = <int, Invoice>{};

      for (final invoice in invoices) {
        sales[invoice.id] = invoice;
      }

      return ResultSuccess(sales);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.sale),
      );
    }
  }

  /// Carrega apenas notas fiscais de entrada.
  @override
  Future<ResultStatus<Map<int, Invoice>, RepositoryError>> loadEntryInvoices() async {
    try {
      final invoices = await _invoiceDao.getEntryInvoices();
      return ResultSuccess({for (final i in invoices) i.id: i});
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.entryInvoice),
      );
    }
  }

  /// Carrega apenas notas fiscais de saída.
  @override
  Future<ResultStatus<Map<int, Invoice>, RepositoryError>> loadExitInvoices() async {
    try {
      final invoices = await _invoiceDao.getExitInvoices();
      return ResultSuccess({for (final i in invoices) i.id: i});
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.exitInvoice),
      );
    }
  }

  /// Salva uma nova venda no banco de dados
  ///
  /// Salva tanto a nota fiscal quanto seus itens em uma transação e aplica estoque.
  @override
  Future<ResultStatus<bool, RepositoryError>> saveSale(Invoice invoice) async {
    try {
      if (invoice.data.type == InvoiceType.exit) {
        final productIds = invoice.data.items.map((i) => i.productId).toSet().toList();
        final products = await _productDao.getByIds(productIds);
        final productMap = {for (final p in products) p.id: p};

        for (final item in invoice.data.items) {
          final product = productMap[item.productId];
          if (product == null) {
            return ResultError(NotFound(RepositoryEntity.product, key: '${item.productId}'));
          }
          if (product.stockQuantity < item.quantity) {
            return ResultError(InsufficientStock(product.name));
          }
        }
      }

      await _invoiceDao.transaction(() async {
        final invoiceId = await _invoiceDao.insertInvoice(invoice);
        for (final item in invoice.data.items) {
          await _invoiceItemDao.insertInvoiceItem(item, invoiceId: invoiceId);
          final quantityChange = invoice.data.type == InvoiceType.entry
              ? item.quantity
              : -item.quantity;
          final ok = await _productDao.updateStockQuantity(item.productId, quantityChange);
          if (!ok) {
            throw StateError('Falha ao atualizar estoque do produto ${item.productId}.');
          }
        }
      });
      return ResultSuccess(true);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        const OperationFailed(RepositoryOperation.create, entity: RepositoryEntity.sale),
      );
    }
  }

  /// Atualiza uma venda existente
  ///
  /// Atualiza a nota fiscal e seus itens (sem recalcular estoque automaticamente).
  @override
  Future<ResultStatus<bool, RepositoryError>> updateSale(Invoice invoice) async {
    try {
      await _invoiceDao.transaction(() async {
        final result = await _invoiceDao.updateInvoice(invoice);
        if (!result) {
          throw StateError('Falha ao atualizar cabeçalho da nota.');
        }
        await _invoiceItemDao.deleteByInvoiceId(invoice.id);
        for (final item in invoice.data.items) {
          await _invoiceItemDao.insertInvoiceItem(item, invoiceId: invoice.id);
        }
      });
      return ResultSuccess(true);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        const OperationFailed(RepositoryOperation.update, entity: RepositoryEntity.sale),
      );
    }
  }
}
