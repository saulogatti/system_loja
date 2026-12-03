import 'package:flutter_test/flutter_test.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/widgets/address_form.dart';

void main() {
  testWidgets('AddressForm fields have correct keyboardType, autofillHints, and textInputAction', (
    tester,
  ) async {
    final streetController = TextEditingController();
    final zipCodeController = TextEditingController();
    final neighborhoodController = TextEditingController();
    final cityController = TextEditingController();
    final stateController = TextEditingController();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: AddressForm(
              streetController: streetController,
              zipCodeController: zipCodeController,
              neighborhoodController: neighborhoodController,
              cityController: cityController,
              stateController: stateController,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Endereço'), findsOneWidget);

    // Get fields
    final fields = tester.widgetList<TextField>(find.byType(TextField)).toList();

    // TextField widgets wrap the TextFormField data internally.
    // Field 0: Rua
    expect(fields[0].keyboardType, TextInputType.streetAddress);
    expect(fields[0].autofillHints, contains(AutofillHints.streetAddressLine1));
    expect(fields[0].textInputAction, TextInputAction.next);

    // Field 1: CEP
    expect(fields[1].keyboardType, TextInputType.number);
    expect(fields[1].autofillHints, contains(AutofillHints.postalCode));
    expect(fields[1].textInputAction, TextInputAction.next);

    // Field 2: Bairro
    expect(fields[2].autofillHints, contains(AutofillHints.sublocality));
    expect(fields[2].textInputAction, TextInputAction.next);

    // Field 3: Cidade
    expect(fields[3].autofillHints, contains(AutofillHints.addressCity));
    expect(fields[3].textInputAction, TextInputAction.next);

    // Rua, Bairro e Cidade capitalizam palavras; CEP não.
    expect(fields[0].textCapitalization, TextCapitalization.words);
    expect(fields[1].textCapitalization, TextCapitalization.none);
    expect(fields[2].textCapitalization, TextCapitalization.words);
    expect(fields[3].textCapitalization, TextCapitalization.words);

    // Check Estado dropdown
    expect(find.byType(LumenDropdown<BrazilianState>), findsOneWidget);
    expect(find.text('Estado'), findsWidgets);
  });

  testWidgets('AddressForm mostra o estado do controller e acompanha a mudança', (tester) async {
    final stateController = TextEditingController(text: 'Bahia');

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: AddressForm(
              streetController: TextEditingController(),
              zipCodeController: TextEditingController(),
              neighborhoodController: TextEditingController(),
              cityController: TextEditingController(),
              stateController: stateController,
            ),
          ),
        ),
      ),
    );

    LumenDropdown<BrazilianState> dropdown() =>
        tester.widget<LumenDropdown<BrazilianState>>(find.byType(LumenDropdown<BrazilianState>));

    expect(dropdown().value, BrazilianState.ba);

    stateController.text = 'São Paulo';
    await tester.pump();
    expect(dropdown().value, BrazilianState.sp);

    dropdown().onChanged!(BrazilianState.rj);
    await tester.pump();
    expect(stateController.text, 'Rio de Janeiro');
    expect(dropdown().value, BrazilianState.rj);
  });
}
