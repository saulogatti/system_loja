import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:system_loja/core/models/activity_log.dart';
import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/data/converter/price_configuration_codec.dart';
import 'package:system_loja/data/database/dao/log_dao.dart';
import 'package:system_loja/data/database/dao/system_dao.dart';
import 'package:system_loja/data/database/dao/users_dao.dart';
import 'package:system_loja/data/database/table/system/logs_records.dart';
import 'package:system_loja/data/database/table/system/system_records.dart';
import 'package:system_loja/data/database/table/system/users_records.dart';
import 'package:system_loja/data/entry/system_configuration_entry.dart';
import 'package:system_loja/data/entry/system_user_data_entry.dart';
import 'package:system_loja/data/entry/user_entry.dart';

part 'system_database.g.dart';

/// Banco SQLite de sistema, persistido com Drift.
///
/// {@category persistencia}
/// {@subCategory Sistema}
///
/// Tabelas de usuários ([UsersRecords]), logs ([LogsRecords]) e
/// configurações ([SystemRecords]). Aceita um [QueryExecutor] opcional
/// para testes em memória. JSON fica restrito a DTO, import/export e
/// cache de arquivo.
///
/// Exemplo de uso em testes:
/// ```dart
/// final db = SystemDatabase(executor: NativeDatabase.memory());
/// ```
@DriftDatabase(
  tables: [UsersRecords, LogsRecords, SystemRecords],
  daos: [UsersDao, LogDao, SystemDao],
)
class SystemDatabase extends _$SystemDatabase {
  /// Abre o banco de sistema ou usa [executor] (testes em memória).
  SystemDatabase({QueryExecutor? executor}) : super(executor ?? _openConnection());
  static const _nameBd = 'system_database';
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(systemRecords, systemRecords.isAutoCleanEnabled);
        await m.addColumn(systemRecords, systemRecords.isMultiUserEnabled);
        await m.addColumn(systemRecords, systemRecords.isPasswordRequired);
        await m.addColumn(systemRecords, systemRecords.lockTimeoutMinutes);
        await m.addColumn(systemRecords, systemRecords.logRetentionDays);
      }
    },
  );
  @override
  int get schemaVersion => 2;

  static QueryExecutor _openConnection() => driftDatabase(
    name: _nameBd,
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
    native: const DriftNativeOptions(databaseDirectory: getApplicationSupportDirectory),
  );
}
