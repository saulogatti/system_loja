import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_configuration_repository.dart';
import 'package:system_loja/core/settings/app_settings.dart';
import 'package:system_loja/core/settings/enum_color_app_theme_settings.dart';
import 'package:system_loja/screens/configuracoes/bloc/settings_bloc.dart';
import 'package:system_loja/screens/configuracoes/bloc/settings_event.dart';
import 'package:system_loja/screens/configuracoes/bloc/settings_state.dart';
import 'package:system_loja/screens/configuracoes/configuracoes_messages.dart';
import 'package:system_loja/screens/configuracoes/widgets/secao_backup.dart';
import 'package:system_loja/screens/configuracoes/widgets/secao_notificacoes.dart';
import 'package:system_loja/screens/configuracoes/widgets/theme_settings.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/route/route_app.gr.dart';
import 'package:system_loja/screens/utils/domain_texts.dart';

/// Enum para frequência de backup
enum FrequenciaBackup {
  diario('diario'),
  semanal('semanal'),
  mensal('mensal');

  const FrequenciaBackup(this.value);
  final String value;

  /// Rótulo traduzido da frequência.
  String localizedLabel(AppLocalizations l10n) => switch (this) {
    FrequenciaBackup.diario => l10n.settingsBackupFrequencyDaily,
    FrequenciaBackup.semanal => l10n.settingsBackupFrequencyWeekly,
    FrequenciaBackup.mensal => l10n.settingsBackupFrequencyMonthly,
  };

  static FrequenciaBackup fromValue(String value) => FrequenciaBackup.values.firstWhere(
    (e) => e.value == value,
    orElse: () => FrequenciaBackup.diario,
  );
}

/// Tela de Configurações do Sistema.
///
/// {@category apresentacao}
/// {@subCategory Sistema}
///
/// Permite aos administradores ajustar preferências de notificação,
/// temas visuais, backup, limpeza de dados, segurança e tipo de banco.
/// Utiliza BLoC para gerenciamento de estado.
@RoutePage()
class SettingsScreen extends StatefulWidget implements AutoRouteWrapper {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();

  @override
  Widget wrappedRoute(BuildContext context) => BlocProvider<SettingsBloc>(
    create: (_) =>
        SettingsBloc(configurationRepository: appInjection.get<IConfigurationRepository>()),
    child: this,
  );
}

class _SettingsScreenState extends State<SettingsScreen> {
  AppSettings? _draftConfig;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;
    return Scaffold(
      persistentFooterDecoration: BoxDecoration(
        color: palette.surface,
        border: Border(top: BorderSide(color: palette.surfaceOutline)),
      ),
      persistentFooterButtons: [
        LumenButton.ghost(
          label: l10n.settingsRestoreData,
          onPressed: () => _resetToDefault(context),
        ),
        LumenButton.ghost(
          label: l10n.settingsSystemSettings,
          onPressed: () => _openSystemSettings(context),
        ),
        LumenButton.ghost(
          label: l10n.settingsUsers,
          onPressed: () => context.router.push(const UsuarioRoute()),
        ),
        LumenButton.ghost(
          label: l10n.issuerTitle,
          onPressed: () => context.router.push(const IssuerConfigRoute()),
        ),
      ],
      body: BlocConsumer<SettingsBloc, SettingsState>(
        listener: (context, state) {
          if (state is SettingsLoadedState) {
            _draftConfig = state.appSettings;
            final message = state.status.message(context.l10n);
            if (message != null) {
              showLumenSnackBar(context: context, message: message, tone: LumenStatusTone.success);
            }
          } else if (state is SettingsError) {
            showLumenSnackBar(
              context: context,
              message: state.message(context.l10n),
              tone: LumenStatusTone.danger,
            );
          }
        },

        builder: (context, state) {
          switch (state) {
            case SettingsError():
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error, size: 64, color: palette.danger),
                    const SizedBox(height: 16),
                    Text(state.message(l10n)),
                    const SizedBox(height: 16),
                    LumenButton(
                      onPressed: () => context.read<SettingsBloc>().add(const LoadSettingsEvent()),
                      label: l10n.actionRetry,
                    ),
                  ],
                ),
              );
            case SettingsLoadingState():
            case SettingsInitialState():
              return const Center(child: LumenCircularProgress());

            case SettingsLoadedState():
              final currentConfig = _draftConfig ?? state.appSettings;
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SecaoNotificacoes(config: currentConfig, onConfigChanged: _updateConfig),
                    const SizedBox(height: 24),
                    ThemeSettings(
                      config: currentConfig,
                      onConfigChanged: _updateConfig,
                      onOpenSeletorCor: () => _mostrarSeletorCor(context, currentConfig),
                    ),

                    const SizedBox(height: 24),
                    SecaoBackup(
                      config: currentConfig,
                      onConfigChanged: _updateConfig,
                      onRealizarBackup: () =>
                          context.read<SettingsBloc>().add(const BackupSettingsEvent()),
                      onSelecionarFrequencia: () =>
                          _selecionarFrequenciaBackup(context, currentConfig),
                    ),

                    const SizedBox(height: 32),
                    _buildBotaoSalvar(context, currentConfig),
                  ],
                ),
              );
          }
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    // Carrega as configurações iniciais ao iniciar a tela
    context.read<SettingsBloc>().add(const LoadSettingsEvent());
  }

  /// Botão de salvar configurações
  Widget _buildBotaoSalvar(BuildContext context, AppSettings config) => SizedBox(
    width: double.infinity,
    child: LumenButton(
      icon: Icons.save,
      label: context.l10n.issuerSaveSettings,
      expand: true,
      onPressed: () {
        context.read<SettingsBloc>().add(UpdateSettingsEvent(_draftConfig ?? config));
      },
    ),
  );

  Future<void> _confirmarRestaurarPadrao(BuildContext context) async {
    final l10n = context.l10n;
    final confirmado = await showLumenDialog<bool>(
      context: context,
      title: l10n.settingsRestoreTitle,
      content: Text(l10n.settingsRestoreConfirm),
      actions: [
        LumenButton.outline(
          label: l10n.actionCancel,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(false),
        ),
        LumenButton.danger(
          label: l10n.settingsRestoreAction,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(true),
        ),
      ],
    );

    if (confirmado == true && context.mounted) {
      context.read<SettingsBloc>().add(const ResetDefaultSettingsEvent());
    }
  }

  /// Mostra seletor de cor
  Future<void> _mostrarSeletorCor(BuildContext context, AppSettings config) async {
    final palette = LumenThemeExt.of(context).palette;
    final selecionada = await showLumenDialog<EnumColorAppThemeSettings>(
      context: context,
      title: context.l10n.settingsChooseColor,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: EnumColorAppThemeSettings.values.map((entry) {
          final isSelected = config.corPrimaria == entry;
          return Semantics(
            selected: isSelected,
            child: LumenListTile(
              selected: isSelected,
              dense: true,
              leading: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: entry.color,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: isSelected ? palette.primary : palette.surfaceOutline,
                    width: isSelected ? 2.0 : 1.0,
                  ),
                ),
              ),
              title: entry.text(context.l10n),
              trailing: isSelected ? Icon(Icons.check, color: palette.primary) : null,
              onTap: () => Navigator.of(context, rootNavigator: true).pop(entry),
            ),
          );
        }).toList(),
      ),
    );

    if (selecionada != null && context.mounted) {
      final newConfig = config.copyWith(corPrimaria: selecionada);
      _updateConfig(newConfig);
    }
  }

  void _openSystemSettings(BuildContext context) {
    context.router.push(const SystemConfigRoute());
  }

  /// Restaura configurações padrão
  Future<void> _resetToDefault(BuildContext context) async {
    // Neste modal bottom sheet vai ter opções de recuperar padrão ou recuperar do backup. //
    await showLumenBottomSheet<void>(
      context: context,
      builder: (buildContext) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LumenListTile(
              leading: const Icon(Icons.restore),
              title: context.l10n.settingsRestoreDefaults,
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.pop(buildContext);
                _confirmarRestaurarPadrao(context);
              },
            ),
            LumenListTile(
              leading: const Icon(Icons.backup),
              title: context.l10n.settingsRestoreFromBackup,
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.pop(buildContext);
                context.read<SettingsBloc>().add(const RestoreBackupEvent());
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Seleciona a frequência de backup
  Future<void> _selecionarFrequenciaBackup(BuildContext context, AppSettings config) async {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;
    final selecionado = await showLumenDialog<FrequenciaBackup>(
      context: context,
      title: l10n.settingsBackupFrequency,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: FrequenciaBackup.values.map((opcao) {
          final isSelected = config.frequenciaBackup == opcao.value;
          return Semantics(
            selected: isSelected,
            child: LumenListTile(
              selected: isSelected,
              dense: true,
              title: opcao.localizedLabel(l10n),
              trailing: isSelected ? Icon(Icons.check, color: palette.primary) : null,
              onTap: () => Navigator.of(context, rootNavigator: true).pop(opcao),
            ),
          );
        }).toList(),
      ),
    );

    if (selecionado != null && context.mounted) {
      final newConfig = config.copyWith(frequenciaBackup: selecionado.value);
      _updateConfig(newConfig);
    }
  }

  /// Atualiza a configuração no estado local (não salva ainda)
  void _updateConfig(AppSettings newConfig) {
    setState(() {
      _draftConfig = newConfig;
    });
  }
}

extension EnumColorAppThemeSettingsExtension on EnumColorAppThemeSettings {
  Color get color {
    switch (this) {
      case EnumColorAppThemeSettings.azul:
        return Colors.blue;
      case EnumColorAppThemeSettings.verde:
        return Colors.green;
      case EnumColorAppThemeSettings.laranka:
        return Colors.orange;
      case EnumColorAppThemeSettings.roxo:
        return Colors.purple;
      case EnumColorAppThemeSettings.vermelho:
        return Colors.red;
      case EnumColorAppThemeSettings.rosa:
        return Colors.pink;
      case EnumColorAppThemeSettings.ciano:
        return Colors.cyan;
      case EnumColorAppThemeSettings.indigo:
        return Colors.indigo;
    }
  }
}
