import 'package:auto_route/auto_route.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_system_repository.dart';
import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/core/models/system_config/report_configuration.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/screens/configs/system/bloc/system_config_cubit.dart';
import 'package:system_loja/screens/configs/system/bloc/system_config_state.dart';
import 'package:system_loja/screens/configs/system/log_error_system_section.dart';
import 'package:system_loja/screens/configuracoes/widgets/maintenance_section.dart';
import 'package:system_loja/screens/configuracoes/widgets/security_section.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/route/route_app.gr.dart';
import 'package:system_loja/screens/utils/repository_error_text.dart';
import 'package:system_loja/screens/widgets/empty_widget.dart';

/// Tela para configurar dados padrão e parâmetros técnicos do sistema.
///
/// {@category apresentacao}
/// {@subCategory Sistema}
@RoutePage()
class SystemConfigScreen extends StatefulWidget implements AutoRouteWrapper {
  const SystemConfigScreen({super.key});

  @override
  State<SystemConfigScreen> createState() => _SystemConfigScreenState();
  @override
  Widget wrappedRoute(BuildContext context) => BlocProvider<SystemConfigCubit>(
    create: (_) => SystemConfigCubit(appInjection.get<ISystemRepository>()),
    child: this,
  );
}

class _SystemConfigScreenState extends State<SystemConfigScreen> {
  final TextEditingController _measurementUnitController = TextEditingController();
  final TextEditingController _defaultPeriodController = TextEditingController(text: '30');

  List<PaymentMethodType> _selectedPaymentMethods = [];
  List<String> _measurementUnits = [];
  bool _enableSalesByPeriod = true;
  bool _enableTopProducts = true;

  SystemConfiguration _systemData = SystemConfiguration();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: LumenAppBar(title: context.l10n.systemConfigTitle, leading: const AutoLeadingButton()),
    body: BlocConsumer<SystemConfigCubit, SystemConfigState>(
      listener: (context, state) {
        if (state is SystemConfigStateLoaded) {
          _applyLoadedData(state.data);
          setState(() {});
        } else if (state is SystemConfigStateError) {
          showLumenSnackBar(
            context: context,
            message: state.error.text(context.l10n),
            tone: LumenStatusTone.danger,
          );
        }
      },
      builder: (context, state) {
        switch (state) {
          case SystemConfigStateLoading():
            return const Center(child: LumenCircularProgress());
          case SystemConfigStateError():
            return Center(child: Text(state.error.text(context.l10n)));
          case SystemConfigStateLoaded():
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,
                children: [
                  _buildPaymentMethodsSection(),
                  _buildMeasurementUnitsSection(),
                  _buildCategoriesSection(context),
                  _buildReportsSection(),
                  _buildSystemSection(context),
                  _buildActions(context),
                ],
              ),
            );
          case SystemConfigStateInitial():
            return Center(child: Text(context.l10n.systemConfigLoadingData));
        }
      },
    ),
  );

  @override
  void dispose() {
    _measurementUnitController.dispose();
    _defaultPeriodController.dispose();
    super.dispose();
  }

  void _addMeasurementUnit() {
    final rawUnit = _measurementUnitController.text.trim().toUpperCase();
    if (rawUnit.isEmpty) {
      return;
    }

    if (_measurementUnits.any((unit) => unit.toUpperCase() == rawUnit)) {
      showLumenSnackBar(
        context: context,
        message: context.l10n.systemConfigUnitAlreadyAdded,
        tone: LumenStatusTone.warning,
      );
      return;
    }

    setState(() {
      _measurementUnits.add(rawUnit);
      _measurementUnitController.clear();
      _measurementUnits.sort();
    });
  }

  void _applyLoadedData(SystemConfiguration data) {
    _systemData = data;
    _selectedPaymentMethods = List<PaymentMethodType>.from(data.priceConfiguration.types);
    _measurementUnits = List<String>.from(data.priceConfiguration.measurementUnits);

    final reportConfiguration = data.priceConfiguration.reportConfiguration;
    _enableSalesByPeriod = reportConfiguration?.enableSalesByPeriod ?? false;
    _enableTopProducts = reportConfiguration?.enableTopProducts ?? false;
    _defaultPeriodController.text = reportConfiguration?.defaultPeriodInDays.toString() ?? '0';
  }

  Widget _buildActions(BuildContext context) {
    final l10n = context.l10n;
    return LumenCard(
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          LumenButton(
            onPressed: () => _saveConfiguration(context),
            icon: Icons.save,
            label: l10n.actionSave,
          ),
          LumenButton.outline(
            onPressed: () => _resetConfiguration(context, context.read<SystemConfigCubit>()),
            icon: Icons.restore,
            label: l10n.systemConfigRestoreDefault,
          ),
          LumenButton.outline(
            onPressed: () {
              context.read<SystemConfigCubit>().exportConfiguration();
            },
            icon: Icons.upload_file,
            label: l10n.systemConfigExport,
          ),
          LumenButton.outline(
            onPressed: () => _importConfiguration(context, context.read<SystemConfigCubit>()),
            icon: Icons.download,
            label: l10n.systemConfigImport,
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesSection(BuildContext context) => LumenCard(
    child: LumenListTile(
      leading: const Icon(Icons.category),
      title: context.l10n.systemConfigProductCategories,
      subtitle: context.l10n.systemConfigProductCategoriesHint,
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        context.router.push(const CategoryManagementRoute());
      },
    ),
  );

  Widget _buildMeasurementUnitsSection() {
    final l10n = context.l10n;
    return LumenCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.systemConfigMeasurementUnits),
          const SizedBox(height: 8),
          LumenTextField(
            controller: _measurementUnitController,
            textInputAction: TextInputAction.done,
            textCapitalization: TextCapitalization.characters,
            onSubmitted: (_) => _addMeasurementUnit(),
            label: l10n.systemConfigNewUnit,
            hint: l10n.systemConfigNewUnitHint,
            suffix: LumenIconButton.ghost(
              onPressed: _addMeasurementUnit,
              icon: Icons.add_circle,
              tooltip: l10n.systemConfigAddUnit,
            ),
          ),
          const SizedBox(height: 8),
          if (_measurementUnits.isEmpty)
            EmptyWidget(
              message: l10n.systemConfigNoUnits,
              subMessage: l10n.systemConfigNoUnitsMessage,
              icon: Icons.straighten_outlined,
              semanticLabel: l10n.systemConfigNoUnitsSemantics,
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _measurementUnits
                  .map(
                    // Tocar na unidade remove (ícone de fechar), como o onDeleted do InputChip.
                    (unit) => LumenChip(
                      label: unit,
                      selected: false,
                      icon: Icons.close,
                      onSelected: (_) {
                        setState(() {
                          _measurementUnits.remove(unit);
                        });
                      },
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodsSection() => LumenCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.systemConfigPaymentTypes),
        const SizedBox(height: 8),
        ...PaymentMethodType.values.map(
          (paymentMethod) => LumenCheckbox(
            value: _selectedPaymentMethods.contains(paymentMethod),
            label: paymentMethod.name,
            onChanged: (isSelected) {
              setState(() {
                if (isSelected == true) {
                  if (!_selectedPaymentMethods.contains(paymentMethod)) {
                    _selectedPaymentMethods.add(paymentMethod);
                  }
                } else {
                  _selectedPaymentMethods.remove(paymentMethod);
                }
              });
            },
          ),
        ),
      ],
    ),
  );

  Widget _buildReportsSection() {
    final l10n = context.l10n;
    return LumenCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Text(l10n.systemConfigReportParams),
          LumenSwitch(
            value: _enableSalesByPeriod,
            label: l10n.systemConfigEnableSalesByPeriod,
            onChanged: (value) {
              setState(() {
                _enableSalesByPeriod = value;
              });
            },
          ),
          LumenSwitch(
            value: _enableTopProducts,
            label: l10n.systemConfigEnableTopProducts,
            onChanged: (value) {
              setState(() {
                _enableTopProducts = value;
              });
            },
          ),
          LumenTextField(
            controller: _defaultPeriodController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textInputAction: TextInputAction.done,
            label: l10n.systemConfigDefaultPeriod,
            hint: l10n.systemConfigDefaultPeriodHint,
          ),
        ],
      ),
    );
  }

  Widget _buildSystemSection(BuildContext context) {
    final currentConfig = _systemData;
    return LumenCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.systemConfigMaintenanceSecurity),
          const SizedBox(height: 24),
          MaintenanceSection(
            config: currentConfig,
            onConfigChanged: _updateConfig,
            onLimparLogsAntigos: () => _limparLogsAntigos(context, currentConfig),
            onLimparTodosDados: () => _limparTodosDados(context),
          ),
          const SizedBox(height: 24),
          SecuritySection(config: currentConfig, onConfigChanged: _updateConfig),
          const SizedBox(height: 24),
          const LogErrorSystemSection(),
        ],
      ),
    );
  }

  /// Diálogo de confirmação destrutiva com Cancelar e uma ação em vermelho.
  Future<bool> _confirmDestructive(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
  }) async {
    final confirmed = await showLumenDialog<bool>(
      context: context,
      title: title,
      content: Text(message),
      actions: [
        LumenButton.outline(
          label: context.l10n.actionCancel,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(false),
        ),
        LumenButton.danger(
          label: confirmLabel,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(true),
        ),
      ],
    );
    return confirmed == true;
  }

  Future<void> _importConfiguration(
    BuildContext context,
    SystemConfigCubit systemConfigCubit,
  ) async {
    final l10n = context.l10n;
    final shouldImport = await _confirmDestructive(
      context,
      title: l10n.systemConfigImportTitle,
      message: l10n.systemConfigImportConfirm,
      confirmLabel: l10n.systemConfigImport,
    );

    if (!shouldImport) {
      return;
    }

    await systemConfigCubit.importConfiguration();
  }

  /// Limpa logs antigos
  Future<void> _limparLogsAntigos(BuildContext context, SystemConfiguration config) async {
    final l10n = context.l10n;
    final confirmado = await _confirmDestructive(
      context,
      title: l10n.systemConfigCleanOldLogsTitle,
      message: l10n.systemConfigCleanOldLogsConfirm(config.logRetentionDays),
      confirmLabel: l10n.logsSystemClearAction,
    );

    if (confirmado && context.mounted) {
      await context.read<SystemConfigCubit>().clearOldLogs();
    }
  }

  /// Limpa todos os dados do sistema
  Future<void> _limparTodosDados(BuildContext context) async {
    final l10n = context.l10n;
    final confirmado = await _confirmDestructive(
      context,
      title: l10n.systemConfigWarningTitle,
      message: l10n.systemConfigClearAllConfirm,
      confirmLabel: l10n.systemConfigClearAllAction,
    );

    if (confirmado && context.mounted) {
      await context.read<SystemConfigCubit>().clearAllData();
    }
  }

  Future<void> _resetConfiguration(
    BuildContext context,
    SystemConfigCubit systemConfigCubit,
  ) async {
    final l10n = context.l10n;
    final shouldReset = await _confirmDestructive(
      context,
      title: l10n.systemConfigRestoreDefault,
      message: l10n.systemConfigRestoreConfirm,
      confirmLabel: l10n.settingsRestoreAction,
    );

    if (!shouldReset) {
      return;
    }

    await systemConfigCubit.resetToDefaultConfiguration();
  }

  Future<void> _saveConfiguration(BuildContext context) async {
    final parsedPeriod = int.tryParse(_defaultPeriodController.text.trim());

    if (parsedPeriod == null || parsedPeriod <= 0) {
      showLumenSnackBar(
        context: context,
        message: context.l10n.systemConfigInvalidPeriod,
        tone: LumenStatusTone.warning,
      );
      return;
    }

    final reportConfiguration = ReportConfiguration(
      enableSalesByPeriod: _enableSalesByPeriod,
      enableTopProducts: _enableTopProducts,
      defaultPeriodInDays: parsedPeriod,
    );

    await context.read<SystemConfigCubit>().saveConfigurationData(
      paymentMethods: _selectedPaymentMethods,
      measurementUnits: _measurementUnits,
      reportConfiguration: reportConfiguration,
    );
  }

  void _updateConfig(SystemConfiguration config) {
    context.read<SystemConfigCubit>().saveSystemConfiguration(config);
  }
}
