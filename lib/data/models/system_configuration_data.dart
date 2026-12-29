import 'package:json_annotation/json_annotation.dart';
import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/core/models/system_config/system_user_data.dart';
import 'package:system_loja/data/converter/price_configuration_codec.dart';
import 'package:system_loja/data/database/table/system/system_records.dart';
import 'package:system_loja/data/entry/system_user_data_entry.dart';

part 'system_configuration_data.g.dart';

/// DTO JSON de [SystemConfiguration] para import/export e cache de arquivo.
///
/// {@category dados}
/// {@subCategory Sistema}
///
/// Persistência principal é Drift em [SystemRecords].
@JsonSerializable(explicitToJson: true)
class SystemConfigurationData {
  SystemConfigurationData({
    required this.id,
    required this.registrationDate,
    required this.lastUpdatedDate,
    required this.priceConfiguration,
    required this.productCategories,
    required this.systemUserData,
    this.isAutoCleanEnabled = false,
    this.logRetentionDays = 90,
    this.isPasswordRequired = false,
    this.lockTimeoutMinutes = 15,
    this.isMultiUserEnabled = false,
  });

  factory SystemConfigurationData.fromJson(Map<String, dynamic> json) =>
      _$SystemConfigurationDataFromJson(json);

  factory SystemConfigurationData.fromDomain(SystemConfiguration value) => SystemConfigurationData(
    id: value.id,
    registrationDate: value.registrationDate,
    lastUpdatedDate: value.lastUpdatedDate,
    priceConfiguration: value.priceConfiguration,
    productCategories: List<String>.from(value.productCategories),
    systemUserData: value.systemUserData,
    isAutoCleanEnabled: value.isAutoCleanEnabled,
    logRetentionDays: value.logRetentionDays,
    isPasswordRequired: value.isPasswordRequired,
    lockTimeoutMinutes: value.lockTimeoutMinutes,
    isMultiUserEnabled: value.isMultiUserEnabled,
  );
  final int id;
  final DateTime registrationDate;
  final DateTime lastUpdatedDate;

  @JsonKey(fromJson: PriceConfigurationCodec.fromJson, toJson: PriceConfigurationCodec.toJson)
  final PriceConfiguration priceConfiguration;

  @JsonKey(defaultValue: <String>[])
  final List<String> productCategories;

  @JsonKey(fromJson: _systemUserDataFromJson, toJson: _systemUserDataToJson, includeIfNull: false)
  final SystemUserData systemUserData;

  @JsonKey(defaultValue: false)
  final bool isAutoCleanEnabled;

  @JsonKey(defaultValue: 90)
  final int logRetentionDays;

  @JsonKey(defaultValue: false)
  final bool isPasswordRequired;

  @JsonKey(defaultValue: 15)
  final int lockTimeoutMinutes;

  @JsonKey(defaultValue: false)
  final bool isMultiUserEnabled;

  Map<String, dynamic> toJson() => _$SystemConfigurationDataToJson(this);

  /// Converte o DTO para o modelo de domínio [SystemConfiguration].
  SystemConfiguration toDomain() => SystemConfiguration(
    id: id,
    registrationDate: registrationDate,
    lastUpdatedDate: lastUpdatedDate,
    priceConfiguration: priceConfiguration,
    productCategories: List<String>.from(productCategories),
    systemUserData: systemUserData,
    isAutoCleanEnabled: isAutoCleanEnabled,
    logRetentionDays: logRetentionDays,
    isPasswordRequired: isPasswordRequired,
    lockTimeoutMinutes: lockTimeoutMinutes,
    isMultiUserEnabled: isMultiUserEnabled,
  );

  static SystemUserData _systemUserDataFromJson(Object? json) {
    if (json == null || json is! Map<String, dynamic>) {
      return SystemUserData.defaultObject();
    }
    return SystemUserDataEntry.fromJson(json).toDomain();
  }

  static Map<String, dynamic> _systemUserDataToJson(SystemUserData value) =>
      SystemUserDataEntry.fromSystemUserData(value).toJson();
}
