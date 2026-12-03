import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/person_registration/bloc/person_state.dart';
import 'package:system_loja/screens/person_registration/cubit/company_edit_state.dart';
import 'package:system_loja/screens/person_registration/cubit/customer_edit_state.dart';

/// Texto das falhas do cadastro de pessoa.
extension PersonFailureMessage on PersonFailureReason {
  /// Mensagem traduzida. [detail] é o texto cru do repositório (em português).
  String message(AppLocalizations l10n, String? detail) => switch (this) {
    PersonFailureReason.invalidCpf => l10n.personCpfInvalidLength,
    PersonFailureReason.invalidCnpj => l10n.personCnpjInvalidLength,
    PersonFailureReason.saveCustomerFailed => l10n.customerSaveError,
    PersonFailureReason.saveCompanyFailed => l10n.companySaveError,
    PersonFailureReason.repository => l10n.errorWithMessage(detail ?? ''),
  };
}

/// Texto das falhas de edição e exclusão de pessoa física.
extension CustomerEditFailureMessage on CustomerEditFailure {
  /// Mensagem traduzida. [detail] é o texto cru do repositório (em português).
  String message(AppLocalizations l10n, String? detail) => switch (this) {
    CustomerEditFailure.deleteFailed => l10n.customerDeleteFailed,
    CustomerEditFailure.updateFailed => l10n.customerUpdateFailed,
    CustomerEditFailure.repository => detail ?? '',
  };
}

/// Texto das falhas de edição e exclusão de pessoa jurídica.
extension CompanyEditFailureMessage on CompanyEditFailure {
  /// Mensagem traduzida. [detail] é o texto cru do repositório (em português).
  String message(AppLocalizations l10n, String? detail) => switch (this) {
    CompanyEditFailure.deleteFailed => l10n.companyDeleteFailed,
    CompanyEditFailure.updateFailed => l10n.companyUpdateFailed,
    CompanyEditFailure.repository => detail ?? '',
  };
}
