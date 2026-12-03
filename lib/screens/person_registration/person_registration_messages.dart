import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/person_registration/bloc/person_state.dart';
import 'package:system_loja/screens/person_registration/cubit/company_edit_state.dart';
import 'package:system_loja/screens/person_registration/cubit/customer_edit_state.dart';
import 'package:system_loja/screens/utils/repository_error_text.dart';

/// Texto das falhas do cadastro de pessoa.
extension PersonFailureMessage on PersonFailureReason {
  /// Mensagem traduzida. [error] é o erro do repositório, quando houver.
  String message(AppLocalizations l10n, RepositoryError? error) => switch (this) {
    PersonFailureReason.invalidCpf => l10n.personCpfInvalidLength,
    PersonFailureReason.invalidCnpj => l10n.personCnpjInvalidLength,
    PersonFailureReason.saveCustomerFailed => l10n.customerSaveError,
    PersonFailureReason.saveCompanyFailed => l10n.companySaveError,
    PersonFailureReason.repository => error?.text(l10n) ?? '',
  };
}

/// Texto das falhas de edição e exclusão de pessoa física.
extension CustomerEditFailureMessage on CustomerEditFailure {
  /// Mensagem traduzida. [error] é o erro do repositório, quando houver.
  String message(AppLocalizations l10n, RepositoryError? error) => switch (this) {
    CustomerEditFailure.deleteFailed => l10n.customerDeleteFailed,
    CustomerEditFailure.updateFailed => l10n.customerUpdateFailed,
    CustomerEditFailure.repository => error?.text(l10n) ?? '',
  };
}

/// Texto das falhas de edição e exclusão de pessoa jurídica.
extension CompanyEditFailureMessage on CompanyEditFailure {
  /// Mensagem traduzida. [error] é o erro do repositório, quando houver.
  String message(AppLocalizations l10n, RepositoryError? error) => switch (this) {
    CompanyEditFailure.deleteFailed => l10n.companyDeleteFailed,
    CompanyEditFailure.updateFailed => l10n.companyUpdateFailed,
    CompanyEditFailure.repository => error?.text(l10n) ?? '',
  };
}
