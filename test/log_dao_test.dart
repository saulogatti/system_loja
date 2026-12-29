import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/models/activity_log.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/database/dao/log_dao.dart';
import 'package:system_loja/data/database/system_database.dart';
import 'package:system_loja/domain/repository/system/log_repository.dart';

/// Tests for [LogDao] and [LogRepository] against an in-memory [SystemDatabase].
void main() {
  late SystemDatabase database;
  late LogDao logDao;
  late LogRepository logRepository;

  setUp(() {
    database = SystemDatabase(executor: NativeDatabase.memory());
    logDao = database.logDao;
    logRepository = LogRepository(logDao: logDao);
  });

  tearDown(() async {
    await database.close();
  });

  ActivityLog log({
    required ActionType actionType,
    required String entity,
    required int userId,
    required String userName,
    DateTime? timestamp,
    String details = '',
  }) => ActivityLog(
    actionType: actionType,
    entity: entity,
    userId: userId,
    userName: userName,
    timestamp: timestamp,
    details: details,
  );

  Future<void> seedLogs() async {
    await logDao.save(
      log(
        actionType: ActionType.criar,
        entity: 'Customer',
        userId: 1,
        userName: 'Admin',
        timestamp: DateTime.utc(2026, 3, 10, 10),
        details: 'Customer 1 created',
      ),
    );
    await logDao.save(
      log(
        actionType: ActionType.atualizar,
        entity: 'Customer',
        userId: 1,
        userName: 'Admin',
        timestamp: DateTime.utc(2026, 3, 11, 11),
        details: 'Customer 1 updated',
      ),
    );
    await logDao.save(
      log(
        actionType: ActionType.criar,
        entity: 'Product',
        userId: 2,
        userName: 'Maria',
        timestamp: DateTime.utc(2026, 3, 12, 12),
        details: 'Product 5 created',
      ),
    );
    await logDao.save(
      log(
        actionType: ActionType.deletar,
        entity: 'Invoice',
        userId: 1,
        userName: 'Admin',
        timestamp: DateTime.utc(2026, 3, 13, 13),
        details: 'Invoice 10 deleted',
      ),
    );
  }

  List<T> successList<T>(ResultStatus<List<T>, RepositoryError> result) {
    expect(result.isSuccessful, isTrue, reason: result.hasError ? '${result.asError}' : null);
    return result.asSuccess;
  }

  group('LogDao', () {
    test('save log returns a generated ID and load restores the fields', () async {
      final timestamp = DateTime.utc(2026, 3, 10, 10);
      final id = await logDao.save(
        log(
          actionType: ActionType.criar,
          entity: 'Customer',
          userId: 1,
          userName: 'João Silva',
          timestamp: timestamp,
          details: 'Customer created',
        ),
      );

      expect(id, greaterThan(0));

      final stored = await logDao.load(id);
      expect(stored, isNotNull);
      expect(stored!.actionType, ActionType.criar);
      expect(stored.entity, 'Customer');
      expect(stored.userId, 1);
      expect(stored.userName, 'João Silva');
      expect(stored.details, 'Customer created');
      expect(stored.timestamp.toUtc(), timestamp);
    });

    test('list all logs returns newest first', () async {
      await seedLogs();

      final logs = await logDao.getAll();

      expect(logs, hasLength(4));
      expect(logs.first.entity, 'Invoice');
      expect(logs.last.entity, 'Customer');
      expect(logs.last.actionType, ActionType.criar);
    });

    test('filter logs by user returns only that user', () async {
      await seedLogs();

      final adminLogs = await logDao.getWithUserId(1);
      final mariaLogs = await logDao.getWithUserId(2);

      expect(adminLogs, hasLength(3));
      expect(mariaLogs, hasLength(1));
      expect(mariaLogs.first.userName, 'Maria');
    });

    test('filter logs by entity returns only that entity', () async {
      await seedLogs();

      expect(await logDao.getWithFilter('Customer'), hasLength(2));
      expect(await logDao.getWithFilter('Product'), hasLength(1));
      expect(await logDao.getWithFilter('Invoice'), hasLength(1));
    });

    test('filter logs by action returns only that action', () async {
      await seedLogs();

      expect(await logDao.getWithAction(ActionType.criar), hasLength(2));
      expect(await logDao.getWithAction(ActionType.atualizar), hasLength(1));
      expect(await logDao.getWithAction(ActionType.deletar), hasLength(1));
    });

    test('filter logs by period includes the inclusive bounds', () async {
      await seedLogs();

      final inRange = await logDao.getInDate(
        DateTime.utc(2026, 3, 11),
        DateTime.utc(2026, 3, 12, 12),
      );
      final empty = await logDao.getInDate(DateTime.utc(2026, 3), DateTime.utc(2026, 3, 2));

      expect(inRange, hasLength(2));
      expect(empty, isEmpty);
    });

    test('purge logs before a cutoff removes only older rows', () async {
      await logDao.save(
        log(
          actionType: ActionType.criar,
          entity: 'Customer',
          userId: 1,
          userName: 'Admin',
          timestamp: DateTime.utc(2026),
        ),
      );
      await logDao.save(
        log(
          actionType: ActionType.criar,
          entity: 'Product',
          userId: 1,
          userName: 'Admin',
          timestamp: DateTime.utc(2026, 3, 15),
        ),
      );

      final removed = await logDao.deleteLogsBefore(DateTime.utc(2026, 3));
      final remaining = await logDao.getAll();

      expect(removed, isTrue);
      expect(remaining, hasLength(1));
      expect(remaining.first.entity, 'Product');
    });
  });

  group('LogRepository', () {
    test('save and list logs through the repository', () async {
      final saveResult = await logRepository.saveActivityLog(
        log(
          actionType: ActionType.criar,
          entity: 'Customer',
          userId: 1,
          userName: 'Admin',
          details: 'Saved through repository',
        ),
      );
      expect(saveResult.isSuccessful, isTrue);

      final createResult = await logRepository.createAndLogEntry(
        logActionType: ActionType.atualizar,
        entityName: 'Product',
        userId: 2,
        username: 'Maria',
        logDetails: 'Product updated',
      );
      expect(createResult.isSuccessful, isTrue);

      final logs = successList(await logRepository.fetchAllLogs());
      expect(logs, hasLength(2));
      expect(logs.map((item) => item.entity), containsAll(['Customer', 'Product']));
    });

    test('repository filters logs by user, entity, action, and period', () async {
      await seedLogs();

      expect(successList(await logRepository.fetchLogsByUser(1)), hasLength(3));
      expect(successList(await logRepository.fetchLogsByEntity('Product')), hasLength(1));
      expect(
        successList(await logRepository.fetchLogsByActionType(ActionType.deletar)),
        hasLength(1),
      );
      expect(
        successList(
          await logRepository.fetchLogsByPeriod(
            DateTime.utc(2026, 3, 10),
            DateTime.utc(2026, 3, 11, 23, 59),
          ),
        ),
        hasLength(2),
      );
    });

    test('clearOldLogs removes logs older than the cutoff', () async {
      await logDao.save(
        log(
          actionType: ActionType.criar,
          entity: 'Customer',
          userId: 1,
          userName: 'Admin',
          timestamp: DateTime.utc(2026),
        ),
      );
      await logDao.save(
        log(
          actionType: ActionType.criar,
          entity: 'Product',
          userId: 1,
          userName: 'Admin',
          timestamp: DateTime.utc(2026, 3, 15),
        ),
      );

      final result = await logRepository.clearOldLogs(DateTime.utc(2026, 3));
      expect(result.isSuccessful, isTrue);
      expect(result.asSuccess, isTrue);

      final remaining = successList(await logRepository.fetchAllLogs());
      expect(remaining, hasLength(1));
      expect(remaining.first.entity, 'Product');
    });
  });
}
