import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:system_loja/data/converter/price_configuration_codec.dart';
import 'package:system_loja/data/database/system_database.dart';
import 'package:system_loja/data/entry/system_configuration_entry.dart';
import 'package:system_loja/data/entry/system_user_data_entry.dart';

/// Tabela Drift de configuração do sistema no [SystemDatabase].
///
/// {@category persistencia}
/// {@subCategory Sistema}
///
/// A linha usa [SystemConfigurationEntry]; JSON nas colunas texto é só
/// codec interno, não persistência paralela.
@UseRowClass(SystemConfigurationEntry)
class SystemRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  BoolColumn get isAutoCleanEnabled => boolean().withDefault(const Constant(false))();
  BoolColumn get isMultiUserEnabled => boolean().withDefault(const Constant(false))();
  BoolColumn get isPasswordRequired => boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastUpdatedDate => dateTime()();
  IntColumn get lockTimeoutMinutes => integer().withDefault(const Constant(15))();
  IntColumn get logRetentionDays => integer().withDefault(const Constant(90))();
  TextColumn get priceConfiguration => text().map(PriceConfigurationCodec.driftConverter)();
  DateTimeColumn get registrationDate => dateTime()();
  TextColumn get systemUserData => text().map(const SystemUserDataConverter())();
}

/// Codec Drift de [SystemUserDataEntry] em coluna texto JSON.
///
/// {@category persistencia}
/// {@subCategory Sistema}
class SystemUserDataConverter extends TypeConverter<SystemUserDataEntry, String> {
  const SystemUserDataConverter();

  @override
  SystemUserDataEntry fromSql(String fromDb) => SystemUserDataEntry.fromJson(jsonDecode(fromDb));

  @override
  String toSql(SystemUserDataEntry value) => jsonEncode(value.toJson());
}
