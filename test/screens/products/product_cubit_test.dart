import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/interface/i_product_repository.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/screens/products/cubit/product_cubit.dart';
import 'package:system_loja/screens/products/cubit/product_state.dart';
import 'package:system_loja/screens/products/product_messages.dart';

import '../../support/localized_app.dart';

const _notFound = NotFound(RepositoryEntity.product, key: '7');
const _loadFailed = OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.product);

class _FakeProductRepository extends Fake implements IProductRepository {
  ResultStatus<List<Product>, RepositoryError> fetchResult = ResultStatus.success(<Product>[]);
  ResultStatus<bool, RepositoryError> saveResult = ResultStatus.success(true);
  ResultStatus<bool, RepositoryError> deleteResult = ResultStatus.success(true);
  ResultStatus<bool, RepositoryError> updateResult = ResultStatus.success(true);
  ResultStatus<Product, RepositoryError> findResult = ResultStatus.error(_notFound);

  @override
  Future<ResultStatus<List<Product>, RepositoryError>> fetchProducts() async => fetchResult;

  @override
  Future<ResultStatus<bool, RepositoryError>> saveProduct(Product product) async => saveResult;

  @override
  Future<ResultStatus<bool, RepositoryError>> deleteProduct(int id) async => deleteResult;

  @override
  Future<ResultStatus<bool, RepositoryError>> updateProduct(Product product) async => updateResult;

  @override
  Future<ResultStatus<Product, RepositoryError>> findByCode(int codigo) async => findResult;
}

void main() {
  late _FakeProductRepository repository;
  final product = Product(name: 'Caneta', description: '', price: 1, stockQuantity: 1, code: 'C1');
  final l10n = testL10n();

  Future<ProductCubit> build() async {
    final cubit = ProductCubit(repository);
    await Future<void>.delayed(Duration.zero);
    return cubit;
  }

  ProductStateError asError(ProductCubit cubit) => cubit.state as ProductStateError;

  String text(ProductStateError state) =>
      state.kind.message(l10n, error: state.error, detail: state.detail);

  setUp(() => repository = _FakeProductRepository());

  test('load failure carries the typed repository error', () async {
    repository.fetchResult = ResultStatus.error(_loadFailed);
    final error = asError(await build());
    expect(error.kind, ProductErrorKind.repository);
    expect(error.error, _loadFailed);
    expect(text(error), 'Erro ao carregar produtos');
  });

  test('add: save returning false emits addFailed without error', () async {
    final cubit = await build();
    repository.saveResult = ResultStatus.success(false);
    await cubit.adicionarProduto(
      nome: 'a',
      codigo: 'c',
      preco: 1,
      estoque: 1,
      descricao: '',
      codeGenerate: false,
    );
    final error = asError(cubit);
    expect(error.kind, ProductErrorKind.addFailed);
    expect(error.error, isNull);
    expect(error.detail, isNull);
    expect(text(error), 'Erro ao adicionar produto: operação falhou');
  });

  test('add: save error shows only the repository text', () async {
    final cubit = await build();
    const failure = OperationFailed(
      RepositoryOperation.create,
      entity: RepositoryEntity.product,
      subject: 'a',
    );
    repository.saveResult = ResultStatus.error(failure);
    await cubit.adicionarProduto(
      nome: 'a',
      codigo: 'c',
      preco: 1,
      estoque: 1,
      descricao: '',
      codeGenerate: false,
    );
    final error = asError(cubit);
    expect(error.kind, ProductErrorKind.repository);
    expect(error.error, failure);
    expect(text(error), 'Erro ao salvar produto: a');
  });

  test('delete: error and reload error', () async {
    final cubit = await build();
    repository.deleteResult = ResultStatus.error(_notFound);
    await cubit.deleteProduct(7);
    expect(asError(cubit).error, _notFound);
    expect(text(asError(cubit)), 'Produto 7 não encontrado');

    repository
      ..deleteResult = ResultStatus.success(true)
      ..fetchResult = ResultStatus.error(_loadFailed);
    await cubit.deleteProduct(1);
    expect(asError(cubit).error, _loadFailed);
  });

  test('update: error and reload error', () async {
    final cubit = await build();
    const failure = OperationFailed(
      RepositoryOperation.update,
      entity: RepositoryEntity.product,
      subject: 'Caneta',
    );
    repository.updateResult = ResultStatus.error(failure);
    await cubit.updateProduct(product);
    expect(asError(cubit).error, failure);
    expect(text(asError(cubit)), 'Erro ao atualizar produto: Caneta');

    repository
      ..updateResult = ResultStatus.success(true)
      ..fetchResult = ResultStatus.error(_loadFailed);
    await cubit.updateProduct(product);
    expect(asError(cubit).error, _loadFailed);
  });

  test('findByCode: error and not implemented', () async {
    final cubit = await build();
    repository.findResult = ResultStatus.error(_notFound);
    await cubit.findByCode(7);
    expect(asError(cubit).kind, ProductErrorKind.repository);
    expect(asError(cubit).error, _notFound);

    repository.findResult = ResultStatus.success(product);
    await cubit.findByCode(1);
    expect(asError(cubit).kind, ProductErrorKind.findNotImplemented);
    expect(text(asError(cubit)), 'Funcionalidade não implementada: Caneta');
  });

  test('every kind has a pt and an en phrase', () {
    final en = testL10n(const Locale('en'));
    for (final kind in ProductErrorKind.values) {
      final pt = kind.message(l10n, error: _notFound, detail: 'd');
      expect(pt, isNotEmpty);
      expect(kind.message(en, error: _notFound, detail: 'd'), isNot(pt));
    }
  });
}
