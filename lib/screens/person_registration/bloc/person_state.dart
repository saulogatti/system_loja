import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:system_loja/core/utils/repository_error.dart';

part 'person_state.freezed.dart';

/// Por que o cadastro falhou; a tela traduz com `PersonFailureMessage`.
enum PersonFailureReason {
  /// CPF sem 11 dígitos.
  invalidCpf,

  /// CNPJ sem 14 dígitos.
  invalidCnpj,

  /// O repositório respondeu sem erro, mas não salvou o cliente.
  saveCustomerFailed,

  /// O repositório respondeu sem erro, mas não salvou a empresa.
  saveCompanyFailed,

  /// O repositório devolveu erro; o erro vem em `error`.
  repository,
}

@freezed
sealed class PersonState with _$PersonState {
  const factory PersonState.initial() = PersonInitial;
  const factory PersonState.loading() = PersonLoading;
  const factory PersonState.success() = PersonSuccess;
  const factory PersonState.failure(PersonFailureReason reason, {RepositoryError? error}) =
      PersonFailure;
}
