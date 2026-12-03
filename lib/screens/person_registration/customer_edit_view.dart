import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_customer_repository.dart';
import 'package:system_loja/core/models/address.dart';
import 'package:system_loja/core/models/customer.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/person_registration/cubit/customer_edit_cubit.dart';
import 'package:system_loja/screens/person_registration/cubit/customer_edit_state.dart';
import 'package:system_loja/screens/utils/locale_format.dart';
import 'package:system_loja/screens/utils/validators.dart';
import 'package:system_loja/screens/widgets/address_form.dart';
import 'package:system_loja/screens/widgets/text_form_field_cpf.dart';
import 'package:system_loja/screens/widgets/text_form_field_email.dart';
import 'package:system_loja/screens/widgets/text_form_field_phone.dart';

/// Edição de um [Customer] já cadastrado.
///
/// {@category apresentacao}
/// {@subCategory Cadastros}
@RoutePage()
class CustomerEditView extends StatefulWidget implements AutoRouteWrapper {
  const CustomerEditView({required this.customer, super.key});
  final Customer customer;

  @override
  State<CustomerEditView> createState() => _CustomerEditViewState();

  @override
  Widget wrappedRoute(BuildContext context) => BlocProvider(
    create: (_) => CustomerEditCubit(appInjection.get<ICustomerRepository>()),
    child: this,
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Customer>('customer', customer));
  }
}

class _CustomerEditViewState extends State<CustomerEditView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _cpfController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _streetController;
  late final TextEditingController _zipCodeController;
  late final TextEditingController _neighborhoodController;
  late final TextEditingController _cityController;
  late final TextEditingController _stateController;

  bool _isLoadingDialogOpen = false;

  @override
  Widget build(BuildContext context) => BlocListener<CustomerEditCubit, CustomerEditState>(
    listener: _onStateChanged,
    child: Scaffold(
      appBar: LumenAppBar(
        title: context.l10n.customerEditTitle,
        leading: const AutoLeadingButton(),
        actions: [
          LumenIconButton.ghost(
            tooltip: context.l10n.actionDelete,
            onPressed: _confirmDelete,
            icon: Icons.delete,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LumenTextField(
                controller: _nameController,
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.words,
                autofillHints: const [AutofillHints.name],
                textInputAction: TextInputAction.next,
                label: '${context.l10n.fieldFullName} *',
                hint: context.l10n.hintFullName,
                validator: (value) => combineValidators([
                  (v) => validateRequired(context.l10n, v, context.l10n.fieldFullName),
                  (v) => validateMinLength(context.l10n, v, 3, context.l10n.fieldFullName),
                ])(value),
              ),
              const SizedBox(height: 16),
              TextFormFieldCpf(cpfController: _cpfController),
              const SizedBox(height: 16),
              TextFormFieldEmail(emailController: _emailController, isEditing: true),
              const SizedBox(height: 16),
              TextFormFieldPhone(telefoneController: _phoneController, isEditing: true),
              const SizedBox(height: 16),
              AddressForm(
                streetController: _streetController,
                zipCodeController: _zipCodeController,
                neighborhoodController: _neighborhoodController,
                cityController: _cityController,
                stateController: _stateController,
              ),
              const SizedBox(height: 16),
              _buildReadOnlyDateField(
                label: context.l10n.fieldRegistrationDate,
                value: context.formatDateTime(widget.customer.registrationDate),
              ),
              const SizedBox(height: 16),
              _buildReadOnlyDateField(
                label: context.l10n.fieldLastUpdate,
                value: context.formatDateTime(widget.customer.lastUpdatedDate),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: LumenButton.outline(
                      onPressed: () => context.router.maybePop(false),
                      label: context.l10n.actionBack,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: LumenButton(
                      onPressed: _saveChanges,
                      label: context.l10n.actionSaveChanges,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );

  @override
  void dispose() {
    _nameController.dispose();
    _cpfController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _streetController.dispose();
    _zipCodeController.dispose();
    _neighborhoodController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    final customer = widget.customer;
    _nameController = TextEditingController(text: customer.name);
    _cpfController = TextEditingController(text: customer.cpf);
    _emailController = TextEditingController(text: customer.email ?? '');
    _phoneController = TextEditingController(text: customer.phone ?? '');
    _streetController = TextEditingController(text: customer.address.street);
    _zipCodeController = TextEditingController(text: customer.address.zipCode);
    _neighborhoodController = TextEditingController(text: customer.address.neighborhood);
    _cityController = TextEditingController(text: customer.address.city);
    _stateController = TextEditingController(text: customer.address.state);
  }

  Future<void> _confirmDelete() async {
    final shouldDelete = await showLumenDialog<bool>(
      context: context,
      title: context.l10n.customerDeleteTitle,
      content: Text(context.l10n.personDeleteConfirm(widget.customer.name)),
      actions: [
        LumenButton.outline(
          label: context.l10n.actionCancel,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(false),
        ),
        LumenButton.danger(
          label: context.l10n.actionDelete,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(true),
        ),
      ],
    );

    if (!mounted) {
      return;
    }

    if (shouldDelete == true) {
      await context.read<CustomerEditCubit>().deleteCustomer(widget.customer.id);
    }
  }

  void _hideLoadingIfNeeded() {
    if (!_isLoadingDialogOpen) {
      return;
    }
    Navigator.of(context, rootNavigator: true).pop();
    _isLoadingDialogOpen = false;
  }

  String? _nullableTrim(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return trimmed;
  }

  void _onStateChanged(BuildContext context, CustomerEditState state) {
    if (state is CustomerEditLoading) {
      _showLoading();
      return;
    }

    _hideLoadingIfNeeded();

    if (state is CustomerEditSaved) {
      showLumenSnackBar(context: context, message: state.message, tone: LumenStatusTone.success);
      context.router.maybePop(true);
      return;
    }

    if (state is CustomerEditDeleted) {
      showLumenSnackBar(context: context, message: state.message, tone: LumenStatusTone.success);
      context.router.maybePop(true);
      return;
    }

    if (state is CustomerEditError) {
      showLumenSnackBar(context: context, message: state.message, tone: LumenStatusTone.danger);
    }
  }

  void _saveChanges() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final updated = Customer(
      id: widget.customer.id,
      name: _nameController.text.trim(),
      cpf: widget.customer.cpf,
      email: _nullableTrim(_emailController.text),
      phone: _nullableTrim(_phoneController.text),
      address: Address(
        street: _streetController.text.trim(),
        zipCode: _zipCodeController.text.trim(),
        neighborhood: _neighborhoodController.text.trim(),
        city: _cityController.text.trim(),
        state: _stateController.text.trim(),
      ),
      registrationDate: widget.customer.registrationDate,
      lastUpdatedDate: DateTime.now(),
    );

    context.read<CustomerEditCubit>().updateCustomer(updated);
  }

  void _showLoading() {
    if (_isLoadingDialogOpen) {
      return;
    }
    _isLoadingDialogOpen = true;
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: LumenCircularProgress()),
    );
  }

  Widget _buildReadOnlyDateField({required String label, required String value}) => LumenTextField(
    initialValue: value,
    label: label,
    hint: context.l10n.hintDate,
    icon: Icons.event_note,
    readOnly: true,
    enabled: false,
  );
}
