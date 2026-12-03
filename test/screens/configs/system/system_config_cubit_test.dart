import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/interface/i_system_repository.dart';
import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/core/models/system_config/report_configuration.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/screens/configs/system/bloc/system_config_cubit.dart';
import 'package:system_loja/screens/configs/system/bloc/system_config_state.dart';
import 'package:system_loja/screens/configs/system/system_config_messages.dart';

import '../../../support/localized_app.dart';

/// Repositório mínimo: só [getSystemConfiguration] é usado pelo cubit nestes testes.
class _FakeSystemRepository extends Fake implements ISystemRepository {
  ResultStatus<SystemConfiguration, String> result = ResultSuccess(SystemConfiguration());

  @override
  Future<ResultStatus<SystemConfiguration, String>> getSystemConfiguration() async => result;
}

void main() {
  late _FakeSystemRepository repository;

  setUp(() {
    repository = _FakeSystemRepository();
  });

  Future<SystemConfigCubit> build() async {
    final cubit = SystemConfigCubit(repository);
    await Future<void>.delayed(Duration.zero);
    return cubit;
  }

  Future<SystemConfigStateError> save(
    SystemConfigCubit cubit, {
    List<PaymentMethodType> methods = const [PaymentMethodType.pix],
    List<String> units = const ['UN'],
    int period = 30,
  }) async {
    await cubit.saveConfigurationData(
      paymentMethods: methods,
      measurementUnits: units,
      reportConfiguration: ReportConfiguration(defaultPeriodInDays: period),
    );
    return cubit.state as SystemConfigStateError;
  }

  group('validação ao salvar', () {
    test('sem tipo de pagamento', () async {
      final cubit = await build();
      final error = await save(cubit, methods: const []);
      expect(error.kind, SystemConfigErrorKind.noPaymentMethod);
      expect(error.text(testL10n()), 'Selecione pelo menos um tipo de pagamento.');
    });

    test('tipo de pagamento duplicado', () async {
      final cubit = await build();
      final error = await save(
        cubit,
        methods: const [PaymentMethodType.pix, PaymentMethodType.pix],
      );
      expect(error.kind, SystemConfigErrorKind.duplicatePaymentMethod);
      expect(error.text(testL10n()), 'Existem tipos de pagamento duplicados na seleção.');
    });

    test('sem unidade de medida', () async {
      final cubit = await build();
      final error = await save(cubit, units: const [' ']);
      expect(error.kind, SystemConfigErrorKind.noMeasurementUnit);
      expect(error.text(testL10n()), 'Adicione pelo menos uma unidade de medida.');
    });

    test('período inválido', () async {
      final cubit = await build();
      final error = await save(cubit, period: 0);
      expect(error.kind, SystemConfigErrorKind.invalidReportPeriod);
      expect(error.text(testL10n()), 'Informe um período padrão válido (maior que zero).');
    });
  });

  test('erro do repositório vai no detail e sai como está', () async {
    repository.result = ResultError('Falha no banco');
    final cubit = SystemConfigCubit(repository);
    await Future<void>.delayed(Duration.zero);
    final error = cubit.state as SystemConfigStateError;
    expect(error.kind, SystemConfigErrorKind.repository);
    expect(error.detail, 'Falha no banco');
    expect(error.text(testL10n()), 'Falha no banco');
  });
}
