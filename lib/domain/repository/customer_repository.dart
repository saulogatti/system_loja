import 'package:system_loja/application/system_error_manager.dart';
import 'package:system_loja/core/interface/i_customer_repository.dart';
import 'package:system_loja/core/interface/i_log_repository.dart';
import 'package:system_loja/core/models/activity_log.dart';
import 'package:system_loja/core/models/customer.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/database/dao/customer_dao.dart';

/// Repositório para gerenciamento de clientes usando Drift.
///
/// {@category repositorios}
/// {@subCategory Cadastros}
///
/// Coordena operações CRUD sobre [Customer] via [CustomerDao] e registra
/// eventos de auditoria via [ILogRepository]. Todos os erros são capturados
/// internamente e devolvidos como [ResultStatus.error] como [RepositoryError].
///
/// Resolver com `appInjection.get<ICustomerRepository>()`.
///
/// ```dart
/// final repository = appInjection.get<ICustomerRepository>();
/// final resultado = await repository.findWith(cpf: '12345678900');
/// resultado.when(
///   onSuccess: (customer) => print(customer?.name),
///   onError: (erro) => print(erro),
/// );
/// ```
///
/// Veja também:
/// - [ICustomerRepository] - contrato da interface
/// - [CustomerDao] - DAO do Drift
class CustomerRepository implements ICustomerRepository {
  CustomerRepository({
    required this._logRepository,
    required this._customerDao,
  });
  final ILogRepository _logRepository;
  final CustomerDao _customerDao;

  /// Deleta um cliente pelo ID.
  ///
  /// Retorna [ResultStatus] indicando sucesso ou erro ([RepositoryError]).
  @override
  Future<ResultStatus<bool, RepositoryError>> deleteClient(int id) async {
    try {
      final customer = await _customerDao.getById(id);
      if (customer == null) {
        return ResultStatus.error(
          NotFound(RepositoryEntity.customer, key: '$id'),
        );
      }

      await _customerDao.deleteCustomer(id);

      await _logRepository.createAndLogEntry(
        logActionType: ActionType.deletar,
        entityName: runtimeType.toString(),
        userId: 0,
        username: 'system',
        logDetails: 'Deleted customer with ID $id',
      );

      return ResultStatus.success(true);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.delete,
          entity: RepositoryEntity.customer,
        ),
      );
    }
  }

  /// Busca todos os clientes mapeados por ID.
  ///
  /// Retorna [ResultStatus] com Map de clientes ou [RepositoryError].
  @override
  Future<ResultStatus<Map<int, Customer>, RepositoryError>>
  fetchMappedCustomers() async {
    try {
      final data = await _customerDao.getAll();
      final customers = data;
      final mappedCustomers = {
        for (final customer in customers) customer.id: customer,
      };
      return ResultStatus.success(mappedCustomers);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.load,
          entity: RepositoryEntity.customer,
        ),
      );
    }
  }

  /// Busca um cliente específico pelo ID.
  ///
  /// Retorna [ResultStatus] com o cliente encontrado ou [RepositoryError].
  @override
  Future<ResultStatus<Customer?, RepositoryError>> findCustomerById(
    int id,
  ) async {
    try {
      final data = await _customerDao.getById(id);
      return ResultStatus.success(data);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.find,
          entity: RepositoryEntity.customer,
        ),
      );
    }
  }

  /// Busca um cliente pelo CPF.
  ///
  /// Retorna [ResultStatus] com o cliente encontrado ou [RepositoryError].
  @override
  Future<ResultStatus<Customer?, RepositoryError>> findWith({
    required String cpf,
  }) async {
    try {
      final customer = await _customerDao.getByCpf(cpf);
      return ResultStatus.success(customer);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.find,
          entity: RepositoryEntity.customer,
        ),
      );
    }
  }

  /// Obtém todos os clientes.
  ///
  /// Retorna [ResultStatus] com lista de clientes ou [RepositoryError].
  @override
  Future<ResultStatus<List<Customer>, RepositoryError>>
  getAllCustomers() async {
    try {
      final data = await _customerDao.getAll();
      return ResultStatus.success(data);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.load,
          entity: RepositoryEntity.customer,
        ),
      );
    }
  }

  /// Salva um novo cliente.
  ///
  /// Retorna [ResultStatus] indicando sucesso ou erro ([RepositoryError]).
  @override
  Future<ResultStatus<bool, RepositoryError>> saveCustomer(
    Customer customer,
  ) async {
    try {
      await _customerDao.addCustomer(customer);

      await _logRepository.createAndLogEntry(
        logActionType: ActionType.criar,
        entityName: runtimeType.toString(),
        userId: 0,
        username: 'system',
        logDetails: 'Cliente ${customer.name} (ID: ${customer.id}) criado.',
      );

      return ResultStatus.success(true);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.create,
          entity: RepositoryEntity.customer,
        ),
      );
    }
  }

  /// Atualiza um cliente existente.
  ///
  /// Retorna [ResultStatus] indicando sucesso ou erro ([RepositoryError]).
  @override
  Future<ResultStatus<bool, RepositoryError>> updateCustomer(
    Customer customer,
  ) async {
    try {
      final exists = await _customerDao.getById(customer.id);
      if (exists == null) {
        return ResultStatus.error(
          NotFound(RepositoryEntity.customer, key: '${customer.id}'),
        );
      }

      await _customerDao.updateCustomer(customer);

      await _logRepository.createAndLogEntry(
        logActionType: ActionType.atualizar,
        entityName: runtimeType.toString(),
        userId: 0,
        username: 'system',
        logDetails: 'Cliente ${customer.name} (ID: ${customer.id}) atualizado.',
      );

      return ResultStatus.success(true);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.update,
          entity: RepositoryEntity.customer,
        ),
      );
    }
  }
}
