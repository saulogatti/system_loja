import 'package:system_loja/application/system_error_manager.dart';
import 'package:system_loja/core/interface/i_product_repository.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/database/dao/product_dao.dart';
import 'package:system_loja/domain/code_generator_service.dart';

/// Repositório para gerenciamento de produtos usando Drift.
///
/// {@category repositorios}
/// {@subCategory Cadastros}
///
/// Coordena operações CRUD sobre [Product] via [ProductDao] e geração de
/// códigos únicos via [CodeGeneratorService]. Todos os erros são capturados
/// internamente e devolvidos como [ResultStatus.error] com um [RepositoryError].
///
/// Resolver com `appInjection.get<IProductRepository>()`.
///
/// ```dart
/// final repository = appInjection.get<IProductRepository>();
/// final codigo = await repository.generateProductCode();
/// final resultado = await repository.findByCode(1);
/// resultado.when(
///   onSuccess: (product) => print(product.name),
///   onError: (erro) => print(erro),
/// );
/// ```
///
/// Veja também:
/// - [IProductRepository] - contrato da interface
/// - [ProductDao] - DAO do Drift
/// - [CodeGeneratorService] - geração e validação de códigos
class ProductRepository implements IProductRepository {
  ProductRepository({required this._productDao, required this._codeGeneratorService});
  final ProductDao _productDao;
  final CodeGeneratorService _codeGeneratorService;

  /// Remove um produto do armazenamento.
  ///
  /// [id] ID do produto a ser removido.
  /// Retorna resultado da operação de exclusão.
  @override
  Future<ResultStatus<bool, RepositoryError>> deleteProduct(int id) async {
    try {
      final result = await _productDao.remove(id);
      switch (result) {
        case true:
          return ResultSuccess(result);
        case false:
          return ResultError(NotFound(RepositoryEntity.product, key: '$id'));
      }
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        OperationFailed(
          RepositoryOperation.delete,
          entity: RepositoryEntity.product,
          subject: '$id',
        ),
      );
    }
  }

  /// Retorna uma cópia da lista de produtos atualmente carregada.
  ///
  /// A cópia protege o cache interno contra modificações acidentais
  /// feitas pelo chamador.
  @override
  Future<ResultStatus<List<Product>, RepositoryError>> fetchProducts() async {
    try {
      final result = await _productDao.getAll();
      return ResultSuccess(result);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.product),
      );
    }
  }

  /// Busca um produto pelo código.
  ///
  /// Retorna [ResultStatus] com o produto encontrado ou [RepositoryError]
  /// se o código não existir.
  @override
  Future<ResultStatus<Product, RepositoryError>> findByCode(int codigo) async {
    try {
      final result = await _productDao.getById(codigo);
      if (result != null) {
        return ResultSuccess(result);
      } else {
        return ResultError(NotFound(RepositoryEntity.product, key: '$codigo'));
      }
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        OperationFailed(
          RepositoryOperation.find,
          entity: RepositoryEntity.product,
          subject: '$codigo',
        ),
      );
    }
  }

  /// Gera um código único para um novo produto.
  ///
  /// Retorna um código no formato PRD-YYYYMMDD-NNNN que não existe no banco.
  @override
  Future<String> generateProductCode() => _codeGeneratorService.generateProductCode();

  /// Salva um produto no banco de dados.
  ///
  /// [product] Produto a ser salvo.
  /// Retorna resultado da operação de salvamento.
  @override
  Future<ResultStatus<bool, RepositoryError>> saveProduct(Product product) async {
    try {
      final result = await _productDao.insertProduct(product);
      if (result <= 0) {
        return ResultError(
          OperationFailed(
            RepositoryOperation.create,
            entity: RepositoryEntity.product,
            subject: product.name,
          ),
        );
      }
      return ResultSuccess(result > 0);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        OperationFailed(
          RepositoryOperation.create,
          entity: RepositoryEntity.product,
          subject: product.name,
        ),
      );
    }
  }

  /// Atualiza um produto existente no armazenamento.
  ///
  /// [product] Produto com os dados atualizados.
  /// Retorna resultado da operação de atualização.
  @override
  Future<ResultStatus<bool, RepositoryError>> updateProduct(Product product) async {
    try {
      final result = await _productDao.updateProduct(product);
      return ResultSuccess(result);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultError(
        OperationFailed(
          RepositoryOperation.update,
          entity: RepositoryEntity.product,
          subject: product.name,
        ),
      );
    }
  }
}
