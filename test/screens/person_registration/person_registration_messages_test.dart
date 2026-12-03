import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Locale;
import 'package:system_loja/core/interface/i_company_repository.dart';
import 'package:system_loja/core/interface/i_customer_repository.dart';
import 'package:system_loja/core/models/company.dart';
import 'package:system_loja/core/models/customer.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/screens/person_registration/bloc/person_bloc.dart';
import 'package:system_loja/screens/person_registration/bloc/person_event.dart';
import 'package:system_loja/screens/person_registration/bloc/person_state.dart';
import 'package:system_loja/screens/person_registration/cubit/company_edit_cubit.dart';
import 'package:system_loja/screens/person_registration/cubit/company_edit_state.dart';
import 'package:system_loja/screens/person_registration/cubit/customer_edit_cubit.dart';
import 'package:system_loja/screens/person_registration/cubit/customer_edit_state.dart';
import 'package:system_loja/screens/person_registration/models/person_registration_form_data.dart';
import 'package:system_loja/screens/person_registration/person_registration_messages.dart';

import '../../support/localized_app.dart';

class _FakeCompany extends Fake implements Company {}

class _FakeCompanyRepository extends Fake implements ICompanyRepository {
  ResultStatus<bool, RepositoryError> result = ResultSuccess(true);

  @override
  Future<ResultStatus<bool, RepositoryError>> deleteCompany(int id) async => result;

  @override
  Future<ResultStatus<bool, RepositoryError>> saveCompany(Company company) async => result;

  @override
  Future<ResultStatus<bool, RepositoryError>> updateCompany(Company company) async => result;
}

class _FakeCustomer extends Fake implements Customer {}

class _FakeCustomerRepository extends Fake implements ICustomerRepository {
  ResultStatus<bool, RepositoryError> result = ResultSuccess(true);

  @override
  Future<ResultStatus<bool, RepositoryError>> deleteClient(int id) async => result;

  @override
  Future<ResultStatus<bool, RepositoryError>> saveCustomer(Customer customer) async => result;

  @override
  Future<ResultStatus<bool, RepositoryError>> updateCustomer(Customer customer) async => result;
}

PersonRegistrationFormData _form(PersonType type, String document) => PersonRegistrationFormData(
  personType: type,
  name: 'Maria Silva',
  document: document,
  email: 'maria@example.com',
  phone: '11999999999',
  street: 'Rua A',
  zipCode: '01001000',
  neighborhood: 'Centro',
  city: 'Sao Paulo',
  state: 'SP',
);

Future<PersonState> _submit(
  _FakeCustomerRepository customers,
  _FakeCompanyRepository companies,
  PersonRegistrationFormData data,
) async {
  final bloc = PersonBloc(customers, companies)..add(PersonSubmit(data));
  final state = await bloc.stream.firstWhere((s) => s is! PersonLoading);
  await bloc.close();
  return state;
}

Future<S> _last<S>(BlocBase<S> cubit, Future<void> Function() action) async {
  await action();
  final state = cubit.state;
  await cubit.close();
  return state;
}

void main() {
  final l10n = testL10n();

  group('PersonBloc', () {
    late _FakeCustomerRepository customers;
    late _FakeCompanyRepository companies;

    setUp(() {
      customers = _FakeCustomerRepository();
      companies = _FakeCompanyRepository();
    });

    test('CPF sem 11 dígitos', () async {
      final state = await _submit(customers, companies, _form(PersonType.individual, '123'));
      expect(
        state,
        isA<PersonFailure>().having((s) => s.reason, 'reason', PersonFailureReason.invalidCpf),
      );
      expect(
        (state as PersonFailure).reason.message(l10n, state.error),
        'CPF deve conter 11 dígitos',
      );
    });

    test('CNPJ sem 14 dígitos', () async {
      final state = await _submit(customers, companies, _form(PersonType.company, '123'));
      final failure = state as PersonFailure;
      expect(failure.reason, PersonFailureReason.invalidCnpj);
      expect(failure.reason.message(l10n, failure.error), 'CNPJ deve conter 14 dígitos');
    });

    test('cliente não salvo', () async {
      customers.result = ResultSuccess(false);
      final state = await _submit(
        customers,
        companies,
        _form(PersonType.individual, '12345678901'),
      );
      final failure = state as PersonFailure;
      expect(failure.reason, PersonFailureReason.saveCustomerFailed);
      expect(failure.reason.message(l10n, failure.error), 'Erro ao salvar cliente.');
    });

    test('empresa não salva', () async {
      companies.result = ResultSuccess(false);
      final state = await _submit(
        customers,
        companies,
        _form(PersonType.company, '12345678000190'),
      );
      final failure = state as PersonFailure;
      expect(failure.reason, PersonFailureReason.saveCompanyFailed);
      expect(failure.reason.message(l10n, failure.error), 'Erro ao salvar empresa.');
    });

    test('erro do repositório vai para error', () async {
      customers.result = ResultError(const NotFound(RepositoryEntity.customer, key: '7'));
      final state = await _submit(
        customers,
        companies,
        _form(PersonType.individual, '12345678901'),
      );
      final failure = state as PersonFailure;
      expect(failure.reason, PersonFailureReason.repository);
      expect(failure.error, const NotFound(RepositoryEntity.customer, key: '7'));
      expect(failure.reason.message(l10n, failure.error), 'Cliente 7 não encontrado');
    });

    test('sucesso', () async {
      final state = await _submit(
        customers,
        companies,
        _form(PersonType.company, '12345678000190'),
      );
      expect(state, isA<PersonSuccess>());
    });
  });

  group('CompanyEditCubit', () {
    late _FakeCompanyRepository repo;
    setUp(() => repo = _FakeCompanyRepository());

    test('exclusão com sucesso', () async {
      final cubit = CompanyEditCubit(repo);
      expect(await _last(cubit, () => cubit.deleteCompany(1)), isA<CompanyEditDeleted>());
    });

    test('exclusão recusada', () async {
      repo.result = ResultSuccess(false);
      final cubit = CompanyEditCubit(repo);
      final state = await _last(cubit, () => cubit.deleteCompany(1));
      final error = state as CompanyEditError;
      expect(error.failure, CompanyEditFailure.deleteFailed);
      expect(
        error.failure.message(l10n, error.error),
        'Não foi possível excluir a pessoa jurídica.',
      );
    });

    test('atualização com sucesso', () async {
      final cubit = CompanyEditCubit(repo);
      expect(
        await _last(cubit, () => cubit.updateCompany(_FakeCompany())),
        isA<CompanyEditSaved>(),
      );
    });

    test('atualização recusada', () async {
      repo.result = ResultSuccess(false);
      final cubit = CompanyEditCubit(repo);
      final error =
          await _last(cubit, () => cubit.updateCompany(_FakeCompany())) as CompanyEditError;
      expect(error.failure, CompanyEditFailure.updateFailed);
      expect(
        error.failure.message(l10n, error.error),
        'Não foi possível atualizar a pessoa jurídica.',
      );
    });

    test('erro do repositório vai para error e aparece traduzido', () async {
      repo.result = ResultError(const AlreadyExists(RepositoryEntity.company, key: '123'));
      final cubit = CompanyEditCubit(repo);
      final error =
          await _last(cubit, () => cubit.updateCompany(_FakeCompany())) as CompanyEditError;
      expect(error.failure, CompanyEditFailure.repository);
      expect(error.error, const AlreadyExists(RepositoryEntity.company, key: '123'));
      expect(error.failure.message(l10n, error.error), 'Já existe uma empresa com o CNPJ 123');
    });

    test('textos de sucesso', () {
      expect(l10n.companyDeleteSuccess, 'Pessoa jurídica excluída com sucesso.');
      expect(l10n.companyUpdateSuccess, 'Pessoa jurídica atualizada com sucesso.');
      expect(testL10n(const Locale('en')).companyUpdateSuccess, 'Company updated successfully.');
    });
  });

  group('CustomerEditCubit', () {
    late _FakeCustomerRepository repo;
    setUp(() => repo = _FakeCustomerRepository());

    test('exclusão com sucesso', () async {
      final cubit = CustomerEditCubit(repo);
      expect(await _last(cubit, () => cubit.deleteCustomer(1)), isA<CustomerEditDeleted>());
    });

    test('exclusão recusada', () async {
      repo.result = ResultSuccess(false);
      final cubit = CustomerEditCubit(repo);
      final error = await _last(cubit, () => cubit.deleteCustomer(1)) as CustomerEditError;
      expect(error.failure, CustomerEditFailure.deleteFailed);
      expect(error.failure.message(l10n, error.error), 'Não foi possível excluir a pessoa física.');
    });

    test('atualização com sucesso', () async {
      final cubit = CustomerEditCubit(repo);
      expect(
        await _last(cubit, () => cubit.updateCustomer(_FakeCustomer())),
        isA<CustomerEditSaved>(),
      );
    });

    test('atualização recusada', () async {
      repo.result = ResultSuccess(false);
      final cubit = CustomerEditCubit(repo);
      final error =
          await _last(cubit, () => cubit.updateCustomer(_FakeCustomer())) as CustomerEditError;
      expect(error.failure, CustomerEditFailure.updateFailed);
      expect(
        error.failure.message(l10n, error.error),
        'Não foi possível atualizar a pessoa física.',
      );
    });

    test('erro do repositório vai para error e aparece traduzido', () async {
      repo.result = ResultError(const NotFound(RepositoryEntity.customer, key: '1'));
      final cubit = CustomerEditCubit(repo);
      final error = await _last(cubit, () => cubit.deleteCustomer(1)) as CustomerEditError;
      expect(error.failure, CustomerEditFailure.repository);
      expect(error.failure.message(l10n, error.error), 'Cliente 1 não encontrado');
    });

    test('textos de sucesso', () {
      expect(l10n.customerDeleteSuccess, 'Pessoa física excluída com sucesso.');
      expect(l10n.customerUpdateSuccess, 'Pessoa física atualizada com sucesso.');
    });
  });
}
