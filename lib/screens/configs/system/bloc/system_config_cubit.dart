import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:system_loja/core/interface/i_system_repository.dart';
import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/core/models/system_config/report_configuration.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/screens/configs/system/bloc/system_config_state.dart';

class SystemConfigCubit extends Cubit<SystemConfigState> {
  SystemConfigCubit(this._systemRepository) : super(const SystemConfigState.initial()) {
    loadConfigurationData();
  }
  final ISystemRepository _systemRepository;

  Future<void> clearAllData() async {
    final result = await _systemRepository.clearAllData();
    result.when(
      onSuccess: (data) {
        emit(SystemConfigState.loaded(data));
      },
      onError: (message) {
        emit(SystemConfigState.error(kind: SystemConfigErrorKind.repository, detail: message));
      },
    );
  }

  Future<void> clearOldLogs() async {
    final result = await _systemRepository.clearOldLogs();
    result.when(
      onSuccess: (data) {
        emit(SystemConfigState.loaded(data));
      },
      onError: (message) {
        emit(SystemConfigState.error(kind: SystemConfigErrorKind.repository, detail: message));
      },
    );
  }

  Future<void> exportConfiguration() async {
    final result = await _systemRepository.exportConfigurationToJson();
    result.when(
      onSuccess: (systemConfiguration) {
        emit(SystemConfigState.loaded(systemConfiguration));
      },
      onError: (message) {
        emit(SystemConfigState.error(kind: SystemConfigErrorKind.repository, detail: message));
      },
    );
  }

  Future<void> importConfiguration() async {
    final result = await _systemRepository.importConfigurationFromJson();

    result.when(
      onSuccess: (normalizedData) {
        emit(SystemConfigState.loaded(normalizedData));
      },
      onError: (message) {
        //Cancelado pelo usuário que não selecionou um arquivo
        if (message.isEmpty) {
          return;
        }
        emit(SystemConfigState.error(kind: SystemConfigErrorKind.repository, detail: message));
      },
    );
  }

  Future<void> loadConfigurationData() async {
    emit(const SystemConfigState.loading());
    final result = await _systemRepository.getSystemConfiguration();
    result.when(
      onSuccess: (configData) {
        emit(SystemConfigState.loaded(configData));
      },
      onError: (message) {
        emit(SystemConfigState.error(kind: SystemConfigErrorKind.repository, detail: message));
      },
    );
  }

  Future<void> resetToDefaultConfiguration() async {
    emit(const SystemConfigState.loading());

    final result = await _systemRepository.resetToDefaultConfiguration();
    result.when(
      onSuccess: (defaultConfiguration) {
        emit(SystemConfigState.loaded(defaultConfiguration));
      },
      onError: (message) {
        emit(SystemConfigState.error(kind: SystemConfigErrorKind.repository, detail: message));
      },
    );
  }

  Future<void> saveConfigurationData({
    required List<PaymentMethodType> paymentMethods,
    required List<String> measurementUnits,
    required ReportConfiguration reportConfiguration,
  }) async {
    final validationError = _validateConfigurationData(
      paymentMethods: paymentMethods,
      measurementUnits: measurementUnits,
      reportConfiguration: reportConfiguration,
    );
    if (validationError != null) {
      emit(SystemConfigState.error(kind: validationError));
      return;
    }

    emit(const SystemConfigState.loading());
    final normalizedUnits = _normalizeUnits(measurementUnits);
    final systemConfiguration = await _obterConfiguracaoAtual();
    if (systemConfiguration == null) {
      return;
    }

    final data = systemConfiguration.copyWith(
      priceConfiguration: systemConfiguration.priceConfiguration.copyWith(
        types: paymentMethods,
        measurementUnits: normalizedUnits,
        reportConfiguration: reportConfiguration,
      ),
    );
    await saveSystemConfiguration(data);
  }

  Future<void> saveSystemConfiguration(SystemConfiguration config) async {
    final saveResult = await _systemRepository.saveSystemConfiguration(config);
    saveResult.when(
      onSuccess: (data) {
        emit(SystemConfigState.loaded(data));
      },
      onError: (message) {
        emit(SystemConfigState.error(kind: SystemConfigErrorKind.repository, detail: message));
      },
    );
  }

  Future<void> updatePriceConfiguration(PriceConfiguration priceConfig) async {
    final systemConfiguration = await _obterConfiguracaoAtual();
    if (systemConfiguration == null) {
      return;
    }
    final updatedConfig = systemConfiguration.copyWith(priceConfiguration: priceConfig);
    final result = await _systemRepository.saveSystemConfiguration(updatedConfig);
    result.when(
      onSuccess: (data) {
        emit(SystemConfigState.loaded(data));
      },
      onError: (message) {
        emit(SystemConfigState.error(kind: SystemConfigErrorKind.repository, detail: message));
      },
    );
  }

  Future<void> updateProductCategories(List<String> categories) async {
    final systemConfiguration = await _obterConfiguracaoAtual();
    if (systemConfiguration == null) {
      return;
    }
    final updatedConfig = systemConfiguration.copyWith(productCategories: categories);
    final result = await _systemRepository.saveSystemConfiguration(updatedConfig);
    result.when(
      onSuccess: (data) {
        emit(SystemConfigState.loaded(data));
      },
      onError: (message) {
        emit(SystemConfigState.error(kind: SystemConfigErrorKind.repository, detail: message));
      },
    );
  }

  List<String> _normalizeUnits(List<String> measurementUnits) {
    final normalizedUnits = measurementUnits
        .map((unit) => unit.trim().toUpperCase())
        .where((unit) => unit.isNotEmpty)
        .toSet()
        .toList();
    normalizedUnits.sort();
    return normalizedUnits;
  }

  /// Configuração atual a partir do estado carregado ou do repositório.
  Future<SystemConfiguration?> _obterConfiguracaoAtual() async {
    final currentState = state;
    if (currentState is SystemConfigStateLoaded) {
      return currentState.data;
    }
    final result = await _systemRepository.getSystemConfiguration();
    if (result.isSuccessful) {
      return result.asSuccess;
    }
    emit(SystemConfigState.error(kind: SystemConfigErrorKind.repository, detail: result.asError));
    return null;
  }

  SystemConfigErrorKind? _validateConfigurationData({
    required List<PaymentMethodType> paymentMethods,
    required List<String> measurementUnits,
    required ReportConfiguration reportConfiguration,
  }) {
    if (paymentMethods.isEmpty) {
      return SystemConfigErrorKind.noPaymentMethod;
    }

    if (paymentMethods.toSet().length != paymentMethods.length) {
      return SystemConfigErrorKind.duplicatePaymentMethod;
    }

    final normalizedUnits = _normalizeUnits(measurementUnits);
    if (normalizedUnits.isEmpty) {
      return SystemConfigErrorKind.noMeasurementUnit;
    }

    if (reportConfiguration.defaultPeriodInDays <= 0) {
      return SystemConfigErrorKind.invalidReportPeriod;
    }

    return null;
  }
}
