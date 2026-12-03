import 'package:system_loja/core/utils/repository_error.dart';

/// Por que a exclusão ou a atualização falhou; a tela traduz com
/// `CompanyEditFailureMessage`.
enum CompanyEditFailure {
  /// O repositório respondeu sem erro, mas não excluiu.
  deleteFailed,

  /// O repositório respondeu sem erro, mas não atualizou.
  updateFailed,

  /// O repositório devolveu erro; o erro vem em `error`.
  repository,
}

class CompanyEditDeleted extends CompanyEditState {
  const CompanyEditDeleted();
}

class CompanyEditError extends CompanyEditState {
  const CompanyEditError(this.failure, {this.error});
  final CompanyEditFailure failure;

  /// Erro do repositório, preenchido quando `failure` é `repository`.
  final RepositoryError? error;
}

class CompanyEditInitial extends CompanyEditState {
  const CompanyEditInitial();
}

class CompanyEditLoading extends CompanyEditState {
  const CompanyEditLoading();
}

class CompanyEditSaved extends CompanyEditState {
  const CompanyEditSaved();
}

sealed class CompanyEditState {
  const CompanyEditState();
}
