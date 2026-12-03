import 'package:json_annotation/json_annotation.dart';
import 'package:system_loja/core/settings/app_language.dart';
import 'package:system_loja/core/settings/app_settings.dart';
import 'package:system_loja/core/settings/enum_color_app_theme_settings.dart';

part 'app_settings_entry.g.dart';

/// DTO JSON de [AppSettings], sem herdar o modelo de domínio.
///
/// {@category dados}
/// {@subCategory Sistema}
///
/// Persistência de preferências em arquivo/cache. O banco Drift continua
/// sendo a persistência principal da loja.
@JsonSerializable()
class AppSettingsEntry {
  const AppSettingsEntry({
    this.notificacoesAtivadas = true,
    this.notificarVendas = true,
    this.notificarEstoqueBaixo = true,
    this.limiteEstoqueBaixo = 10,
    this.corPrimaria = EnumColorAppThemeSettings.azul,
    this.temaEscuro = false,
    this.backupAutomatico = false,
    this.frequenciaBackup = 'semanal',
    this.localBackup = '',
    this.idioma = AppLanguage.system,
  });

  factory AppSettingsEntry.fromAppSettings(AppSettings configuracao) => AppSettingsEntry(
    notificacoesAtivadas: configuracao.notificacoesAtivadas,
    notificarVendas: configuracao.notificarVendas,
    notificarEstoqueBaixo: configuracao.notificarEstoqueBaixo,
    limiteEstoqueBaixo: configuracao.limiteEstoqueBaixo,
    corPrimaria: configuracao.corPrimaria,
    temaEscuro: configuracao.temaEscuro,
    backupAutomatico: configuracao.backupAutomatico,
    frequenciaBackup: configuracao.frequenciaBackup,
    localBackup: configuracao.localBackup,
    idioma: configuracao.idioma,
  );

  factory AppSettingsEntry.fromJson(Map<String, dynamic> json) => _$AppSettingsEntryFromJson(json);
  final bool notificacoesAtivadas;
  final bool notificarVendas;
  final bool notificarEstoqueBaixo;
  final int limiteEstoqueBaixo;
  final EnumColorAppThemeSettings corPrimaria;
  final bool temaEscuro;
  final bool backupAutomatico;
  final String frequenciaBackup;
  final String localBackup;

  /// Idioma do app; valor ausente ou desconhecido no JSON vira [AppLanguage.system].
  @JsonKey(unknownEnumValue: AppLanguage.system)
  final AppLanguage idioma;

  /// Converte o DTO para o modelo de domínio [AppSettings].
  AppSettings toAppSettings() => AppSettings(
    notificacoesAtivadas: notificacoesAtivadas,
    notificarVendas: notificarVendas,
    notificarEstoqueBaixo: notificarEstoqueBaixo,
    limiteEstoqueBaixo: limiteEstoqueBaixo,
    corPrimaria: corPrimaria,
    temaEscuro: temaEscuro,
    backupAutomatico: backupAutomatico,
    frequenciaBackup: frequenciaBackup,
    localBackup: localBackup,
    idioma: idioma,
  );

  Map<String, dynamic> toJson() => _$AppSettingsEntryToJson(this);
}
