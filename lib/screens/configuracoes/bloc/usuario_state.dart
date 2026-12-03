import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:system_loja/core/models/user.dart';
import 'package:system_loja/core/utils/repository_error.dart';

part 'usuario_state.freezed.dart';

@freezed
sealed class UsuarioState with _$UsuarioState {
  factory UsuarioState.initial() = UsuarioStateInitial;

  const factory UsuarioState.loadFailure({required UserFailure failure, RepositoryError? error}) =
      UsuarioStateLoadFailure;

  const factory UsuarioState.loading() = UsuarioStateLoading;

  const factory UsuarioState.loadSuccess({required List<User> usuarios}) = UsuarioStateLoadSuccess;
  const factory UsuarioState.usuarioAdicionado(User usuario, {required bool novoUsuario}) =
      UsuarioStateUsuarioAdicionado;
  const factory UsuarioState.usuarioRemovido(int id) = UsuarioStateUsuarioRemovido;
}

/// Operação de usuário que falhou; a tela traduz em texto (ver `configuracoes_messages.dart`).
///
/// `error` é o erro do repositório; nulo quando o repositório só respondeu `false`.
enum UserFailure { load, add, remove, update }
