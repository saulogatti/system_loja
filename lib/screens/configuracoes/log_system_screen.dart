//SystemErrorModel
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_system_error_manager.dart';
import 'package:system_loja/screens/configuracoes/bloc/logs_system_cubit.dart';
import 'package:system_loja/screens/configuracoes/bloc/logs_system_state.dart';
import 'package:system_loja/screens/widgets/empty_widget.dart';

/// Tela de consulta e limpeza dos logs de erro do sistema.
///
/// {@category apresentacao}
/// {@subCategory Sistema}
@RoutePage()
class LogSystemScreen extends StatefulWidget implements AutoRouteWrapper {
  const LogSystemScreen({super.key});

  @override
  State<LogSystemScreen> createState() => _LogSystemScreenState();

  @override
  Widget wrappedRoute(BuildContext context) => BlocProvider(
    create: (context) => LogsSystemCubit(appInjection.get<ISystemErrorManager>()),
    child: this,
  );
}

class _LogSystemScreenState extends State<LogSystemScreen> {
  @override
  Widget build(BuildContext context) => BlocConsumer<LogsSystemCubit, LogsSystemState>(
    listener: (context, state) {
      state.whenOrNull(
        error: (message) {
          showLumenSnackBar(context: context, message: message, tone: LumenStatusTone.danger);
        },
        deleted: () {
          showLumenSnackBar(
            context: context,
            message: 'Logs do sistema limpos com sucesso.',
            tone: LumenStatusTone.success,
          );
        },
      );
    },
    builder: (context, state) {
      final hasLogs = state.maybeWhen(loaded: (logs) => logs.isNotEmpty, orElse: () => false);

      return Scaffold(
        appBar: LumenAppBar(
          title: 'Logs do Sistema',
          leading: const AutoLeadingButton(),
          actions: [
            LumenIconButton.ghost(
              tooltip: 'Limpar todos os logs',
              icon: Icons.delete,
              onPressed: hasLogs
                  ? () async {
                      final confirmar = await showLumenDialog<bool>(
                        context: context,
                        title: 'Limpar Logs',
                        content: const Text(
                          'Tem certeza que deseja limpar todos os logs do sistema? Esta ação não poderá ser desfeita.',
                        ),
                        actions: [
                          LumenButton.outline(
                            label: 'Cancelar',
                            onPressed: () => Navigator.of(context).pop(false),
                          ),
                          LumenButton.danger(
                            label: 'Limpar',
                            onPressed: () => Navigator.of(context).pop(true),
                          ),
                        ],
                      );

                      if (confirmar == true && context.mounted) {
                        await context.read<LogsSystemCubit>().clearLogs();
                      }
                    }
                  : null,
            ),
          ],
        ),
        body: Center(
          child: state.when(
            deleted: () => const EmptyWidget(
              message: 'Logs limpos com sucesso',
              subMessage: 'Todos os logs do sistema foram removidos.',
              icon: Icons.delete_forever,
              semanticLabel: 'Logs limpos. Nenhum log registrado.',
            ),
            initial: () => const Text('Por favor, carregue os logs.'),
            loading: () => const LumenCircularProgress(),
            loaded: (logs) {
              if (logs.isEmpty) {
                return const EmptyWidget(
                  message: 'Nenhum log registrado',
                  subMessage: 'O sistema não possui erros registrados no momento.',
                  icon: Icons.check_circle_outline,
                  semanticLabel: 'Lista de logs vazia. Nenhum log registrado.',
                );
              }

              return ListView.builder(
                itemCount: logs.length,
                itemBuilder: (context, index) {
                  final log = logs[index];
                  void showLogDialog() {
                    showLumenDialog<void>(
                      context: context,
                      title: 'Detalhes do Erro',
                      content: Text(
                        'Código: ${log.code}\nMensagem: ${log.message}\nDetalhes: ${log.stackTrace}',
                      ),
                      actions: [
                        LumenButton.outline(
                          label: 'Fechar',
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    );
                  }

                  return Semantics(
                    button: true,
                    excludeSemantics: true,
                    label: 'Erro código ${log.code}. Mensagem: ${log.message}',
                    onTapHint: 'Ver detalhes do erro',
                    onTap: showLogDialog,
                    child: LumenListTile(
                      title: 'Código do Erro: ${log.code}',
                      subtitle: log.message,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: showLogDialog,
                    ),
                  );
                },
              );
            },
            error: (message) => Text('Erro: $message'),
          ),
        ),
      );
    },
  );

  @override
  void initState() {
    super.initState();
    context.read<LogsSystemCubit>().loadLogs();
  }
}
