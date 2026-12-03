import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/text_formatters.dart';

class AddressForm extends StatelessWidget {
  const AddressForm({
    required this.streetController,
    required this.zipCodeController,
    required this.neighborhoodController,
    required this.cityController,
    required this.stateController,
    super.key,
  });

  /// Lista de estados brasileiros (UF)
  static const List<BrazilianState> brazilianStates = BrazilianState.values;
  final TextEditingController streetController;
  final TextEditingController zipCodeController;
  final TextEditingController neighborhoodController;
  final TextEditingController cityController;
  final TextEditingController stateController;

  /// Estado correspondente ao texto de [stateController], ou `null` se vazio.
  static BrazilianState? stateFromText(String text) => text.isEmpty
      ? null
      : BrazilianState.values.firstWhere(
          (state) => state.displayName.toLowerCase() == text.toLowerCase(),
          orElse: () => BrazilianState.values.first,
        );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        Text(
          l10n.fieldAddress,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: LumenThemeExt.of(context).palette.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        LumenTextField(
          controller: streetController,
          label: l10n.fieldStreet,
          hint: l10n.hintStreet,
          icon: Icons.location_on,
          keyboardType: TextInputType.streetAddress,
          textCapitalization: TextCapitalization.words,
          autofillHints: const [AutofillHints.streetAddressLine1],
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: LumenTextField(
                controller: zipCodeController,
                label: l10n.fieldZipCode,
                hint: '00000-000',
                icon: Icons.markunread_mailbox,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.postalCode],
                textInputAction: TextInputAction.next,
                inputFormatters: [CepTextInputFormatter()],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: LumenTextField(
                controller: neighborhoodController,
                label: l10n.fieldNeighborhood,
                hint: l10n.hintNeighborhood,
                icon: Icons.map,
                textCapitalization: TextCapitalization.words,
                autofillHints: const [AutofillHints.sublocality],
                textInputAction: TextInputAction.next,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        LumenTextField(
          controller: cityController,
          label: l10n.fieldCity,
          hint: l10n.hintCity,
          icon: Icons.location_city,
          textCapitalization: TextCapitalization.words,
          autofillHints: const [AutofillHints.addressCity],
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        // LumenDropdown é controlado: reconstrói quando o texto do estado muda.
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: stateController,
          builder: (context, stateValue, _) => LumenDropdown<BrazilianState>(
            value: stateFromText(stateValue.text),
            label: l10n.fieldState,
            hint: l10n.hintState,
            icon: Icons.map,
            items: [
              for (final state in brazilianStates)
                LumenDropdownItem<BrazilianState>(value: state, label: state.displayName),
            ],
            onChanged: (newValue) {
              if (newValue != null) {
                stateController.text = newValue.displayName;
              }
            },
          ),
        ),
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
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
  }
}

enum BrazilianState {
  ac,
  al,
  ap,
  am,
  ba,
  ce,
  df,
  es,
  go,
  ma,
  mt,
  ms,
  mg,
  pa,
  pb,
  pr,
  pe,
  pi,
  rj,
  rn,
  rs,
  ro,
  rr,
  sc,
  sp,
  se,
  to;

  String get displayName {
    switch (this) {
      case BrazilianState.ac:
        return 'Acre';
      case BrazilianState.al:
        return 'Alagoas';
      case BrazilianState.ap:
        return 'Amapá';
      case BrazilianState.am:
        return 'Amazonas';
      case BrazilianState.ba:
        return 'Bahia';
      case BrazilianState.ce:
        return 'Ceará';
      case BrazilianState.df:
        return 'Distrito Federal';
      case BrazilianState.es:
        return 'Espírito Santo';
      case BrazilianState.go:
        return 'Goiás';
      case BrazilianState.ma:
        return 'Maranhão';
      case BrazilianState.mt:
        return 'Mato Grosso';
      case BrazilianState.ms:
        return 'Mato Grosso do Sul';
      case BrazilianState.mg:
        return 'Minas Gerais';
      case BrazilianState.pa:
        return 'Pará';
      case BrazilianState.pb:
        return 'Paraíba';
      case BrazilianState.pr:
        return 'Paraná';
      case BrazilianState.pe:
        return 'Pernambuco';
      case BrazilianState.pi:
        return 'Piauí';
      case BrazilianState.rj:
        return 'Rio de Janeiro';
      case BrazilianState.rn:
        return 'Rio Grande do Norte';
      case BrazilianState.rs:
        return 'Rio Grande do Sul';
      case BrazilianState.ro:
        return 'Rondônia';
      case BrazilianState.rr:
        return 'Roraima';
      case BrazilianState.sc:
        return 'Santa Catarina';
      case BrazilianState.sp:
        return 'São Paulo';
      case BrazilianState.se:
        return 'Sergipe';
      case BrazilianState.to:
        return 'Tocantins';
    }
  }
}
