import 'package:log_custom_printer/log_custom_printer.dart';
import 'package:system_loja/core/interface/i_log_repository.dart';
import 'package:system_loja/core/interface/i_user_repository.dart';
import 'package:system_loja/core/models/activity_log.dart';
import 'package:system_loja/core/models/user.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/database/dao/users_dao.dart';

/// Repositório para gerenciamento de usuários usando Drift.
///
/// {@category repositorios}
/// {@subCategory Sistema}
///
/// Coordena operações CRUD sobre [User] via [UsersDao] e registra eventos
/// de auditoria via [ILogRepository]. Todos os erros são capturados
/// internamente e devolvidos como [ResultStatus.error] com [RepositoryError].
///
/// Resolver com `appInjection.get<IUserRepository>()`.
///
/// ```dart
/// final repository = appInjection.get<IUserRepository>();
/// final resultado = await repository.getUserByEmail('admin@system.com');
/// resultado.when(
///   onSuccess: (user) => print(user?.name),
///   onError: (mensagem) => print(mensagem),
/// );
/// ```
///
/// Veja também:
/// - [IUserRepository] - contrato da interface
/// - [UsersDao] - DAO do Drift
class UserRepository with LoggerClassMixin implements IUserRepository {
  UserRepository({required this._logRepository, required this._usersDao});
  final ILogRepository _logRepository;
  final UsersDao _usersDao;

  @override
  Future<ResultStatus<bool, RepositoryError>> createUser(User user) async {
    try {
      final result = await _usersDao.insertUser(user);
      await _logRepository.createAndLogEntry(
        logActionType: ActionType.criar,
        entityName: runtimeType.toString(),
        userId: result?.id ?? user.id,
        logDetails: 'Usuário ${user.name} (ID: ${result?.id ?? user.id}) criado.',
        username: user.name,
      );
      return ResultStatus.success(result != null);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.create,
          entity: RepositoryEntity.user,
        ),
      );
    }
  }

  @override
  Future<ResultStatus<bool, RepositoryError>> deleteUser(int id) async {
    try {
      final resultado = await _usersDao.deleteUser(id);
      if (resultado > 0) {
        logInfo('Usuário removido com sucesso: ID $id');
        await _logRepository.createAndLogEntry(
          logActionType: ActionType.deletar,
          entityName: runtimeType.toString(),
          userId: id,
          username: '',
          logDetails: 'Usuário com ID $id removido.',
        );
        return ResultStatus.success(true);
      }
      return ResultStatus.error(NotFound(RepositoryEntity.user, key: '$id'));
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.delete,
          entity: RepositoryEntity.user,
        ),
      );
    }
  }

  @override
  Future<ResultStatus<List<User>, RepositoryError>> fetchAllUsers() async {
    try {
      final res = await _usersDao.getAll();
      if (res.isEmpty) {
        logInfo('Nenhum usuário encontrado no banco de dados.');
        return ResultStatus.success([]);
      }
      return ResultStatus.success(res);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.load,
          entity: RepositoryEntity.user,
        ),
      );
    }
  }

  @override
  Future<ResultStatus<User?, RepositoryError>> fetchUserById(int id) async {
    try {
      final dados = await _usersDao.getById(id);
      if (dados != null) {
        await _logRepository.createAndLogEntry(
          logActionType: ActionType.ler,
          entityName: runtimeType.toString(),
          userId: id,
          username: dados.name,
          logDetails: 'Usuário ${dados.name} (ID: ${dados.id}) carregado.',
        );
        return ResultStatus.success(dados);
      }
      return ResultStatus.success(null);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.find,
          entity: RepositoryEntity.user,
        ),
      );
    }
  }

  @override
  Future<ResultStatus<User?, RepositoryError>> getUserByEmail(String email) async {
    try {
      final user = await _usersDao.findByEmail(email);
      return ResultStatus.success(user);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.find,
          entity: RepositoryEntity.user,
        ),
      );
    }
  }

  @override
  Future<ResultStatus<bool, RepositoryError>> updateUser(User usuario) async {
    try {
      final exists = await _usersDao.getById(usuario.id);
      if (exists == null) {
        return ResultStatus.error(NotFound(RepositoryEntity.user, key: '${usuario.id}'));
      }
      await _logRepository.createAndLogEntry(
        logActionType: ActionType.atualizar,
        entityName: runtimeType.toString(),
        userId: usuario.id,
        username: usuario.name,
      );
      final result = await _usersDao.updateUser(usuario);
      return ResultStatus.success(result);
    } catch (e) {
      return ResultStatus.error(
        RepositoryError.fromException(
          e,
          operation: RepositoryOperation.update,
          entity: RepositoryEntity.user,
        ),
      );
    }
  }
}
