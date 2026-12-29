import 'dart:convert';

import 'package:system_loja/core/interface/i_log_repository.dart';
import 'package:system_loja/core/interface/i_system_repository.dart';
import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/core/models/system_config/report_configuration.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/core/models/system_config/system_user_data.dart';
import 'package:system_loja/core/services/selector_file_service.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/converter/system_configuration_codec.dart';
import 'package:system_loja/data/database/dao/system_dao.dart';

/// Repositório para gerenciamento da configuração técnica do sistema usando Drift.
///
/// {@category repositorios}
/// {@subCategory Sistema}
///
/// Persiste e recupera [SystemConfiguration] via [SystemDao], incluindo
/// métodos de pagamento, unidades de medida e dados do usuário do sistema.
/// Todos os erros são capturados internamente e devolvidos como
/// [ResultStatus.error] com um [RepositoryError].
///
/// Resolver com `appInjection.get<ISystemRepository>()`.
///
/// ```dart
/// final repository = appInjection.get<ISystemRepository>();
/// final resultado = await repository.getSystemConfiguration();
/// resultado.when(
///   onSuccess: (config) => print(config.id),
///   onError: (erro) => print(erro),
/// );
/// ```
///
/// Veja também:
/// - [ISystemRepository] - contrato da interface
/// - [SystemDao] - DAO do Drift
class SystemRepository implements ISystemRepository {
  SystemRepository({required this._systemDao, required this._logRepository});
  final SystemDao _systemDao;
  final ILogRepository _logRepository;

  @override
  Future<ResultStatus<SystemConfiguration, RepositoryError>> clearAllData() async {
    try {
      await _systemDao.deleteSystemConfiguration();
      return ResultStatus.success(_createDefaultConfiguration());
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(e, operation: RepositoryOperation.clearData),
      );
    }
  }

  @override
  Future<ResultStatus<SystemConfiguration, RepositoryError>> clearOldLogs() async {
    try {
      final cutoffDate = DateTime.now().subtract(const Duration(days: 90));
      final result = await _logRepository.clearOldLogs(cutoffDate);
      if (result.hasError) {
        return ResultStatus.error(result.asError);
      }
      return ResultStatus.success(_createDefaultConfiguration());
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(e, operation: RepositoryOperation.clearOldLogs),
      );
    }
  }

  @override
  Future<ResultStatus<SystemConfiguration, RepositoryError>> exportConfigurationToJson() async {
    try {
      final systemConfiguration = await getSystemConfiguration();
      if (systemConfiguration.hasError) {
        return ResultStatus.error(systemConfiguration.asError);
      }
      await SelectorFileService().saveSystemConfiguration(systemConfiguration.asSuccess);
      return ResultStatus.success(systemConfiguration.asSuccess);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(e, operation: RepositoryOperation.exportConfiguration),
      );
    }
  }

  @override
  Future<ResultStatus<SystemConfiguration, RepositoryError>> getSystemConfiguration() async {
    try {
      var systemConfiguration = await _systemDao.getSystemConfiguration();
      if (systemConfiguration == null) {
        systemConfiguration = _createDefaultConfiguration();
        await _systemDao.saveSystemConfiguration(systemConfiguration);
      }
      return ResultStatus.success(systemConfiguration);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.load,
          entity: RepositoryEntity.configuration,
        ),
      );
    }
  }

  @override
  Future<ResultStatus<SystemConfiguration, RepositoryError>> importConfigurationFromJson() async {
    try {
      final jsonContent = await SelectorFileService().getSystemConfiguration();
      if (jsonContent == null) {
        return ResultStatus.error(const Cancelled());
      }
      final dataMap = jsonDecode(jsonContent) as Map<String, dynamic>;
      final importedData = SystemConfigurationCodec.fromJson(dataMap);

      final validationError = _validateConfigurationData(
        paymentMethods: importedData.priceConfiguration.types,
        measurementUnits: importedData.priceConfiguration.measurementUnits,
        reportConfiguration: importedData.priceConfiguration.reportConfiguration,
      );
      if (validationError != null) {
        return ResultStatus.error(InvalidConfiguration(validationError));
      }

      final normalizedData = SystemConfiguration(
        registrationDate: importedData.registrationDate,
        lastUpdatedDate: DateTime.now(),
        productCategories: List<String>.from(importedData.productCategories),
        priceConfiguration: PriceConfiguration(
          types: importedData.priceConfiguration.types.toSet().toList(),
          measurementUnits: _normalizeUnits(importedData.priceConfiguration.measurementUnits),
          reportConfiguration: importedData.priceConfiguration.reportConfiguration,
        ),
        systemUserData: importedData.systemUserData,
        isAutoCleanEnabled: importedData.isAutoCleanEnabled,
        logRetentionDays: importedData.logRetentionDays,
        isPasswordRequired: importedData.isPasswordRequired,
        lockTimeoutMinutes: importedData.lockTimeoutMinutes,
        isMultiUserEnabled: importedData.isMultiUserEnabled,
      );

      await _systemDao.saveSystemConfiguration(normalizedData);
      return ResultStatus.success(normalizedData);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(e, operation: RepositoryOperation.importConfiguration),
      );
    }
  }

  @override
  Future<ResultStatus<SystemConfiguration, RepositoryError>> resetToDefaultConfiguration() async {
    try {
      final defaultConfiguration = _createDefaultConfiguration();
      await _systemDao.saveSystemConfiguration(defaultConfiguration);
      return ResultStatus.success(defaultConfiguration);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(e, operation: RepositoryOperation.restoreDefaults),
      );
    }
  }

  @override
  Future<ResultStatus<SystemConfiguration, RepositoryError>> saveSystemConfiguration(
    SystemConfiguration data,
  ) async {
    try {
      await _systemDao.saveSystemConfiguration(data);
      return ResultStatus.success(data);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.update,
          entity: RepositoryEntity.configuration,
        ),
      );
    }
  }

  SystemConfiguration _createDefaultConfiguration() => SystemConfiguration(
    priceConfiguration: PriceConfiguration(
      types: const [PaymentMethodType.cash, PaymentMethodType.pix],
      measurementUnits: const ['UN', 'KG'],
      reportConfiguration: ReportConfiguration(),
    ),
    systemUserData: SystemUserData.defaultObject(),
  );

  List<String> _normalizeUnits(List<String> measurementUnits) {
    final normalizedUnits = measurementUnits
        .map((unit) => unit.trim().toUpperCase())
        .where((unit) => unit.isNotEmpty)
        .toSet()
        .toList();
    normalizedUnits.sort();
    return normalizedUnits;
  }

  ConfigurationIssue? _validateConfigurationData({
    required List<PaymentMethodType> paymentMethods,
    required List<String> measurementUnits,
    required ReportConfiguration? reportConfiguration,
  }) {
    if (paymentMethods.isEmpty) {
      return ConfigurationIssue.noPaymentMethod;
    }
    if (paymentMethods.toSet().length != paymentMethods.length) {
      return ConfigurationIssue.duplicatePaymentMethod;
    }
    final normalizedUnits = _normalizeUnits(measurementUnits);
    if (normalizedUnits.isEmpty) {
      return ConfigurationIssue.noMeasurementUnit;
    }
    if (reportConfiguration != null && reportConfiguration.defaultPeriodInDays <= 0) {
      return ConfigurationIssue.invalidReportPeriod;
    }
    return null;
  }
}
