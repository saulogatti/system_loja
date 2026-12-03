// GENERATED CODE - DO NOT MODIFY BY HAND

// coverage:ignore-file
// ignore_for_file: cast_nullable_to_non_nullable, unnecessary_null_checks, unused_element, unnecessary_lambdas, inference_failure_on_collection_literal

part of 'app_settings_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppSettingsEntry _$AppSettingsEntryFromJson(Map<String, dynamic> json) =>
    AppSettingsEntry(
      notificacoesAtivadas: json['notificacoesAtivadas'] as bool? ?? true,
      notificarVendas: json['notificarVendas'] as bool? ?? true,
      notificarEstoqueBaixo: json['notificarEstoqueBaixo'] as bool? ?? true,
      limiteEstoqueBaixo: (json['limiteEstoqueBaixo'] as num?)?.toInt() ?? 10,
      corPrimaria:
          $enumDecodeNullable(
            _$EnumColorAppThemeSettingsEnumMap,
            json['corPrimaria'],
          ) ??
          EnumColorAppThemeSettings.azul,
      temaEscuro: json['temaEscuro'] as bool? ?? false,
      backupAutomatico: json['backupAutomatico'] as bool? ?? false,
      frequenciaBackup: json['frequenciaBackup'] as String? ?? 'semanal',
      localBackup: json['localBackup'] as String? ?? '',
      idioma:
          $enumDecodeNullable(
            _$AppLanguageEnumMap,
            json['idioma'],
            unknownValue: AppLanguage.system,
          ) ??
          AppLanguage.system,
    );

Map<String, dynamic> _$AppSettingsEntryToJson(AppSettingsEntry instance) =>
    <String, dynamic>{
      'notificacoesAtivadas': instance.notificacoesAtivadas,
      'notificarVendas': instance.notificarVendas,
      'notificarEstoqueBaixo': instance.notificarEstoqueBaixo,
      'limiteEstoqueBaixo': instance.limiteEstoqueBaixo,
      'corPrimaria': _$EnumColorAppThemeSettingsEnumMap[instance.corPrimaria]!,
      'temaEscuro': instance.temaEscuro,
      'backupAutomatico': instance.backupAutomatico,
      'frequenciaBackup': instance.frequenciaBackup,
      'localBackup': instance.localBackup,
      'idioma': _$AppLanguageEnumMap[instance.idioma]!,
    };

const _$EnumColorAppThemeSettingsEnumMap = {
  EnumColorAppThemeSettings.azul: 'azul',
  EnumColorAppThemeSettings.verde: 'verde',
  EnumColorAppThemeSettings.laranka: 'laranka',
  EnumColorAppThemeSettings.roxo: 'roxo',
  EnumColorAppThemeSettings.vermelho: 'vermelho',
  EnumColorAppThemeSettings.rosa: 'rosa',
  EnumColorAppThemeSettings.ciano: 'ciano',
  EnumColorAppThemeSettings.indigo: 'indigo',
};

const _$AppLanguageEnumMap = {
  AppLanguage.system: 'system',
  AppLanguage.portuguese: 'portuguese',
  AppLanguage.english: 'english',
};
