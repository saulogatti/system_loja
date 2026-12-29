import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/models/address.dart';
import 'package:system_loja/core/models/customer.dart';
import 'package:system_loja/data/database/app_database.dart';
import 'package:system_loja/data/database/dao/customer_dao.dart';

import 'support/test_app_database.dart';

/// Tests for [CustomerDao] CRUD and unique CPF enforcement.
void main() {
  late AppDatabase database;
  late CustomerDao customerDao;

  setUp(() {
    database = AppDatabase(
      applicationSupportDirectory: testApplicationSupportDirectory,
      tempDirectoryPath: testSqliteTempDirectoryPath,
    );
    customerDao = database.customerDao;
  });

  tearDown(() async {
    await database.close();
  });

  Customer customer({
    required String name,
    required String cpf,
    String? email,
    String? phone,
    Address? address,
    int? id,
  }) => Customer(id: id, name: name, cpf: cpf, email: email, phone: phone, address: address);

  group('CustomerDao', () {
    group('addCustomer', () {
      test('insert customer returns a valid ID', () async {
        final id = await customerDao.addCustomer(
          customer(
            name: 'João Silva',
            cpf: '12345678900',
            email: 'joao@email.com',
            phone: '11999999999',
            address: const Address(street: 'Rua Teste, 123'),
          ),
        );

        expect(id, greaterThan(0));

        final inserted = await customerDao.getById(id);
        expect(inserted, isNotNull);
        expect(inserted!.name, 'João Silva');
        expect(inserted.cpf, '12345678900');
        expect(inserted.email, 'joao@email.com');
        expect(inserted.phone, '11999999999');
        expect(inserted.address.street, 'Rua Teste, 123');
      });

      test('insert customer with a duplicate CPF throws', () async {
        await customerDao.addCustomer(customer(name: 'João Silva', cpf: '12345678900'));

        expect(
          () => customerDao.addCustomer(customer(name: 'Maria Santos', cpf: '12345678900')),
          throwsA(
            isA<Exception>().having(
              (error) => error.toString(),
              'message',
              contains('UNIQUE constraint failed: customer_records.cpf'),
            ),
          ),
        );
      });
    });

    group('getByCpf', () {
      test('get customer by CPF returns the stored customer', () async {
        await customerDao.addCustomer(customer(name: 'João Silva', cpf: '12345678900'));

        final found = await customerDao.getByCpf('12345678900');

        expect(found, isNotNull);
        expect(found!.name, 'João Silva');
        expect(found.cpf, '12345678900');
      });

      test('get customer by missing CPF returns null', () async {
        final found = await customerDao.getByCpf('00000000000');

        expect(found, isNull);
      });
    });

    group('updateCustomer', () {
      test('update customer persists the new field values', () async {
        final id = await customerDao.addCustomer(
          customer(
            name: 'João Silva',
            cpf: '12345678900',
            email: 'joao@email.com',
            phone: '11999999999',
            address: const Address(street: 'Rua Teste, 123'),
          ),
        );

        final success = await customerDao.updateCustomer(
          customer(
            id: id,
            name: 'João Silva Santos',
            cpf: '12345678900',
            email: 'joao.santos@email.com',
            phone: '11777777777',
            address: const Address(street: 'Rua Nova, 789'),
          ),
        );

        expect(success, isTrue);

        final updated = await customerDao.getById(id);
        expect(updated, isNotNull);
        expect(updated!.name, 'João Silva Santos');
        expect(updated.email, 'joao.santos@email.com');
        expect(updated.phone, '11777777777');
        expect(updated.address.street, 'Rua Nova, 789');
      });
    });

    group('deleteCustomer', () {
      test('delete customer removes the stored row', () async {
        final id = await customerDao.addCustomer(customer(name: 'João Silva', cpf: '12345678900'));

        final rows = await customerDao.deleteCustomer(id);

        expect(rows, 1);
        expect(await customerDao.getById(id), isNull);
        expect(await customerDao.getByCpf('12345678900'), isNull);
      });
    });

    group('getAll', () {
      test('list all customers returns an empty list when none exist', () async {
        final customers = await customerDao.getAll();

        expect(customers, isEmpty);
      });

      test('list all customers returns every stored customer', () async {
        await customerDao.addCustomer(customer(name: 'Ana Costa', cpf: '11111111111'));
        await customerDao.addCustomer(customer(name: 'Bruno Lima', cpf: '22222222222'));

        final customers = await customerDao.getAll();

        expect(customers, hasLength(2));
        expect(customers.map((item) => item.cpf), containsAll(['11111111111', '22222222222']));
        expect(customers.map((item) => item.name), containsAll(['Ana Costa', 'Bruno Lima']));
      });
    });
  });
}
