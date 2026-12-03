import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/constants/app_constants.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/person_registration/bloc/person_bloc.dart';
import 'package:system_loja/screens/person_registration/bloc/person_event.dart';
import 'package:system_loja/screens/person_registration/bloc/person_state.dart';
import 'package:system_loja/screens/person_registration/models/person_registration_form_data.dart';
import 'package:system_loja/screens/person_registration/person_registration_messages.dart';
import 'package:system_loja/screens/person_registration/widgets/person_registration_form.dart';

/// Cadastro unificado de pessoa física e jurídica.
///
/// {@category apresentacao}
/// {@subCategory Cadastros}
///
/// Só valida entrada; persistência fica no repositório após esta etapa.
@RoutePage()
class PersonRegistrationView extends StatefulWidget {
  const PersonRegistrationView({super.key});

  @override
  State<PersonRegistrationView> createState() => _PersonRegistrationViewState();
}

class _PersonRegistrationViewState extends State<PersonRegistrationView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _documentController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _streetController = TextEditingController();
  final _zipCodeController = TextEditingController();
  final _neighborhoodController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();

  PersonType _selectedPersonType = PersonType.individual;

  @override
  Widget build(BuildContext context) => BlocListener<PersonBloc, PersonState>(
    listener: (context, state) {
      state.when(
        initial: () {},
        loading: () => showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(child: LumenCircularProgress()),
        ),
        success: () {
          Navigator.of(context).pop();
          showLumenSnackBar(
            context: context,
            message: context.l10n.personRegistrationSuccess,
            tone: LumenStatusTone.success,
          );
          context.router.maybePop(true);
        },
        failure: (reason, detail) {
          Navigator.of(context).pop(); // Fecha o dialog de loading
          showLumenSnackBar(
            context: context,
            message: reason.message(context.l10n, detail),
            tone: LumenStatusTone.danger,
          );
        },
      );
    },
    child: Scaffold(
      appBar: LumenAppBar(
        title: context.l10n.personRegistrationTitle,
        leading: const AutoLeadingButton(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: PersonRegistrationForm(
          formKey: _formKey,
          selectedPersonType: _selectedPersonType,
          onPersonTypeChanged: _onPersonTypeChanged,
          nameController: _nameController,
          documentController: _documentController,
          emailController: _emailController,
          phoneController: _phoneController,
          streetController: _streetController,
          zipCodeController: _zipCodeController,
          neighborhoodController: _neighborhoodController,
          cityController: _cityController,
          stateController: _stateController,
          onSubmit: _validateAndEmit,
        ),
      ),
    ),
  );

  @override
  void dispose() {
    _nameController.dispose();
    _documentController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _streetController.dispose();
    _zipCodeController.dispose();
    _neighborhoodController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    super.dispose();
  }

  /// Processa a troca do tipo de pessoa e limpa o documento atual.
  void _onPersonTypeChanged(PersonType? selectedType) {
    if (selectedType == null || selectedType == _selectedPersonType) {
      return;
    }

    setState(() {
      _selectedPersonType = selectedType;
      _documentController.clear();
    });
  }

  /// Valida o formulário e emite os dados tratados sem máscara no documento.
  void _validateAndEmit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final formData = PersonRegistrationFormData(
      personType: _selectedPersonType,
      name: _nameController.text.trim(),
      document: _documentController.text.replaceAll(Constants.nonNumericRegExp, ''),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      street: _streetController.text.trim(),
      zipCode: _zipCodeController.text.trim(),
      neighborhood: _neighborhoodController.text.trim(),
      city: _cityController.text.trim(),
      state: _stateController.text.trim(),
    );

    context.read<PersonBloc>().add(PersonEvent.submit(formData));
  }
}
