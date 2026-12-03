import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/configuracoes/bloc/logs_cubit.dart';
import 'package:system_loja/screens/configuracoes/bloc/logs_state_cubit.dart';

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
    appBar: const LumenAppBar(title: 'Análise de Logs', leading: AutoLeadingButton()),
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
                return Semantics(
                  label:
                      'Ação: ${log.action}, Usuário: ${log.userName}, Entidade: ${log.entity}, Detalhes: ${log.details}, Timestamp: ${log.timestamp}, Criado em: ${log.registrationDate}',
                  excludeSemantics: true,
                  child: LumenListTile(
                    title: 'Ação: ${log.action}',
                    subtitle:
                        'Usuário: ${log.userName} - Entidade: ${log.entity}\nDetalhes: ${log.details} - Timestamp: ${log.timestamp} createdAt: ${log.registrationDate}',
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  ),
                );
              },
            );
          case LogsError(:final message):
            return Center(
              child: Semantics(
                tooltip: 'Tentar novamente',
                button: true,
                child: LumenButton.danger(
                  onPressed: () {
                    // Tenta carregar os logs novamente ao clicar no botão
                    context.read<LogsCubit>().fetchActivesLogs();
                  },
                  icon: Icons.refresh,
                  label: 'Erro ao carregar logs: $message\nToque para tentar novamente',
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
