import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/interface/i_log_repository.dart';
import 'package:system_loja/core/models/company.dart';
import 'package:system_loja/core/models/customer.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/database/dao/company_dao.dart';
import 'package:system_loja/data/database/dao/customer_dao.dart';
import 'package:system_loja/domain/repository/company_repository.dart';
import 'package:system_loja/domain/repository/customer_repository.dart';

class _FakeLog extends Fake implements ILogRepository {}

class _FakeCustomer extends Fake implements Customer {
  @override
  int get id => 5;
}

class _FakeCompany extends Fake implements Company {
  _FakeCompany(this.id);

  @override
  final int id;

  @override
  String get cnpj => '12345678000190';
}

class _FakeCustomerDao extends Fake implements CustomerDao {
  Customer? existing;
  bool throws = false;

  @override
  Future<Customer?> getById(int id) async {
    if (throws) {
      throw StateError('boom');
    }
    return existing;
  }
}

class _FakeCompanyDao extends Fake implements CompanyDao {
  Company? byId;
  Company? byCnpj;
  bool throws = false;

  @override
  Future<Company?> getById(int id) async {
    if (throws) {
      throw StateError('boom');
    }
    return byId;
  }

  @override
  Future<Company?> getByCnpj(String cnpj) async => byCnpj;
}

RepositoryError _error<T>(ResultStatus<T, RepositoryError> result) =>
    (result as ResultError<T, RepositoryError>).resultError;

void main() {
  group('CustomerRepository', () {
    late _FakeCustomerDao dao;
    late CustomerRepository repository;

    setUp(() {
      dao = _FakeCustomerDao();
      repository = CustomerRepository(logRepository: _FakeLog(), customerDao: dao);
    });

    test('deleteClient sem cliente devolve NotFound', () async {
      final result = await repository.deleteClient(9);
      expect(_error(result), const NotFound(RepositoryEntity.customer, key: '9'));
    });

    test('updateClient sem cliente devolve NotFound', () async {
      final result = await repository.updateCustomer(_FakeCustomer());
      expect(_error(result), const NotFound(RepositoryEntity.customer, key: '5'));
    });

    test('falha do DAO devolve OperationFailed', () async {
      dao.throws = true;
      final result = await repository.deleteClient(9);
      expect(
        _error(result),
        const OperationFailed(RepositoryOperation.delete, entity: RepositoryEntity.customer),
      );
    });
  });

  group('CompanyRepository', () {
    late _FakeCompanyDao dao;
    late CompanyRepository repository;

    setUp(() {
      dao = _FakeCompanyDao();
      repository = CompanyRepository(logRepository: _FakeLog(), companyDao: dao);
    });

    test('deleteCompany sem empresa devolve NotFound', () async {
      final result = await repository.deleteCompany(3);
      expect(_error(result), const NotFound(RepositoryEntity.company, key: '3'));
    });

    test('saveCompany com CNPJ repetido devolve AlreadyExists', () async {
      dao.byCnpj = _FakeCompany(1);
      final result = await repository.saveCompany(_FakeCompany(2));
      expect(_error(result), const AlreadyExists(RepositoryEntity.company, key: '12345678000190'));
    });

    test('updateCompany com CNPJ de outra empresa devolve AlreadyExists', () async {
      dao
        ..byId = _FakeCompany(2)
        ..byCnpj = _FakeCompany(1);
      final result = await repository.updateCompany(_FakeCompany(2));
      expect(_error(result), const AlreadyExists(RepositoryEntity.company, key: '12345678000190'));
    });

    test('updateCompany sem empresa devolve NotFound', () async {
      final result = await repository.updateCompany(_FakeCompany(2));
      expect(_error(result), const NotFound(RepositoryEntity.company, key: '2'));
    });

    test('falha do DAO devolve OperationFailed', () async {
      dao.throws = true;
      final result = await repository.deleteCompany(3);
      expect(
        _error(result),
        const OperationFailed(RepositoryOperation.delete, entity: RepositoryEntity.company),
      );
    });
  });
}
