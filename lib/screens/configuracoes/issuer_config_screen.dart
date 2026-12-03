import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/system_config/system_user_data.dart';
import 'package:system_loja/screens/home/bloc/home_bloc.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/repository_error_text.dart';
import 'package:system_loja/screens/utils/text_formatters.dart';

/// Tela de configuração da empresa emitente.
///
/// {@category apresentacao}
/// {@subCategory Cadastros}
///
/// Permite configurar os dados da pessoa/empresa que o sistema está gerenciando,
/// incluindo Nome Fantasia, Logotipo, Descrição e um campo reservado para futura
/// validação de chave de acesso.
@RoutePage()
class IssuerConfigScreen extends StatefulWidget {
  /// Cria uma instância de [IssuerConfigScreen].
  const IssuerConfigScreen({super.key});

  @override
  State<IssuerConfigScreen> createState() => _IssuerConfigScreenState();
}

class _IssuerConfigScreenState extends State<IssuerConfigScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fantasyNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _accessKeyController = TextEditingController();

  final TextEditingController _cnpjController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  SystemUserData? _currentSystemUserData;

  @override
  Widget build(BuildContext context) => BlocListener<HomeBloc, HomeState>(
    listener: (context, state) {
      switch (state) {
        case HomeLoaded(:final systemUserData):
          _applySystemUserData(systemUserData);
        case HomeSaved(:final systemUserData):
          _applySystemUserData(systemUserData);
          showLumenSnackBar(
            context: context,
            message: context.l10n.issuerSavedSuccess,
            tone: LumenStatusTone.success,
          );
        case HomeError(:final error):
          showLumenSnackBar(
            context: context,
            message: error.text(context.l10n),
            tone: LumenStatusTone.danger,
          );
        case HomeInitial() || HomeLoading():
          break;
      }
    },
    child: Scaffold(
      appBar: LumenAppBar(title: context.l10n.issuerTitle, leading: const AutoLeadingButton()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: AutofillGroup(
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildLogoSection(context),
                const SizedBox(height: 24),
                _buildInfoSection(context),
                const SizedBox(height: 24),
                _buildAccessKeySection(context),
                const SizedBox(height: 32),
                _buildSaveButton(context),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  @override
  void dispose() {
    _fantasyNameController.dispose();
    _descriptionController.dispose();
    _accessKeyController.dispose();
    _cnpjController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeBloc>().add(const HomeEvent.loadSystemUserData());
    });
  }

  void _applySystemUserData(SystemUserData systemUserData) {
    _currentSystemUserData = systemUserData;
    _fantasyNameController.text = systemUserData.name;
    _descriptionController.text = systemUserData.description;
    _accessKeyController.text = systemUserData.systemKey;
    _emailController.text = systemUserData.email ?? '';
    _phoneController.text = systemUserData.phone ?? '';
  }

  /// Constrói a seção de chave de acesso (reservada para futura implementação).
  Widget _buildAccessKeySection(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;
    return LumenCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.vpn_key, color: palette.primary),
              const SizedBox(width: 8),
              Text(
                l10n.issuerAccessTitle,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l10n.issuerAccessReserved,
            style: TextStyle(fontSize: 12, color: palette.textSecondary),
          ),
          const SizedBox(height: 16),
          LumenTextField(
            controller: _accessKeyController,
            obscure: true,
            enabled: false,
            label: l10n.issuerAccessKeyLabel,
            hint: l10n.issuerAccessKeyHint,
            icon: Icons.lock_outline,
            suffix: LumenIconButton.ghost(
              tooltip: l10n.issuerAccessKeyVisibilityTooltip,
              icon: Icons.visibility_off,
              onPressed: null,
            ),
            helperText: l10n.issuerAccessKeyHelper,
          ),
        ],
      ),
    );
  }

  /// Constrói a seção de informações da empresa.
  Widget _buildInfoSection(BuildContext context) {
    final l10n = context.l10n;
    return LumenCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.business, color: LumenThemeExt.of(context).palette.primary),
              const SizedBox(width: 8),
              Text(
                l10n.issuerCompanyData,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LumenTextField(
            controller: _fantasyNameController,
            keyboardType: TextInputType.name,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.organizationName],
            label: l10n.issuerFantasyNameLabel,
            hint: l10n.issuerFantasyNameHint,
            icon: Icons.storefront,
            textCapitalization: TextCapitalization.words,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.issuerFantasyNameRequired;
              }
              if (value.trim().length < 2) {
                return l10n.issuerFantasyNameMinLength;
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          LumenTextField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.email],
            label: l10n.fieldEmail,
            hint: l10n.issuerEmailHint,
            icon: Icons.email,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.issuerEmailRequired;
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          LumenTextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.telephoneNumber],
            label: l10n.fieldPhone,
            hint: l10n.hintPhone,
            icon: Icons.phone,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.issuerPhoneRequired;
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          LumenTextField(
            controller: _cnpjController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            inputFormatters: [CnpjTextInputFormatter()],
            label: l10n.fieldCnpj,
            hint: l10n.issuerCnpjHint,
            icon: Icons.business,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.issuerCnpjRequired;
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          LumenTextField(
            controller: _descriptionController,
            keyboardType: TextInputType.multiline,
            label: l10n.fieldDescription,
            hint: l10n.issuerDescriptionHint,
            icon: Icons.description,
            minLines: 3,
            maxLines: null,
            maxLength: 500,
            textCapitalization: TextCapitalization.sentences,
          ),
        ],
      ),
    );
  }

  /// Constrói a seção do logotipo da empresa.
  Widget _buildLogoSection(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;
    return LumenCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.image, color: palette.primary),
              const SizedBox(width: 8),
              Text(
                l10n.issuerLogoTitle,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Center(
            child: Column(
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: palette.surfaceHighlight,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: palette.surfaceOutline),
                  ),
                  child: Icon(
                    Icons.add_photo_alternate_outlined,
                    size: 48,
                    color: palette.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                LumenButton.outline(
                  onPressed: _selecionarLogo,
                  icon: Icons.upload,
                  label: l10n.issuerLogoSelect,
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.issuerLogoFormats,
                  style: TextStyle(fontSize: 12, color: palette.textSecondary),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Constrói o botão de salvar.
  Widget _buildSaveButton(BuildContext context) => LumenButton(
    onPressed: _salvarConfiguracoes,
    icon: Icons.save,
    label: context.l10n.issuerSaveSettings,
    expand: true,
  );

  /// Salva as configurações da empresa emitente.
  void _salvarConfiguracoes() {
    if (_formKey.currentState?.validate() ?? false) {
      final existingData = _currentSystemUserData;
      final now = DateTime.now();
      context.read<HomeBloc>().add(
        HomeEvent.saveSystemUserData(
          SystemUserData(
            id: existingData?.id,
            registrationDate: existingData?.registrationDate ?? now,
            lastUpdatedDate: now,
            name: _fantasyNameController.text,
            systemKey: _accessKeyController.text,
            description: _descriptionController.text,
            email: _emailController.text,
            phone: _phoneController.text,
          ),
        ),
      );
    }
  }

  void _selecionarLogo() {
    showLumenSnackBar(
      context: context,
      message: context.l10n.issuerLogoSoon,
      tone: LumenStatusTone.warning,
    );
  }
}
