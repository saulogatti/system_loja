// GENERATED CODE - DO NOT MODIFY BY HAND

// dart format width=100
// coverage:ignore-file
// ignore_for_file: cast_nullable_to_non_nullable, unnecessary_null_checks, unused_element, unnecessary_lambdas, inference_failure_on_collection_literal

part of 'system_configuration_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SystemConfigurationData _$SystemConfigurationDataFromJson(Map<String, dynamic> json) =>
    SystemConfigurationData(
      id: (json['id'] as num).toInt(),
      registrationDate: DateTime.parse(json['registrationDate'] as String),
      lastUpdatedDate: DateTime.parse(json['lastUpdatedDate'] as String),
      priceConfiguration: PriceConfigurationCodec.fromJson(json['priceConfiguration']),
      productCategories:
          (json['productCategories'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      systemUserData: SystemConfigurationData._systemUserDataFromJson(json['systemUserData']),
      isAutoCleanEnabled: json['isAutoCleanEnabled'] as bool? ?? false,
      logRetentionDays: (json['logRetentionDays'] as num?)?.toInt() ?? 90,
      isPasswordRequired: json['isPasswordRequired'] as bool? ?? false,
      lockTimeoutMinutes: (json['lockTimeoutMinutes'] as num?)?.toInt() ?? 15,
      isMultiUserEnabled: json['isMultiUserEnabled'] as bool? ?? false,
    );

Map<String, dynamic> _$SystemConfigurationDataToJson(SystemConfigurationData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'registrationDate': instance.registrationDate.toIso8601String(),
      'lastUpdatedDate': instance.lastUpdatedDate.toIso8601String(),
      'priceConfiguration': PriceConfigurationCodec.toJson(instance.priceConfiguration),
      'productCategories': instance.productCategories,
      'systemUserData': SystemConfigurationData._systemUserDataToJson(instance.systemUserData),
      'isAutoCleanEnabled': instance.isAutoCleanEnabled,
      'logRetentionDays': instance.logRetentionDays,
      'isPasswordRequired': instance.isPasswordRequired,
      'lockTimeoutMinutes': instance.lockTimeoutMinutes,
      'isMultiUserEnabled': instance.isMultiUserEnabled,
    };
