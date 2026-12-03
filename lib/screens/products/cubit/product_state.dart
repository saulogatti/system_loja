import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:system_loja/core/models/product.dart';

part 'product_state.freezed.dart';

/// O que falhou numa operação de produtos. A tela traduz em `product_messages.dart`.
enum ProductErrorKind {
  /// Falha ao salvar o produto novo (sem detalhe quando o repositório só devolve `false`).
  add,
  addFailed,
  delete,
  deleteReload,
  find,

  /// Busca por código sem tela: o `detail` é o nome do produto achado.
  findNotImplemented,
  load,
  update,
  updateReload,
}

@freezed
sealed class ProductState with _$ProductState {
  // Delete product success state
  factory ProductState.deleteSuccess({required List<Product> produtos}) = ProductStateDeleteSuccess;
  // Error state for operations
  factory ProductState.error({required ProductErrorKind kind, String? detail}) = ProductStateError;
  // Find product by code failure state

  factory ProductState.insertSuccess({required List<Product> produtos}) = ProductStateInsertSuccess;
  factory ProductState.loading() = ProductStateLoading;
  factory ProductState.loaded({required List<Product> produtos}) = ProductStateLoaded;

  // Update product success state
  factory ProductState.updateSuccess({required List<Product> produtos}) = ProductStateUpdateSuccess;
}
