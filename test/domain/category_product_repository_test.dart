import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/database/app_database.dart';
import 'package:system_loja/domain/code_generator_service.dart';
import 'package:system_loja/domain/repository/category_repository.dart';
import 'package:system_loja/domain/repository/product_repository.dart';

import '../support/test_app_database.dart';

void main() {
  late AppDatabase database;
  late CategoryRepository categories;
  late ProductRepository products;

  setUp(() {
    database = AppDatabase(
      applicationSupportDirectory: testApplicationSupportDirectory,
      tempDirectoryPath: testSqliteTempDirectoryPath,
    );
    categories = CategoryRepository(categoryDao: database.categoryDao);
    products = ProductRepository(
      productDao: database.productDao,
      codeGeneratorService: CodeGeneratorService(
        productDao: database.productDao,
        invoiceDao: database.invoiceDao,
      ),
    );
  });

  tearDown(() => database.close());

  RepositoryError? errorOf<R>(ResultStatus<R, RepositoryError> result) =>
      result is ResultError<R, RepositoryError> ? result.resultError : null;

  group('CategoryRepository', () {
    test('create with a repeated name returns AlreadyExists', () async {
      await categories.createCategory(name: 'Bebidas');
      final result = await categories.createCategory(name: 'Bebidas');
      expect(errorOf(result), const AlreadyExists(RepositoryEntity.category, key: 'Bebidas'));
    });

    test('lookups that miss return NotFound with the key', () async {
      expect(
        errorOf(await categories.getCategoryById(99)),
        const NotFound(RepositoryEntity.category, key: '99'),
      );
      expect(
        errorOf(await categories.getCategoryByName('Nada')),
        const NotFound(RepositoryEntity.category, key: 'Nada'),
      );
      expect(
        errorOf(await categories.updateCategory(id: 99, name: 'X')),
        const NotFound(RepositoryEntity.category, key: '99'),
      );
      expect(
        errorOf(await categories.deleteCategory(99)),
        const NotFound(RepositoryEntity.category),
      );
    });

    test('update to the name of another category returns AlreadyExists', () async {
      await categories.createCategory(name: 'A');
      final other = await categories.createCategory(name: 'B');
      final id = (other as ResultSuccess<int, RepositoryError>).result;
      expect(
        errorOf(await categories.updateCategory(id: id, name: 'A')),
        const AlreadyExists(RepositoryEntity.category, key: 'A'),
      );
    });

    test('delete of a category with products returns CategoryInUse', () async {
      final created = await categories.createCategory(name: 'Papelaria');
      final categoryId = (created as ResultSuccess<int, RepositoryError>).result;
      await products.saveProduct(
        Product(
          name: 'Caneta',
          description: '',
          price: 1,
          stockQuantity: 1,
          code: 'C1',
          categoryId: categoryId,
        ),
      );
      expect(errorOf(await categories.deleteCategory(categoryId)), const CategoryInUse());
    });
  });

  group('ProductRepository', () {
    test('lookups and deletes that miss return NotFound with the key', () async {
      expect(
        errorOf(await products.findByCode(42)),
        const NotFound(RepositoryEntity.product, key: '42'),
      );
      expect(
        errorOf(await products.deleteProduct(42)),
        const NotFound(RepositoryEntity.product, key: '42'),
      );
    });

    test('save with a repeated code returns OperationFailed for the product name', () async {
      final product = Product(
        name: 'Caneta',
        description: '',
        price: 1,
        stockQuantity: 1,
        code: 'C1',
      );
      expect(await products.saveProduct(product), isA<ResultSuccess<bool, RepositoryError>>());
      expect(
        errorOf(await products.saveProduct(product)),
        const OperationFailed(
          RepositoryOperation.create,
          entity: RepositoryEntity.product,
          subject: 'Caneta',
        ),
      );
    });
  });
}
