import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/person_registration/models/person_registration_form_data.dart';
import 'package:system_loja/screens/utils/text_formatters.dart';
import 'package:system_loja/screens/utils/validators.dart';
import 'package:system_loja/screens/widgets/address_form.dart';
import 'package:system_loja/screens/widgets/text_form_field_email.dart';
import 'package:system_loja/screens/widgets/text_form_field_phone.dart';

/// Renderiza o formulário dinâmico para cadastro de pessoa física ou jurídica.
class PersonRegistrationForm extends StatelessWidget {
  const PersonRegistrationForm({
    required this.formKey,
    required this.selectedPersonType,
    required this.onPersonTypeChanged,
    required this.nameController,
    required this.documentController,
    required this.emailController,
    required this.phoneController,
    required this.streetController,
    required this.zipCodeController,
    required this.neighborhoodController,
    required this.cityController,
    required this.stateController,
    required this.onSubmit,
    super.key,
  });
  final GlobalKey<FormState> formKey;
  final PersonType selectedPersonType;
  final ValueChanged<PersonType?> onPersonTypeChanged;
  final TextEditingController nameController;
  final TextEditingController documentController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController streetController;
  final TextEditingController zipCodeController;
  final TextEditingController neighborhoodController;
  final TextEditingController cityController;
  final TextEditingController stateController;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isIndividual = selectedPersonType == PersonType.individual;
    final documentLabel = isIndividual ? l10n.fieldCpf : l10n.fieldCnpj;
    final nameLabel = isIndividual ? l10n.fieldFullName : l10n.fieldCompanyName;

    return Form(
      key: formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.personRegistrationTitle,
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          LumenSegmentedControl(
            items: PersonType.values
                .map(
                  (type) => LumenTabItem(
                    label: type == PersonType.individual
                        ? l10n.personTypeIndividual
                        : l10n.personTypeCompany,
                    icon: type == PersonType.individual ? Icons.person : Icons.business,
                  ),
                )
                .toList(),
            selectedIndex: PersonType.values.indexOf(selectedPersonType),
            onChanged: (index) => onPersonTypeChanged(PersonType.values[index]),
          ),
          const SizedBox(height: 16),
          LumenTextField(
            controller: nameController,
            keyboardType: TextInputType.name,
            textCapitalization: TextCapitalization.words,
            autofillHints: [
              switch (selectedPersonType) {
                PersonType.individual => AutofillHints.name,
                _ => AutofillHints.organizationName,
              },
            ],
            textInputAction: TextInputAction.next,
            label: '$nameLabel *',
            hint: isIndividual ? l10n.hintFullName : l10n.hintCompanyName,
            icon: isIndividual ? Icons.person : Icons.business,
            validator: (value) => combineValidators([
              (v) => validateRequired(l10n, v, nameLabel),
              (v) => validateMinLength(l10n, v, 3, nameLabel),
            ])(value),
          ),
          const SizedBox(height: 16),
          LumenTextField(
            key: ValueKey<PersonType>(selectedPersonType),
            controller: documentController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            autocorrect: false,
            enableSuggestions: false,
            label: '$documentLabel *',
            icon: Icons.badge,
            hint: isIndividual ? '000.000.000-00' : '00.000.000/0000-00',
            inputFormatters: _documentInputFormatters(selectedPersonType),
            validator: (value) => validateRequired(l10n, value, documentLabel),
          ),
          const SizedBox(height: 16),
          TextFormFieldEmail(emailController: emailController, isEditing: true),
          const SizedBox(height: 16),
          TextFormFieldPhone(telefoneController: phoneController, isEditing: true),
          const SizedBox(height: 16),
          AddressForm(
            streetController: streetController,
            zipCodeController: zipCodeController,
            neighborhoodController: neighborhoodController,
            cityController: cityController,
            stateController: stateController,
          ),
          const SizedBox(height: 24),
          LumenButton(
            onPressed: onSubmit,
            icon: Icons.check_circle_outline,
            label: l10n.personValidateData,
            expand: true,
          ),
        ],
      ),
    );
  }

  /// Retorna os formatadores de entrada do documento por tipo de pessoa.
  List<TextInputFormatter> _documentInputFormatters(PersonType personType) {
    if (personType == PersonType.individual) {
      return [CpfTextInputFormatter()];
    }

    return [CnpjTextInputFormatter()];
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<GlobalKey<FormState>>('formKey', formKey));
    properties.add(EnumProperty<PersonType>('selectedPersonType', selectedPersonType));
    properties.add(
      ObjectFlagProperty<ValueChanged<PersonType?>>.has('onPersonTypeChanged', onPersonTypeChanged),
    );
    properties.add(DiagnosticsProperty<TextEditingController>('nameController', nameController));
    properties.add(
      DiagnosticsProperty<TextEditingController>('documentController', documentController),
    );
    properties.add(DiagnosticsProperty<TextEditingController>('emailController', emailController));
    properties.add(DiagnosticsProperty<TextEditingController>('phoneController', phoneController));
    properties.add(
      DiagnosticsProperty<TextEditingController>('streetController', streetController),
    );
    properties.add(
      DiagnosticsProperty<TextEditingController>('zipCodeController', zipCodeController),
    );
    properties.add(
      DiagnosticsProperty<TextEditingController>('neighborhoodController', neighborhoodController),
    );
    properties.add(DiagnosticsProperty<TextEditingController>('cityController', cityController));
    properties.add(DiagnosticsProperty<TextEditingController>('stateController', stateController));
    properties.add(ObjectFlagProperty<VoidCallback>.has('onSubmit', onSubmit));
  }
}
