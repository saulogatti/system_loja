import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/interface/i_system_repository.dart';
import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/core/models/system_config/report_configuration.dart';
import 'package:system_loja/core/models/system_config/system_configuration.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/screens/configs/system/bloc/system_config_cubit.dart';
import 'package:system_loja/screens/configs/system/bloc/system_config_state.dart';
import 'package:system_loja/screens/utils/repository_error_text.dart';

import '../../../support/localized_app.dart';

/// Repositório mínimo: só [getSystemConfiguration] é usado pelo cubit nestes testes.
class _FakeSystemRepository extends Fake implements ISystemRepository {
  ResultStatus<SystemConfiguration, RepositoryError> result = ResultSuccess(SystemConfiguration());

  ResultStatus<SystemConfiguration, RepositoryError> importResult = ResultSuccess(
    SystemConfiguration(),
  );

  @override
  Future<ResultStatus<SystemConfiguration, RepositoryError>> getSystemConfiguration() async =>
      result;

  @override
  Future<ResultStatus<SystemConfiguration, RepositoryError>> importConfigurationFromJson() async =>
      importResult;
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
      expect(error.error, const InvalidConfiguration(ConfigurationIssue.noPaymentMethod));
      expect(error.error.text(testL10n()), 'Selecione pelo menos um tipo de pagamento.');
    });

    test('tipo de pagamento duplicado', () async {
      final cubit = await build();
      final error = await save(
        cubit,
        methods: const [PaymentMethodType.pix, PaymentMethodType.pix],
      );
      expect(error.error, const InvalidConfiguration(ConfigurationIssue.duplicatePaymentMethod));
      expect(error.error.text(testL10n()), 'Existem tipos de pagamento duplicados na seleção.');
    });

    test('sem unidade de medida', () async {
      final cubit = await build();
      final error = await save(cubit, units: const [' ']);
      expect(error.error, const InvalidConfiguration(ConfigurationIssue.noMeasurementUnit));
      expect(error.error.text(testL10n()), 'Adicione pelo menos uma unidade de medida.');
    });

    test('período inválido', () async {
      final cubit = await build();
      final error = await save(cubit, period: 0);
      expect(error.error, const InvalidConfiguration(ConfigurationIssue.invalidReportPeriod));
      expect(error.error.text(testL10n()), 'Informe um período padrão válido (maior que zero).');
    });
  });

  test('erro do repositório vai tipado no estado e a tela traduz', () async {
    repository.result = ResultError(
      const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.configuration),
    );
    final cubit = SystemConfigCubit(repository);
    await Future<void>.delayed(Duration.zero);
    final error = cubit.state as SystemConfigStateError;
    expect(
      error.error,
      const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.configuration),
    );
    expect(error.error.text(testL10n()), 'Erro ao carregar configurações');
  });

  test('cancelamento do seletor de arquivo não emite erro', () async {
    repository.importResult = ResultError(const Cancelled());
    final cubit = await build();
    final before = cubit.state;
    await cubit.importConfiguration();
    expect(cubit.state, before);
  });

  test('importação com erro de verdade emite o erro', () async {
    repository.importResult = ResultError(
      const InvalidConfiguration(ConfigurationIssue.noPaymentMethod),
    );
    final cubit = await build();
    await cubit.importConfiguration();
    expect((cubit.state as SystemConfigStateError).error, isA<InvalidConfiguration>());
  });
}
