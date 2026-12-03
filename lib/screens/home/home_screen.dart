import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/system_config/system_user_data.dart';
import 'package:system_loja/screens/home/bloc/home_bloc.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/repository_error_text.dart';

/// Tela inicial do sistema de gerenciamento de loja.
///
/// {@category apresentacao}
/// {@subCategory Sistema}
///
/// Exibe boas-vindas e os dados da loja. Nome, CNPJ, Endereço, Telefone, Email e LogoTipo.
@RoutePage()
class HomeScreen extends StatefulWidget {
  /// Cria uma instância de [HomeScreen].
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _keyController = TextEditingController();

  // Variável para armazenar a data de validade simulada da chave
  String? _expirationDate;

  @override
  Widget build(BuildContext context) => BlocBuilder<HomeBloc, HomeState>(
    builder: (context, state) => Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: state.when(
                initial: () => Center(child: Text(context.l10n.loading)),
                loading: () => const Center(child: LumenCircularProgress()),
                error: (error) => Center(child: Text(error.text(context.l10n))),

                loaded: _makeBody,
                saved: _makeBody,
              ),
            ),
          ],
        ),
      ),
    ),
  );

  @override
  void dispose() {
    _keyController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    context.read<HomeBloc>().add(const HomeEvent.loadSystemUserData());
    super.initState();
  }

  void _activateKey() {
    final key = _keyController.text.trim();
    if (key.isEmpty) {
      showLumenSnackBar(
        context: context,
        message: context.l10n.homeKeyRequired,
        tone: LumenStatusTone.warning,
      );
      return;
    }

    // TODO: Substituir pela lógica real de validação da chave (API ou validação local segura).
    // Simulação temporária de ativação com sucesso:
    setState(() {
      _expirationDate = '31/12/2025'; // Data simulada
    });

    showLumenSnackBar(
      context: context,
      message: context.l10n.homeKeyActivated,
      tone: LumenStatusTone.success,
    );
  }

  Widget _makeBody(SystemUserData systemUserData) {
    final palette = LumenThemeExt.of(context).palette;
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.store, size: 100, color: palette.primary),
                  const SizedBox(height: 40),
                  Text(
                    context.l10n.homeWelcome,
                    style: Theme.of(context).textTheme.headlineLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    systemUserData.name,
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(color: palette.textSecondary),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  if (systemUserData.email != null && systemUserData.email!.isNotEmpty)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.email_outlined, size: 18, color: palette.textSecondary),
                        const SizedBox(width: 8),
                        Text(
                          systemUserData.email ?? context.l10n.notInformed,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: palette.textSecondary),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
          // Rodapé (Footer) para validação da Key do sistema
          LumenCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  context.l10n.homeLicenseTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: LumenTextField(
                        controller: _keyController,
                        label: context.l10n.homeActivationKey,
                        hint: context.l10n.homeActivationKeyHint,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _activateKey(),
                        autocorrect: false,
                        enableSuggestions: false,
                      ),
                    ),
                    const SizedBox(width: 12),
                    LumenButton(label: context.l10n.homeActivate, onPressed: _activateKey),
                  ],
                ),
                if (_expirationDate != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    context.l10n.homeValidUntil(_expirationDate!),
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: palette.success, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
