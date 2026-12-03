import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/core/utils/repository_error.dart';

part 'product_state.freezed.dart';

/// O que falhou numa operação de produtos. A tela traduz em `product_messages.dart`.
enum ProductErrorKind {
  /// O repositório devolveu um [RepositoryError]; a tela mostra `error.text(l10n)`.
  repository,

  /// O repositório respondeu `false` ao salvar o produto novo (sem [RepositoryError]).
  addFailed,

  /// Busca por código sem tela: o `detail` é o nome do produto achado.
  findNotImplemented,
}

@freezed
sealed class ProductState with _$ProductState {
  // Delete product success state
  factory ProductState.deleteSuccess({required List<Product> produtos}) = ProductStateDeleteSuccess;
  // Error state for operations
  factory ProductState.error({
    required ProductErrorKind kind,
    RepositoryError? error,
    String? detail,
  }) = ProductStateError;
  // Find product by code failure state

  factory ProductState.insertSuccess({required List<Product> produtos}) = ProductStateInsertSuccess;
  factory ProductState.loading() = ProductStateLoading;
  factory ProductState.loaded({required List<Product> produtos}) = ProductStateLoaded;

  // Update product success state
  factory ProductState.updateSuccess({required List<Product> produtos}) = ProductStateUpdateSuccess;
}
