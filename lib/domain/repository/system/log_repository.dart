import 'package:log_custom_printer/log_custom_printer.dart';
import 'package:system_loja/core/interface/i_log_repository.dart';
import 'package:system_loja/core/models/activity_log.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/database/dao/log_dao.dart';

/// Repositório para gerenciamento de logs de auditoria usando Drift.
///
/// {@category repositorios}
/// {@subCategory Sistema}
///
/// Persiste e recupera registros [ActivityLog] via [LogDao]. Todos os erros
/// são capturados internamente e devolvidos como [ResultStatus.error] com
/// [RepositoryError].
///
/// Resolver com `appInjection.get<ILogRepository>()`.
///
/// ```dart
/// final repository = appInjection.get<ILogRepository>();
/// final resultado = await repository.fetchAllLogs();
/// resultado.when(
///   onSuccess: (logs) => print(logs.length),
///   onError: (mensagem) => print(mensagem),
/// );
/// ```
///
/// Veja também:
/// - [ILogRepository] - contrato da interface
/// - [LogDao] - DAO do Drift
class LogRepository with LoggerClassMixin implements ILogRepository {
  LogRepository({required this._logDao});
  final LogDao _logDao;

  /// Limpa logs antigos (opcional - para manutenção)
  ///
  /// Remove logs mais antigos que a data especificada.
  @override
  Future<ResultStatus<bool, RepositoryError>> clearOldLogs(DateTime cutoffDate) async {
    try {
      logInfo('Logs antigos removidos até $cutoffDate');
      final result = await _logDao.deleteLogsBefore(cutoffDate);
      return ResultStatus.success(result);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(e, operation: RepositoryOperation.clearOldLogs),
      );
    }
  }

  /// Cria e registra um log de atividade
  @override
  Future<ResultStatus<void, RepositoryError>> createAndLogEntry({
    required ActionType logActionType,
    required String entityName,
    required int userId,
    required String username,
    String logDetails = '',
  }) async {
    try {
      final log = ActivityLog(
        actionType: logActionType,
        entity: entityName,
        userId: userId,
        userName: username,
        details: logDetails,
      );
      final result = await saveActivityLog(log);
      return result;
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.create,
          entity: RepositoryEntity.log,
        ),
      );
    }
  }

  /// Obtém todos os logs
  @override
  Future<ResultStatus<List<ActivityLog>, RepositoryError>> fetchAllLogs() async {
    try {
      final result = await _logDao.getAll();
      return ResultStatus.success(result);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.load,
          entity: RepositoryEntity.log,
        ),
      );
    }
  }

  /// Obtém logs por tipo de ação
  @override
  Future<ResultStatus<List<ActivityLog>, RepositoryError>> fetchLogsByActionType(
    ActionType actionType,
  ) async {
    try {
      final result = await _logDao.getWithAction(actionType);
      return ResultStatus.success(result);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.load,
          entity: RepositoryEntity.log,
        ),
      );
    }
  }

  /// Obtém logs de uma entidade específica
  @override
  Future<ResultStatus<List<ActivityLog>, RepositoryError>> fetchLogsByEntity(String entity) async {
    try {
      final result = await _logDao.getWithFilter(entity);
      return ResultStatus.success(result);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.load,
          entity: RepositoryEntity.log,
        ),
      );
    }
  }

  /// Obtém logs por período
  ///
  /// Inclui logs nos limites do período (dataInicio e dataFim são inclusos).
  @override
  Future<ResultStatus<List<ActivityLog>, RepositoryError>> fetchLogsByPeriod(
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final result = await _logDao.getInDate(startDate, endDate);
      return ResultStatus.success(result);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.load,
          entity: RepositoryEntity.log,
        ),
      );
    }
  }

  /// Obtém logs de um usuário específico
  @override
  Future<ResultStatus<List<ActivityLog>, RepositoryError>> fetchLogsByUser(int userId) async {
    try {
      final result = await _logDao.getWithUserId(userId);
      return ResultStatus.success(result);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.load,
          entity: RepositoryEntity.log,
        ),
      );
    }
  }

  /// Registra uma nova atividade no log
  ///
  /// Este método é usado para registrar todas as operações CRUD
  /// realizadas no sistema.
  @override
  Future<ResultStatus<void, RepositoryError>> saveActivityLog(ActivityLog log) async {
    try {
      await _logDao.save(log);
      logInfo('Log registrado: ${log.actionType.name} - ${log.entity} - ${log.userName}');
      return ResultStatus.success(null);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.create,
          entity: RepositoryEntity.log,
        ),
      );
    }
  }
}
