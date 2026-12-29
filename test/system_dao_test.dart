import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/data/database/dao/system_dao.dart';
import 'package:system_loja/data/database/system_database.dart';

void main() {
  late SystemDatabase database;
  late SystemDao systemDao;

  setUp(() {
    database = SystemDatabase(executor: NativeDatabase.memory());
    systemDao = database.systemDao;
  });

  tearDown(() async {
    await database.close();
  });

  SystemConfiguration savedConfiguration() => SystemConfiguration(
    priceConfiguration: PriceConfiguration.defaultConfiguration(),
    isAutoCleanEnabled: true,
    logRetentionDays: 30,
    isPasswordRequired: true,
    lockTimeoutMinutes: 45,
    isMultiUserEnabled: true,
  );

  void expectPersistedSecurityAndMaintenance(SystemConfiguration? loaded) {
    expect(loaded, isNotNull);
    expect(loaded!.isAutoCleanEnabled, isTrue);
    expect(loaded.logRetentionDays, 30);
    expect(loaded.isPasswordRequired, isTrue);
    expect(loaded.lockTimeoutMinutes, 45);
    expect(loaded.isMultiUserEnabled, isTrue);
  }

  test('save then reload returns security and maintenance fields', () async {
    await systemDao.saveSystemConfiguration(savedConfiguration());

    expectPersistedSecurityAndMaintenance(await systemDao.getSystemConfiguration());
  });

  test('update then reload returns the latest security and maintenance fields', () async {
    await systemDao.saveSystemConfiguration(SystemConfiguration());
    await systemDao.saveSystemConfiguration(savedConfiguration());

    expectPersistedSecurityAndMaintenance(await systemDao.getSystemConfiguration());
  });
}
