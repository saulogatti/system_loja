import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_user_repository.dart';
import 'package:system_loja/core/models/default/authorization_level.dart';
import 'package:system_loja/core/models/user.dart';
import 'package:system_loja/core/utils/string_extensions.dart';
import 'package:system_loja/screens/configuracoes/bloc/user_cubit.dart';
import 'package:system_loja/screens/configuracoes/bloc/usuario_state.dart';
import 'package:system_loja/screens/configuracoes/widgets/usuario_delete_confirm_dialog.dart';
import 'package:system_loja/screens/configuracoes/widgets/usuario_details_dialog.dart';
import 'package:system_loja/screens/configuracoes/widgets/usuario_form.dart';
import 'package:system_loja/screens/configuracoes/widgets/usuario_list.dart';
import 'package:system_loja/screens/widgets/overlay_app_widget.dart';

/// Tela de gestão de usuários com listagem, adição, edição e exclusão.
///
/// {@category apresentacao}
/// {@subCategory Sistema}
///
/// Esta tela foi refatorada em widgets menores para melhor manutenibilidade:
/// - UsuarioForm: formulário de criação/edição
/// - UsuarioList: lista de usuários cadastrados
/// - UsuarioListItem: item individual da lista
/// - UsuarioDetailsDialog: dialog com detalhes do usuário
/// - UsuarioDeleteConfirmDialog: dialog de confirmação de exclusão
///
@RoutePage()
class UsuarioScreen extends StatefulWidget implements AutoRouteWrapper {
  const UsuarioScreen({super.key});

  @override
  State<UsuarioScreen> createState() => _UsuarioScreenState();
  @override
  Widget wrappedRoute(BuildContext context) => BlocProvider<UserCubit>(
    create: (_) => UserCubit(appInjection.get<IUserRepository>()),
    child: this,
  );
}

class _UsuarioScreenState extends State<UsuarioScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  AuthorizationLevel _nivelPermissaoSelecionado = AuthorizationLevel.usuarioComum;
  User? _usuarioEditando;
  final OverlayApp _overlayLoader = OverlayApp();
  List<User> _users = List.empty(growable: true);

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Gestão de Usuários'),
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      leading: const AutoLeadingButton(),
    ),
    body: BlocListener<UserCubit, UsuarioState>(
      bloc: context.read<UserCubit>(),
      listener: (context, state) {
        state.when(
          loadFailure: (errorMessage) {
            _overlayLoader.removeHighlightOverlay();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Erro ao carregar usuários: $errorMessage'),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          },
          loading: () {
            _overlayLoader.createHighlightOverlay(
              label: 'Carregando...',
              color: Colors.black,
              context: context,
              widget: widget,
            );
          },
          loadSuccess: (usuarios) {
            _overlayLoader.removeHighlightOverlay();
            _users = List.from(usuarios);
            setState(() {});
          },
          initial: () {
            // Estado inicial, nada a fazer
          },
          senhaInvalida: (mensagem) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(mensagem),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          },
          usuarioRemovido: (id) {
            final usuario = _users.firstWhere((usuario) => usuario.id == id);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Usuário "${usuario.name}" excluído com sucesso!'),
                backgroundColor: Colors.orange,
              ),
            );
            _users.removeWhere((usuario) => usuario.id == id);
            if (_usuarioEditando?.id == id) {
              _cancelEdit();
            } else {
              setState(() {});
            }
          },
          usuarioAdicionado: (usuario, novoUsuario) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  novoUsuario
                      ? 'Usuário "${usuario.name}" adicionado com sucesso!'
                      : 'Usuário "${usuario.name}" atualizado com sucesso!',
                ),
                backgroundColor: Colors.green,
              ),
            );
            if (!novoUsuario) {
              final index = _users.indexWhere((u) => u.id == usuario.id);
              if (index != -1) {
                setState(() {
                  _users[index] = usuario;
                });
              }
            } else {
              _users.add(usuario);
              _clearForm();
              setState(() {
                _usuarioEditando = null;
              });
            }
          },
        );
      },
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  UsuarioForm(
                    formKey: _formKey,
                    nomeController: _nomeController,
                    emailController: _emailController,
                    senhaController: _passwordController,
                    nivelPermissaoSelecionado: _nivelPermissaoSelecionado,
                    usuarioEditando: _usuarioEditando,
                    onSubmit: _saveUser,
                    onCancel: _cancelEdit,
                    onPermissaoChanged: (value) {
                      setState(() {
                        _nivelPermissaoSelecionado = value;
                      });
                    },
                  ),
                  const SizedBox(height: 32),
                  UsuarioList(
                    users: _users,
                    onEdit: _editUser,
                    onDelete: _confirmDelete,
                    onTap: _showDetails,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );

  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<UserCubit>().loadUsuarios();
  }

  void _cancelEdit() {
    setState(() {
      _usuarioEditando = null;
      _clearForm();
    });
  }

  void _clearForm() {
    _formKey.currentState?.reset();
    _nomeController.clear();
    _emailController.clear();
    _passwordController.clear();
    _nivelPermissaoSelecionado = AuthorizationLevel.usuarioComum;
  }

  void _confirmDelete(User usuario) {
    UsuarioDeleteConfirmDialog.show(context, usuario, () => _deleteUser(usuario));
  }

  Future<void> _deleteUser(User usuario) async {
    await context.read<UserCubit>().removerUsuario(usuario.id);

    // Se estava editando o usuário excluído, cancela a edição
    if (_usuarioEditando?.id == usuario.id) {
      _cancelEdit();
    }
  }

  void _editUser(User usuario) {
    setState(() {
      _usuarioEditando = usuario;
      _nomeController.text = usuario.name;
      _emailController.text = usuario.email ?? '';
      _passwordController.clear();
      _nivelPermissaoSelecionado = AuthorizationLevel.values.firstWhere(
        (level) => level.value == usuario.permission,
      );
    });

    // Scroll para o topo
    final context = _formKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _saveUser() async {
    if (_formKey.currentState!.validate()) {
      final email = _emailController.text.trim();
      final senha = _passwordController.text;

      if (_usuarioEditando == null) {
        // Criar novo usuário

        await context.read<UserCubit>().addUser(
          nome: _nomeController.text.trim(),
          email: email,
          senha: senha,
          nivelPermissao: _nivelPermissaoSelecionado,
        );
      } else {
        // Atualizar usuário existente
        final user = _usuarioEditando!.copyWith(
          name: _nomeController.text.trim(),
          email: email,
          passwordHash: senha.isNotEmpty ? senha.hashPassword() : null,

          permission: _nivelPermissaoSelecionado.value,
        );
        await context.read<UserCubit>().updateUser(user: user);
      }
    }
  }

  void _showDetails(User usuario) {
    UsuarioDetailsDialog.show(context, usuario);
  }
}
