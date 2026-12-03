import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/configuracoes/bloc/logs_cubit.dart';
import 'package:system_loja/screens/configuracoes/bloc/logs_state_cubit.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/repository_error_text.dart';

/// Tela de análise dos logs de atividade do sistema.
///
/// {@category apresentacao}
/// {@subCategory Sistema}
@RoutePage()
class LogsAnalyticsScreen extends StatefulWidget {
  const LogsAnalyticsScreen({super.key});

  @override
  State<LogsAnalyticsScreen> createState() => _LogsAnalyticsScreenState();
}

class _LogsAnalyticsScreenState extends State<LogsAnalyticsScreen> {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: LumenAppBar(title: context.l10n.logsAnalyticsTitle, leading: const AutoLeadingButton()),
    body: BlocBuilder<LogsCubit, LogsState>(
      builder: (context, state) {
        switch (state) {
          case LogsStateInitial():
          case LogsLoading():
            return const Center(child: LumenCircularProgress());
          case LogsLoaded(:final logs):
            return ListView.builder(
              itemCount: logs.length,
              itemBuilder: (context, index) {
                final log = logs[index];
                final l10n = context.l10n;
                final timestamp = '${log.timestamp}';
                final createdAt = '${log.registrationDate}';
                return Semantics(
                  label: l10n.logsEntrySemantics(
                    log.action,
                    log.userName,
                    log.entity,
                    log.details,
                    timestamp,
                    createdAt,
                  ),
                  excludeSemantics: true,
                  child: LumenListTile(
                    title: l10n.logsEntryAction(log.action),
                    subtitle: l10n.logsEntrySubtitle(
                      log.userName,
                      log.entity,
                      log.details,
                      timestamp,
                      createdAt,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  ),
                );
              },
            );
          case LogsError(:final error):
            return Center(
              child: Semantics(
                tooltip: context.l10n.actionRetry,
                button: true,
                child: LumenButton.danger(
                  onPressed: () {
                    // Tenta carregar os logs novamente ao clicar no botão
                    context.read<LogsCubit>().fetchActivesLogs();
                  },
                  icon: Icons.refresh,
                  label: context.l10n.logsRetryMessage(error.text(context.l10n)),
                ),
              ),
            );
        }
      },
    ),
  );

  @override
  void initState() {
    super.initState();
    context.read<LogsCubit>().fetchActivesLogs();
  }
}
