import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Locale;
import 'package:system_loja/core/interface/i_configuration_repository.dart';
import 'package:system_loja/core/interface/i_system_error_manager.dart';
import 'package:system_loja/core/interface/i_user_repository.dart';
import 'package:system_loja/core/models/default/authorization_level.dart';
import 'package:system_loja/core/models/system_errors/system_error.dart';
import 'package:system_loja/core/models/user.dart';
import 'package:system_loja/core/settings/app_settings.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/screens/configuracoes/bloc/logs_system_cubit.dart';
import 'package:system_loja/screens/configuracoes/bloc/logs_system_state.dart';
import 'package:system_loja/screens/configuracoes/bloc/settings_bloc.dart';
import 'package:system_loja/screens/configuracoes/bloc/settings_event.dart';
import 'package:system_loja/screens/configuracoes/bloc/settings_state.dart';
import 'package:system_loja/screens/configuracoes/bloc/user_cubit.dart';
import 'package:system_loja/screens/configuracoes/bloc/usuario_state.dart';
import 'package:system_loja/screens/configuracoes/configuracoes_messages.dart';

import '../../support/localized_app.dart';

void main() {
  final l10n = testL10n();

  group('SettingsBloc', () {
    test('erro do repositório vira SettingsFailure.repository com o texto em detail', () async {
      final bloc = SettingsBloc(
        configurationRepository: _FakeConfigurationRepository(ResultStatus.error('Falha no banco')),
      );
      final states = <SettingsState>[];
      final sub = bloc.stream.listen(states.add);

      bloc.add(const LoadSettingsEvent());
      await bloc.stream.firstWhere((s) => s is SettingsError);
      await sub.cancel();

      final error = states.last as SettingsError;
      expect(error.failure, SettingsFailure.repository);
      expect(error.detail, 'Falha no banco');
      await bloc.close();
    });
  });

  group('mensagens de configurações', () {
    test('sucesso traduz e loaded não tem aviso', () {
      expect(SettingsSuccessStatus.loaded.message(l10n), isNull);
      expect(SettingsSuccessStatus.updated.message(l10n), 'Configurações atualizadas com sucesso!');
      expect(SettingsSuccessStatus.backupDone.message(l10n), 'Backup realizado com sucesso!');
      expect(
        SettingsSuccessStatus.restoredToDefault.message(l10n),
        'Configurações restauradas para o padrão com sucesso!',
      );
      expect(SettingsSuccessStatus.backupRestored.message(l10n), 'Backup restaurado com sucesso!');
    });

    test('erro traduz e mantém o detail cru', () {
      expect(
        const SettingsError(SettingsFailure.noBackupDirectory).message(l10n),
        'Nenhum diretório selecionado para backup.',
      );
      expect(
        const SettingsError(SettingsFailure.noRestoreDirectory).message(l10n),
        'Nenhum diretório selecionado para restaurar o backup.',
      );
      expect(
        const SettingsError(SettingsFailure.directoryPickFailed, detail: 'boom').message(l10n),
        'Erro ao selecionar diretório de backup: boom',
      );
      expect(
        const SettingsError(SettingsFailure.repository, detail: 'Falha no banco').message(l10n),
        'Falha no banco',
      );
    });

    test('em inglês também traduz', () {
      final en = testL10n(const Locale('en'));
      expect(
        const SettingsError(SettingsFailure.noBackupDirectory).message(en),
        'No directory selected for backup.',
      );
    });
  });

  group('UserCubit', () {
    UserCubit cubit(_FakeUserRepository repo) => UserCubit(repo);

    test('operação que responde false emite a falha sem detail', () async {
      final repo = _FakeUserRepository(
        create: ResultStatus.success(false),
        delete: ResultStatus.success(false),
        update: ResultStatus.success(false),
      );
      final c = cubit(repo);

      await c.addUser(
        nome: 'A',
        email: 'a@a.com',
        senha: 'x',
        nivelPermissao: AuthorizationLevel.usuarioComum,
      );
      expect(c.state, const UsuarioState.loadFailure(failure: UserFailure.add));
      await c.removerUsuario(1);
      expect(c.state, const UsuarioState.loadFailure(failure: UserFailure.remove));
      await c.updateUser(user: _user);
      expect(c.state, const UsuarioState.loadFailure(failure: UserFailure.update));
      await c.close();
    });

    test('erro do repositório emite a operação certa com o detail', () async {
      final repo = _FakeUserRepository(
        create: ResultStatus.error('e1'),
        delete: ResultStatus.error('e2'),
        update: ResultStatus.error('e3'),
        fetchAll: ResultStatus.error('e4'),
      );
      final c = cubit(repo);

      await c.addUser(
        nome: 'A',
        email: 'a@a.com',
        senha: 'x',
        nivelPermissao: AuthorizationLevel.usuarioComum,
      );
      expect(c.state, const UsuarioState.loadFailure(failure: UserFailure.add, detail: 'e1'));
      await c.removerUsuario(1);
      expect(c.state, const UsuarioState.loadFailure(failure: UserFailure.remove, detail: 'e2'));
      await c.updateUser(user: _user);
      expect(c.state, const UsuarioState.loadFailure(failure: UserFailure.update, detail: 'e3'));
      await c.loadUsuarios();
      expect(c.state, const UsuarioState.loadFailure(failure: UserFailure.load, detail: 'e4'));
      await c.close();
    });

    test('userFailureMessage usa a frase de cada operação', () {
      String m(UserFailure f, [String? d]) => userFailureMessage(l10n, f, d);
      expect(m(UserFailure.load, 'x'), 'Erro ao carregar usuários: x');
      expect(m(UserFailure.add), 'Não foi possível adicionar o usuário.');
      expect(m(UserFailure.add, 'x'), 'Falha ao adicionar usuário: x');
      expect(m(UserFailure.remove), 'Falha ao remover usuário.');
      expect(m(UserFailure.remove, 'x'), 'Falha ao remover usuário: x');
      expect(m(UserFailure.update), 'Falha ao atualizar usuário.');
      expect(m(UserFailure.update, 'x'), 'Falha ao atualizar usuário: x');
    });
  });

  group('LogsSystemCubit', () {
    test('falha ao carregar e ao limpar emitem a falha certa', () async {
      final c = LogsSystemCubit(_ThrowingErrorManager());

      await c.loadLogs();
      expect(c.state, const LogsSystemState.error(LogsSystemFailure.load));
      await c.clearLogs();
      expect(c.state, const LogsSystemState.error(LogsSystemFailure.clear));
      await c.close();
    });

    test('traduz cada falha', () {
      expect(LogsSystemFailure.clear.message(l10n), 'Falha ao limpar logs do sistema.');
      expect(LogsSystemFailure.load.message(l10n), 'Falha ao carregar logs do sistema.');
    });
  });
}

final _user = User(name: 'A', email: 'a@a.com', passwordHash: 'h', permission: 1, id: 1);

class _FakeConfigurationRepository extends Fake implements IConfigurationRepository {
  _FakeConfigurationRepository(this._load);
  final ResultStatus<AppSettings, String> _load;

  @override
  Future<ResultStatus<AppSettings, String>> loadConfiguration() async => _load;
}

class _FakeUserRepository extends Fake implements IUserRepository {
  _FakeUserRepository({this.create, this.delete, this.update, this.fetchAll});
  final ResultStatus<bool, String>? create;
  final ResultStatus<bool, String>? delete;
  final ResultStatus<bool, String>? update;
  final ResultStatus<List<User>, String>? fetchAll;

  @override
  Future<ResultStatus<bool, String>> createUser(User user) async => create!;

  @override
  Future<ResultStatus<bool, String>> deleteUser(int id) async => delete!;

  @override
  Future<ResultStatus<bool, String>> updateUser(User user) async => update!;

  @override
  Future<ResultStatus<List<User>, String>> fetchAllUsers() async => fetchAll!;
}

class _ThrowingErrorManager extends Fake implements ISystemErrorManager {
  @override
  Future<void> clearAllErrors() async => throw Exception('boom');

  @override
  Future<List<SystemError>> getAllErrors() async => throw Exception('boom');
}
