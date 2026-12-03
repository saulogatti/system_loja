/// Por que a exclusão ou a atualização falhou; a tela traduz com
/// `CompanyEditFailureMessage`.
enum CompanyEditFailure {
  /// O repositório respondeu sem erro, mas não excluiu.
  deleteFailed,

  /// O repositório respondeu sem erro, mas não atualizou.
  updateFailed,

  /// O repositório devolveu erro; o texto cru vem em `detail`.
  repository,
}

class CompanyEditDeleted extends CompanyEditState {
  const CompanyEditDeleted();
}

class CompanyEditError extends CompanyEditState {
  const CompanyEditError(this.failure, {this.detail});
  final CompanyEditFailure failure;

  /// Texto do repositório, preenchido quando `failure` é `repository`.
  final String? detail;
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
