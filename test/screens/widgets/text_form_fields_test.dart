import 'package:flutter_test/flutter_test.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/widgets/text_form_field_cpf.dart';
import 'package:system_loja/screens/widgets/text_form_field_email.dart';
import 'package:system_loja/screens/widgets/text_form_field_phone.dart';

Future<TextField> _pumpField(WidgetTester tester, Widget field) async {
  await tester.pumpWidget(MaterialApp(home: Scaffold(body: field)));
  expect(find.byType(LumenTextField), findsOneWidget);
  return tester.widget<TextField>(find.byType(TextField));
}

void main() {
  testWidgets('TextFormFieldCpf: sem autocorreção, desabilitado por padrão', (tester) async {
    final field = await _pumpField(
      tester,
      TextFormFieldCpf(cpfController: TextEditingController()),
    );

    expect(find.text('CPF'), findsOneWidget);
    expect(field.autocorrect, isFalse);
    expect(field.enableSuggestions, isFalse);
    expect(field.keyboardType, TextInputType.number);
    expect(field.enabled, isFalse);
  });

  testWidgets('TextFormFieldEmail: sem autocorreção e com autofill de e-mail', (tester) async {
    final field = await _pumpField(
      tester,
      TextFormFieldEmail(emailController: TextEditingController(), isEditing: true),
    );

    expect(find.text('Email'), findsOneWidget);
    expect(field.autocorrect, isFalse);
    expect(field.enableSuggestions, isFalse);
    expect(field.keyboardType, TextInputType.emailAddress);
    expect(field.autofillHints, contains(AutofillHints.email));
    expect(field.enabled, isTrue);
  });

  testWidgets('TextFormFieldEmail valida formato dentro de um Form', (tester) async {
    final formKey = GlobalKey<FormState>();
    final controller = TextEditingController(text: 'invalido');
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Form(
            key: formKey,
            child: TextFormFieldEmail(emailController: controller, isEditing: true),
          ),
        ),
      ),
    );

    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Email inválido'), findsOneWidget);

    controller.text = 'nome@exemplo.com';
    expect(formKey.currentState!.validate(), isTrue);
  });

  testWidgets('TextFormFieldPhone: teclado de telefone e autofill', (tester) async {
    final field = await _pumpField(
      tester,
      TextFormFieldPhone(telefoneController: TextEditingController(), isEditing: false),
    );

    expect(find.text('Telefone'), findsOneWidget);
    expect(field.keyboardType, TextInputType.phone);
    expect(field.autofillHints, contains(AutofillHints.telephoneNumber));
    expect(field.enabled, isFalse);
  });
}
