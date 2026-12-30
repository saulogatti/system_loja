// GENERATED CODE - DO NOT MODIFY BY HAND

// dart format width=100
// coverage:ignore-file
// ignore_for_file: cast_nullable_to_non_nullable, unnecessary_null_checks, unused_element, unnecessary_lambdas, inference_failure_on_collection_literal

part of 'user_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserEntry _$UserEntryFromJson(Map<String, dynamic> json) => UserEntry(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  passwordHash: json['passwordHash'] as String,
  registrationDate: DateTime.parse(json['registrationDate'] as String),
  email: json['email'] as String?,
  permission: (json['permission'] as num?)?.toInt() ?? 0,
  lastUpdatedDate: json['lastUpdatedDate'] == null
      ? null
      : DateTime.parse(json['lastUpdatedDate'] as String),
);

Map<String, dynamic> _$UserEntryToJson(UserEntry instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'passwordHash': instance.passwordHash,
  'permission': instance.permission,
  'registrationDate': instance.registrationDate.toIso8601String(),
  'lastUpdatedDate': instance.lastUpdatedDate?.toIso8601String(),
};
