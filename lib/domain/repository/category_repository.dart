import 'package:system_loja/application/system_error_manager.dart';
import 'package:system_loja/core/interface/i_category_repository.dart';
import 'package:system_loja/core/models/product_category.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/database/dao/category_dao.dart';

/// Repositório para gerenciamento de categorias de produtos usando Drift.
///
/// {@category repositorios}
/// {@subCategory Cadastros}
///
/// Coordena operações CRUD sobre [ProductCategory] via [CategoryDao].
/// Todos os erros são capturados internamente e devolvidos como
/// [ResultStatus.error] com um [RepositoryError].
///
/// Resolver com `appInjection.get<ICategoryRepository>()`.
///
/// ```dart
/// final repository = appInjection.get<ICategoryRepository>();
/// final resultado = await repository.getCategoryById(1);
/// resultado.when(
///   onSuccess: (category) => print(category.name),
///   onError: (erro) => print(erro),
/// );
/// ```
///
/// Veja também:
/// - [ICategoryRepository] - contrato da interface
/// - [CategoryDao] - DAO do Drift
class CategoryRepository implements ICategoryRepository {
  CategoryRepository({required this._categoryDao});
  final CategoryDao _categoryDao;

  /// Cria uma nova categoria.
  ///
  /// [name] Nome da categoria (obrigatório e único).
  /// [description] Descrição opcional da categoria.
  /// Retorna o ID da categoria criada ou erro.
  @override
  Future<ResultStatus<int, RepositoryError>> createCategory({
    required String name,
    String? description,
  }) async {
    try {
      // Validar se o nome já existe
      final exists = await _categoryDao.nameExists(name);
      if (exists) {
        return ResultError(AlreadyExists(RepositoryEntity.category, key: name));
      }

      final id = await _categoryDao.insertCategory(name: name, description: description);
      return ResultSuccess(id);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        OperationFailed(
          RepositoryOperation.create,
          entity: RepositoryEntity.category,
          subject: name,
        ),
      );
    }
  }

  /// Remove uma categoria.
  ///
  /// [id] Identificador da categoria a ser removida.
  /// Retorna sucesso ou erro.
  ///
  /// Nota: A remoção falhará se houver produtos associados à categoria.
  @override
  Future<ResultStatus<bool, RepositoryError>> deleteCategory(int id) async {
    try {
      // Verificar se há produtos associados
      final hasProducts = await _categoryDao.hasProducts(id);
      if (hasProducts) {
        return ResultError(const CategoryInUse());
      }

      final success = await _categoryDao.remove(id);
      if (success) {
        return ResultSuccess(true);
      }
      return ResultError(const NotFound(RepositoryEntity.category));
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        OperationFailed(
          RepositoryOperation.delete,
          entity: RepositoryEntity.category,
          subject: '$id',
        ),
      );
    }
  }

  /// Retorna todas as categorias cadastradas.
  ///
  /// As categorias são ordenadas por nome.
  @override
  Future<ResultStatus<List<ProductCategory>, RepositoryError>> getAllCategories() async {
    try {
      final records = await _categoryDao.getAll();

      return ResultSuccess(records);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.category),
      );
    }
  }

  /// Busca uma categoria por ID.
  ///
  /// [id] Identificador único da categoria.
  /// Retorna a categoria encontrada ou erro se não existir.
  @override
  Future<ResultStatus<ProductCategory, RepositoryError>> getCategoryById(int id) async {
    try {
      final record = await _categoryDao.getById(id);
      if (record != null) {
        return ResultSuccess(record);
      }
      return ResultError(NotFound(RepositoryEntity.category, key: '$id'));
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        OperationFailed(
          RepositoryOperation.find,
          entity: RepositoryEntity.category,
          subject: '$id',
        ),
      );
    }
  }

  /// Busca uma categoria por nome.
  ///
  /// [name] Nome da categoria a ser buscada.
  /// Retorna a categoria encontrada ou erro se não existir.
  @override
  Future<ResultStatus<ProductCategory, RepositoryError>> getCategoryByName(String name) async {
    try {
      final record = await _categoryDao.getByName(name);
      if (record != null) {
        return ResultSuccess(record);
      }
      return ResultError(NotFound(RepositoryEntity.category, key: name));
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        OperationFailed(RepositoryOperation.find, entity: RepositoryEntity.category, subject: name),
      );
    }
  }

  /// Verifica se uma categoria está em uso por algum produto.
  ///
  /// [categoryId] ID da categoria a ser verificada.
  /// Retorna true se a categoria está em uso.
  @override
  Future<bool> isCategoryInUse(int categoryId) => _categoryDao.hasProducts(categoryId);

  /// Atualiza uma categoria existente.
  ///
  /// [id] Identificador da categoria a ser atualizada.
  /// [name] Novo nome da categoria.
  /// [description] Nova descrição da categoria.
  /// Retorna sucesso ou erro.
  @override
  Future<ResultStatus<bool, RepositoryError>> updateCategory({
    required int id,
    required String name,
    String? description,
  }) async {
    try {
      // Verificar se a categoria existe
      final exists = await _categoryDao.getById(id);
      if (exists == null) {
        return ResultError(NotFound(RepositoryEntity.category, key: '$id'));
      }

      // Verificar se o novo nome já existe em outra categoria
      final nameExists = await _categoryDao.getByName(name);
      if (nameExists != null && nameExists.id != id) {
        return ResultError(AlreadyExists(RepositoryEntity.category, key: name));
      }

      final success = await _categoryDao.updateCategory(
        id: id,
        name: name,
        description: description,
      );

      if (success) {
        return ResultSuccess(true);
      }
      return ResultError(
        const OperationFailed(RepositoryOperation.update, entity: RepositoryEntity.category),
      );
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        OperationFailed(
          RepositoryOperation.update,
          entity: RepositoryEntity.category,
          subject: name,
        ),
      );
    }
  }
}
