//SystemErrorModel
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_system_error_manager.dart';
import 'package:system_loja/screens/configuracoes/bloc/logs_system_cubit.dart';
import 'package:system_loja/screens/configuracoes/bloc/logs_system_state.dart';
import 'package:system_loja/screens/configuracoes/configuracoes_messages.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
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
        error: (failure) {
          showLumenSnackBar(
            context: context,
            message: failure.message(context.l10n),
            tone: LumenStatusTone.danger,
          );
        },
        deleted: () {
          showLumenSnackBar(
            context: context,
            message: context.l10n.logsSystemClearedSuccess,
            tone: LumenStatusTone.success,
          );
        },
      );
    },
    builder: (context, state) {
      final hasLogs = state.maybeWhen(loaded: (logs) => logs.isNotEmpty, orElse: () => false);
      final l10n = context.l10n;

      return Scaffold(
        appBar: LumenAppBar(
          title: l10n.logsSystemTitle,
          leading: const AutoLeadingButton(),
          actions: [
            LumenIconButton.ghost(
              tooltip: l10n.logsSystemClearAll,
              icon: Icons.delete,
              onPressed: hasLogs
                  ? () async {
                      final confirmar = await showLumenDialog<bool>(
                        context: context,
                        title: l10n.logsSystemClearTitle,
                        content: Text(l10n.logsSystemClearConfirm),
                        actions: [
                          LumenButton.outline(
                            label: l10n.actionCancel,
                            onPressed: () => Navigator.of(context).pop(false),
                          ),
                          LumenButton.danger(
                            label: l10n.logsSystemClearAction,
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
            deleted: () => EmptyWidget(
              message: l10n.logsSystemClearedTitle,
              subMessage: l10n.logsSystemClearedMessage,
              icon: Icons.delete_forever,
              semanticLabel: l10n.logsSystemClearedSemantics,
            ),
            initial: () => Text(l10n.logsSystemLoadPrompt),
            loading: () => const LumenCircularProgress(),
            loaded: (logs) {
              if (logs.isEmpty) {
                return EmptyWidget(
                  message: l10n.logsSystemEmptyTitle,
                  subMessage: l10n.logsSystemEmptyMessage,
                  icon: Icons.check_circle_outline,
                  semanticLabel: l10n.logsSystemEmptySemantics,
                );
              }

              return ListView.builder(
                itemCount: logs.length,
                itemBuilder: (context, index) {
                  final log = logs[index];
                  void showLogDialog() {
                    showLumenDialog<void>(
                      context: context,
                      title: l10n.logsSystemErrorDetailsTitle,
                      content: Text(
                        l10n.logsSystemErrorDetails(
                          '${log.code}',
                          log.message,
                          '${log.stackTrace}',
                        ),
                      ),
                      actions: [
                        LumenButton.outline(
                          label: l10n.actionClose,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    );
                  }

                  return Semantics(
                    button: true,
                    excludeSemantics: true,
                    label: l10n.logsSystemErrorSemantics('${log.code}', log.message),
                    onTapHint: l10n.logsSystemViewDetailsHint,
                    onTap: showLogDialog,
                    child: LumenListTile(
                      title: l10n.logsSystemErrorCode('${log.code}'),
                      subtitle: log.message,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: showLogDialog,
                    ),
                  );
                },
              );
            },
            error: (failure) => Text(l10n.logsSystemError(failure.message(l10n))),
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
