import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/interface/i_product_repository.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/screens/products/cubit/product_cubit.dart';
import 'package:system_loja/screens/products/cubit/product_state.dart';
import 'package:system_loja/screens/products/product_messages.dart';

import '../../support/localized_app.dart';

class _FakeProductRepository extends Fake implements IProductRepository {
  ResultStatus<List<Product>, String> fetchResult = ResultStatus.success(<Product>[]);
  ResultStatus<bool, String> saveResult = ResultStatus.success(true);
  ResultStatus<bool, String> deleteResult = ResultStatus.success(true);
  ResultStatus<bool, String> updateResult = ResultStatus.success(true);
  ResultStatus<Product, String> findResult = ResultStatus.error('x');

  @override
  Future<ResultStatus<List<Product>, String>> fetchProducts() async => fetchResult;

  @override
  Future<ResultStatus<bool, String>> saveProduct(Product product) async => saveResult;

  @override
  Future<ResultStatus<bool, String>> deleteProduct(int id) async => deleteResult;

  @override
  Future<ResultStatus<bool, String>> updateProduct(Product product) async => updateResult;

  @override
  Future<ResultStatus<Product, String>> findByCode(int codigo) async => findResult;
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

  setUp(() => repository = _FakeProductRepository());

  test('load failure emits kind load with the repository detail', () async {
    repository.fetchResult = ResultStatus.error('banco fechado');
    final error = asError(await build());
    expect(error.kind, ProductErrorKind.load);
    expect(error.detail, 'banco fechado');
    expect(error.kind.message(l10n, error.detail), 'Erro ao carregar produtos: banco fechado');
  });

  test('add: save returning false emits addFailed without detail', () async {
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
    expect(error.detail, isNull);
    expect(error.kind.message(l10n, null), 'Erro ao adicionar produto: operação falhou');
  });

  test('add: save error emits kind add with detail', () async {
    final cubit = await build();
    repository.saveResult = ResultStatus.error('código duplicado');
    await cubit.adicionarProduto(
      nome: 'a',
      codigo: 'c',
      preco: 1,
      estoque: 1,
      descricao: '',
      codeGenerate: false,
    );
    final error = asError(cubit);
    expect(error.kind, ProductErrorKind.add);
    expect(error.detail, 'código duplicado');
    expect(error.kind.message(l10n, error.detail), 'Erro ao adicionar produto: código duplicado');
  });

  test('delete: error and reload error', () async {
    final cubit = await build();
    repository.deleteResult = ResultStatus.error('em uso');
    await cubit.deleteProduct(1);
    expect(asError(cubit).kind, ProductErrorKind.delete);
    expect(asError(cubit).detail, 'em uso');

    repository
      ..deleteResult = ResultStatus.success(true)
      ..fetchResult = ResultStatus.error('falha');
    await cubit.deleteProduct(1);
    expect(asError(cubit).kind, ProductErrorKind.deleteReload);
  });

  test('update: error and reload error', () async {
    final cubit = await build();
    repository.updateResult = ResultStatus.error('inválido');
    await cubit.updateProduct(product);
    expect(asError(cubit).kind, ProductErrorKind.update);
    expect(asError(cubit).detail, 'inválido');

    repository
      ..updateResult = ResultStatus.success(true)
      ..fetchResult = ResultStatus.error('falha');
    await cubit.updateProduct(product);
    expect(asError(cubit).kind, ProductErrorKind.updateReload);
  });

  test('findByCode: error and not implemented', () async {
    final cubit = await build();
    repository.findResult = ResultStatus.error('não achou');
    await cubit.findByCode(1);
    expect(asError(cubit).kind, ProductErrorKind.find);
    expect(asError(cubit).detail, 'não achou');

    repository.findResult = ResultStatus.success(product);
    await cubit.findByCode(1);
    expect(asError(cubit).kind, ProductErrorKind.findNotImplemented);
    expect(
      asError(cubit).kind.message(l10n, asError(cubit).detail),
      'Funcionalidade não implementada: Caneta',
    );
  });

  test('every kind has a pt and an en phrase', () {
    final en = testL10n(const Locale('en'));
    for (final kind in ProductErrorKind.values) {
      expect(kind.message(l10n, 'd'), contains(RegExp('d|operação')));
      expect(kind.message(en, 'd'), isNot(kind.message(l10n, 'd')));
    }
  });
}
