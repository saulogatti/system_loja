import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/data/entry/system_user_data_entry.dart';

/// Linha Drift / agregado persistido da configuração do sistema.
///
/// {@category dados}
/// {@subCategory Sistema}
///
/// Não herda [SystemConfiguration]. JSON nas colunas é codec interno;
/// persistência principal é Drift.
class SystemConfigurationEntry {
  SystemConfigurationEntry({
    required this.id,
    required this.priceConfiguration,
    required this.systemUserData,
    required this.registrationDate,
    required this.lastUpdatedDate,
    this.isAutoCleanEnabled = false,
    this.logRetentionDays = 90,
    this.isPasswordRequired = false,
    this.lockTimeoutMinutes = 15,
    this.isMultiUserEnabled = false,
  });

  factory SystemConfigurationEntry.fromSystemConfiguration(
    SystemConfiguration systemConfiguration,
  ) => SystemConfigurationEntry(
    id: systemConfiguration.id,
    priceConfiguration: systemConfiguration.priceConfiguration,
    systemUserData: SystemUserDataEntry.fromSystemUserData(systemConfiguration.systemUserData),
    registrationDate: systemConfiguration.registrationDate,
    lastUpdatedDate: systemConfiguration.lastUpdatedDate,
    isAutoCleanEnabled: systemConfiguration.isAutoCleanEnabled,
    logRetentionDays: systemConfiguration.logRetentionDays,
    isPasswordRequired: systemConfiguration.isPasswordRequired,
    lockTimeoutMinutes: systemConfiguration.lockTimeoutMinutes,
    isMultiUserEnabled: systemConfiguration.isMultiUserEnabled,
  );
  final int id;
  final DateTime registrationDate;
  final DateTime lastUpdatedDate;
  final PriceConfiguration priceConfiguration;
  final SystemUserDataEntry systemUserData;
  final bool isAutoCleanEnabled;
  final int logRetentionDays;
  final bool isPasswordRequired;
  final int lockTimeoutMinutes;
  final bool isMultiUserEnabled;

  /// Converte para domínio; categorias de produto não vêm da tabela `system_records`.
  SystemConfiguration toDomain() => SystemConfiguration(
    id: id,
    priceConfiguration: priceConfiguration,
    systemUserData: systemUserData.toDomain(),
    productCategories: [],
    registrationDate: registrationDate,
    lastUpdatedDate: lastUpdatedDate,
    isAutoCleanEnabled: isAutoCleanEnabled,
    logRetentionDays: logRetentionDays,
    isPasswordRequired: isPasswordRequired,
    lockTimeoutMinutes: lockTimeoutMinutes,
    isMultiUserEnabled: isMultiUserEnabled,
  );
}
