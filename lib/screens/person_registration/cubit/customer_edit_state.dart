import 'package:system_loja/core/utils/repository_error.dart';

/// Por que a exclusão ou a atualização falhou; a tela traduz com
/// `CustomerEditFailureMessage`.
enum CustomerEditFailure {
  /// O repositório respondeu sem erro, mas não excluiu.
  deleteFailed,

  /// O repositório respondeu sem erro, mas não atualizou.
  updateFailed,

  /// O repositório devolveu erro; o erro vem em `error`.
  repository,
}

class CustomerEditDeleted extends CustomerEditState {
  const CustomerEditDeleted();
}

class CustomerEditError extends CustomerEditState {
  const CustomerEditError(this.failure, {this.error});
  final CustomerEditFailure failure;

  /// Erro do repositório, preenchido quando `failure` é `repository`.
  final RepositoryError? error;
}

class CustomerEditInitial extends CustomerEditState {
  const CustomerEditInitial();
}

class CustomerEditLoading extends CustomerEditState {
  const CustomerEditLoading();
}

class CustomerEditSaved extends CustomerEditState {
  const CustomerEditSaved();
}

sealed class CustomerEditState {
  const CustomerEditState();
}
