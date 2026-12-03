import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/interface/i_log_repository.dart';
import 'package:system_loja/core/models/invoice.dart';
import 'package:system_loja/core/models/invoice_item.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/database/dao/invoice_dao.dart';
import 'package:system_loja/data/database/dao/invoice_item_dao.dart';
import 'package:system_loja/data/database/dao/product_dao.dart';
import 'package:system_loja/data/database/dao/system_dao.dart';
import 'package:system_loja/domain/code_generator_service.dart';
import 'package:system_loja/domain/repository/sales_repository.dart';
import 'package:system_loja/domain/repository/system/system_repository.dart';

class _FakeInvoiceDao extends Fake implements InvoiceDao {
  Invoice? byId;
  bool throws = false;

  @override
  Future<Invoice?> getById(int id) async {
    if (throws) {
      throw StateError('boom');
    }
    return byId;
  }

  @override
  Future<int> deleteInvoice(int id) async {
    if (throws) {
      throw StateError('boom');
    }
    return 1;
  }

  @override
  Future<List<Invoice>> getAll() async {
    if (throws) {
      throw StateError('boom');
    }
    return [];
  }

  @override
  Future<List<Invoice>> getEntryInvoices() async => throw StateError('boom');

  @override
  Future<List<Invoice>> getExitInvoices() async => throw StateError('boom');
}

class _FakeItemDao extends Fake implements InvoiceItemDao {}

class _FakeProductDao extends Fake implements ProductDao {
  List<Product> products = [];

  @override
  Future<List<Product>> getByIds(List<int> ids) async => products;
}

class _FakeCodeGenerator extends Fake implements CodeGeneratorService {
  @override
  Future<String> generateInvoiceNumber() async => throw StateError('boom');
}

class _FakeSystemDao extends Fake implements SystemDao {
  @override
  Future<SystemConfiguration?> getSystemConfiguration() async => throw StateError('boom');

  @override
  Future<void> saveSystemConfiguration(SystemConfiguration configuration) async =>
      throw StateError('boom');

  @override
  Future<void> deleteSystemConfiguration() async => throw StateError('boom');
}

class _FailingLog extends Fake implements ILogRepository {
  @override
  Future<ResultStatus<bool, RepositoryError>> clearOldLogs(DateTime cutoffDate) async =>
      ResultStatus.error(const OperationFailed(RepositoryOperation.clearOldLogs));
}

Invoice _exitInvoice({required int productId, required int quantity}) => Invoice(
  data: InvoiceData(
    invoiceNumber: 'NF-1',
    paymentMethod: 'pix',
    customerId: 1,
    items: [
      InvoiceItem(
        productName: 'Café',
        productCode: 'C1',
        quantity: quantity,
        unitPrice: 2,
        productId: productId,
      ),
    ],
  ),
);

RepositoryError _error<T>(ResultStatus<T, RepositoryError> result) =>
    (result as ResultError<T, RepositoryError>).resultError;

void main() {
  group('SalesRepository', () {
    late _FakeInvoiceDao invoiceDao;
    late _FakeProductDao productDao;
    late SalesRepository repository;

    setUp(() {
      invoiceDao = _FakeInvoiceDao();
      productDao = _FakeProductDao();
      repository = SalesRepository(
        invoiceDao: invoiceDao,
        invoiceItemDao: _FakeItemDao(),
        productDao: productDao,
        codeGeneratorService: _FakeCodeGenerator(),
      );
    });

    test('getSaleById sem venda devolve NotFound', () async {
      expect(
        _error(await repository.getSaleById(9)),
        const NotFound(RepositoryEntity.sale, key: '9'),
      );
    });

    test('falhas internas viram OperationFailed sem causa', () async {
      invoiceDao.throws = true;
      expect(
        _error(await repository.deleteSale(1)),
        const OperationFailed(RepositoryOperation.delete, entity: RepositoryEntity.sale),
      );
      expect(
        _error(await repository.getSaleById(1)),
        const OperationFailed(RepositoryOperation.find, entity: RepositoryEntity.sale),
      );
      expect(
        _error(await repository.loadAllSales()),
        const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.sale),
      );
      expect(
        _error(await repository.getNextSaleId()),
        const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.sale),
      );
      expect(
        _error(await repository.loadEntryInvoices()),
        const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.entryInvoice),
      );
      expect(
        _error(await repository.loadExitInvoices()),
        const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.exitInvoice),
      );
      expect(
        _error(await repository.generateInvoiceNumber()),
        const OperationFailed(RepositoryOperation.generateInvoiceNumber),
      );
    });

    test('saveSale com produto inexistente devolve NotFound do produto', () async {
      final result = await repository.saveSale(_exitInvoice(productId: 7, quantity: 1));
      expect(_error(result), const NotFound(RepositoryEntity.product, key: '7'));
    });

    test('saveSale acima do estoque devolve InsufficientStock', () async {
      productDao.products = [
        Product(name: 'Café', description: '', price: 2, stockQuantity: 1, code: 'C1', id: 7),
      ];
      final result = await repository.saveSale(_exitInvoice(productId: 7, quantity: 3));
      expect(_error(result), const InsufficientStock('Café'));
    });
  });

  group('SystemRepository', () {
    late SystemRepository repository;

    setUp(() {
      repository = SystemRepository(systemDao: _FakeSystemDao(), logRepository: _FailingLog());
    });

    test('falhas do banco viram OperationFailed com a causa', () async {
      const cause = 'Bad state: boom';
      expect(
        _error(await repository.getSystemConfiguration()),
        const OperationFailed(
          RepositoryOperation.load,
          entity: RepositoryEntity.configuration,
          cause: cause,
        ),
      );
      expect(
        _error(await repository.saveSystemConfiguration(SystemConfiguration())),
        const OperationFailed(
          RepositoryOperation.update,
          entity: RepositoryEntity.configuration,
          cause: cause,
        ),
      );
      expect(
        _error(await repository.resetToDefaultConfiguration()),
        const OperationFailed(RepositoryOperation.restoreDefaults, cause: cause),
      );
      expect(
        _error(await repository.clearAllData()),
        const OperationFailed(RepositoryOperation.clearData, cause: cause),
      );
    });

    test('clearOldLogs repassa o erro do repositório de logs', () async {
      expect(
        _error(await repository.clearOldLogs()),
        const OperationFailed(RepositoryOperation.clearOldLogs),
      );
    });
  });
}
