import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/interface/i_category_repository.dart';
import 'package:system_loja/core/interface/i_product_repository.dart';
import 'package:system_loja/core/interface/i_sales_repository.dart';
import 'package:system_loja/core/models/invoice.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/core/models/product_category.dart';
import 'package:system_loja/core/services/product_movement_report_service.dart';
import 'package:system_loja/core/services/relatorio_overview_service.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/screens/relatorios/cubit/relatorio_cubit.dart';
import 'package:system_loja/screens/relatorios/cubit/relatorio_state.dart';
import 'package:system_loja/screens/relatorios/relatorio_messages.dart';

import '../../support/localized_app.dart';

class _Categories extends Fake implements ICategoryRepository {
  ResultStatus<List<ProductCategory>, RepositoryError> result = ResultStatus.success(
    <ProductCategory>[],
  );
  @override
  Future<ResultStatus<List<ProductCategory>, RepositoryError>> getAllCategories() async => result;
}

class _Sales extends Fake implements ISalesRepository {
  ResultStatus<Map<int, Invoice>, String> entry = ResultStatus.success(<int, Invoice>{});
  ResultStatus<Map<int, Invoice>, String> exit = ResultStatus.success(<int, Invoice>{});
  @override
  Future<ResultStatus<Map<int, Invoice>, String>> loadEntryInvoices() async => entry;
  @override
  Future<ResultStatus<Map<int, Invoice>, String>> loadExitInvoices() async => exit;
}

class _Products extends Fake implements IProductRepository {
  ResultStatus<List<Product>, RepositoryError> result = ResultStatus.success(<Product>[]);
  @override
  Future<ResultStatus<List<Product>, RepositoryError>> fetchProducts() async => result;
}

class _Movements extends Fake implements ProductMovementReportService {}

class _Overview extends Fake implements RelatorioOverviewService {}

void main() {
  late _Categories categories;
  late _Sales sales;
  late _Products products;
  final l10n = testL10n();

  setUp(() {
    categories = _Categories();
    sales = _Sales();
    products = _Products();
  });

  Future<RelatorioError> load() async {
    final cubit = RelatorioCubit(sales, products, categories, _Movements(), _Overview());
    await Future<void>.delayed(Duration.zero);
    return cubit.state as RelatorioError;
  }

  test('categories failure', () async {
    categories.result = ResultStatus.error(const InvalidData(cause: 'falha'));
    final error = await load();
    expect(error.kind, RelatorioErrorKind.categories);
    expect(error.detail, 'InvalidData(cause: falha)');
    expect(
      error.kind.message(l10n, error.detail),
      'Erro ao carregar categorias: InvalidData(cause: falha)',
    );
  });

  test('entry invoices failure', () async {
    sales.entry = ResultStatus.error('falha');
    final error = await load();
    expect(error.kind, RelatorioErrorKind.entryInvoices);
    expect(error.kind.message(l10n, error.detail), 'Erro ao carregar notas de entrada: falha');
  });

  test('exit invoices failure', () async {
    sales.exit = ResultStatus.error('falha');
    final error = await load();
    expect(error.kind, RelatorioErrorKind.exitInvoices);
    expect(error.kind.message(l10n, error.detail), 'Erro ao carregar notas de saída: falha');
  });

  test('products failure, in english too', () async {
    products.result = ResultStatus.error(const InvalidData(cause: 'falha'));
    final error = await load();
    expect(error.kind, RelatorioErrorKind.products);
    expect(
      error.kind.message(l10n, error.detail),
      'Erro ao carregar produtos: InvalidData(cause: falha)',
    );
    expect(
      error.kind.message(testL10n(const Locale('en')), error.detail),
      'Error loading products: InvalidData(cause: falha)',
    );
  });
}
