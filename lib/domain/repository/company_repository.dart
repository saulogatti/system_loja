import 'package:system_loja/application/system_error_manager.dart';
import 'package:system_loja/core/interface/i_company_repository.dart';
import 'package:system_loja/core/interface/i_log_repository.dart';
import 'package:system_loja/core/models/activity_log.dart';
import 'package:system_loja/core/models/company.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/database/dao/company_dao.dart';

/// Repositório para gerenciamento de empresas usando Drift.
///
/// {@category repositorios}
/// {@subCategory Cadastros}
///
/// Coordena operações CRUD sobre [Company] via [CompanyDao] e registra
/// eventos de auditoria via [ILogRepository]. Todos os erros são capturados
/// internamente e devolvidos como [ResultStatus.error] como [RepositoryError].
///
/// Resolver com `appInjection.get<ICompanyRepository>()`.
///
/// ```dart
/// final repository = appInjection.get<ICompanyRepository>();
/// final resultado = await repository.findByCnpj(cnpj: '12345678000199');
/// resultado.when(
///   onSuccess: (company) => print(company?.name),
///   onError: (erro) => print(erro),
/// );
/// ```
///
/// Veja também:
/// - [ICompanyRepository] - contrato da interface
/// - [CompanyDao] - DAO do Drift
class CompanyRepository implements ICompanyRepository {
  CompanyRepository({
    required this._logRepository,
    required CompanyDao companyDao,
  }) : dao = companyDao;
  final ILogRepository _logRepository;
  final CompanyDao dao;

  /// Deleta uma empresa pelo ID.
  ///
  /// Retorna [ResultStatus] indicando sucesso ou erro ([RepositoryError]).
  @override
  Future<ResultStatus<bool, RepositoryError>> deleteCompany(int id) async {
    try {
      final company = await dao.getById(id);
      if (company == null) {
        return ResultStatus.error(
          NotFound(RepositoryEntity.company, key: '$id'),
        );
      }

      await dao.deleteCompany(id);

      await _logRepository.createAndLogEntry(
        logActionType: ActionType.deletar,
        entityName: runtimeType.toString(),
        userId: 0,
        username: 'system',
        logDetails: 'Deleted company with ID $id',
      );

      return ResultStatus.success(true);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.delete,
          entity: RepositoryEntity.company,
        ),
      );
    }
  }

  /// Busca todas as empresas mapeadas por ID.
  ///
  /// Retorna [ResultStatus] com Map de empresas ou [RepositoryError].
  @override
  Future<ResultStatus<Map<int, Company>, RepositoryError>>
  fetchMappedCompanies() async {
    try {
      final data = await dao.getAll();
      final companies = data;
      final mappedCompanies = {
        for (final company in companies) company.id: company,
      };
      return ResultStatus.success(mappedCompanies);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.load,
          entity: RepositoryEntity.company,
        ),
      );
    }
  }

  /// Busca uma empresa pelo CNPJ.
  ///
  /// Retorna [ResultStatus] com a empresa encontrada ou [RepositoryError].
  @override
  Future<ResultStatus<Company?, RepositoryError>> findByCnpj({
    required String cnpj,
  }) async {
    try {
      final company = await dao.getByCnpj(cnpj);
      return ResultStatus.success(company);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.find,
          entity: RepositoryEntity.company,
        ),
      );
    }
  }

  /// Busca uma empresa específica pelo ID.
  ///
  /// Retorna [ResultStatus] com a empresa encontrada ou [RepositoryError].
  @override
  Future<ResultStatus<Company?, RepositoryError>> findCompanyById(
    int id,
  ) async {
    try {
      final data = await dao.getById(id);
      return ResultStatus.success(data);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.find,
          entity: RepositoryEntity.company,
        ),
      );
    }
  }

  /// Obtém todas as empresas.
  ///
  /// Retorna [ResultStatus] com lista de empresas ou [RepositoryError].
  @override
  Future<ResultStatus<List<Company>, RepositoryError>> getAllCompanies() async {
    try {
      final data = await dao.getAll();
      return ResultStatus.success(data);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.load,
          entity: RepositoryEntity.company,
        ),
      );
    }
  }

  /// Salva uma nova empresa.
  ///
  /// Retorna [ResultStatus] indicando sucesso ou erro ([RepositoryError]).
  @override
  Future<ResultStatus<bool, RepositoryError>> saveCompany(
    Company company,
  ) async {
    try {
      // Verifica se já existe empresa com o mesmo CNPJ
      final existingCompany = await dao.getByCnpj(company.cnpj);
      if (existingCompany != null) {
        return ResultStatus.error(
          AlreadyExists(RepositoryEntity.company, key: company.cnpj),
        );
      }

      await dao.addCompany(company);

      await _logRepository.createAndLogEntry(
        logActionType: ActionType.criar,
        entityName: runtimeType.toString(),
        userId: 0,
        username: 'system',
        logDetails: 'Empresa ${company.name} (ID: ${company.id}) criada.',
      );

      return ResultStatus.success(true);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.create,
          entity: RepositoryEntity.company,
        ),
      );
    }
  }

  /// Atualiza uma empresa existente.
  ///
  /// Retorna [ResultStatus] indicando sucesso ou erro ([RepositoryError]).
  @override
  Future<ResultStatus<bool, RepositoryError>> updateCompany(
    Company company,
  ) async {
    try {
      final exists = await dao.getById(company.id);
      if (exists == null) {
        return ResultStatus.error(
          NotFound(RepositoryEntity.company, key: '${company.id}'),
        );
      }

      // Verifica se o CNPJ já existe em outra empresa
      final existingCompany = await dao.getByCnpj(company.cnpj);
      if (existingCompany != null && existingCompany.id != company.id) {
        return ResultStatus.error(
          AlreadyExists(RepositoryEntity.company, key: company.cnpj),
        );
      }

      await dao.updateCompany(company);

      await _logRepository.createAndLogEntry(
        logActionType: ActionType.atualizar,
        entityName: runtimeType.toString(),
        userId: 0,
        username: 'system',
        logDetails: 'Empresa ${company.name} (ID: ${company.id}) atualizada.',
      );

      return ResultStatus.success(true);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(
          RepositoryOperation.update,
          entity: RepositoryEntity.company,
        ),
      );
    }
  }
}
