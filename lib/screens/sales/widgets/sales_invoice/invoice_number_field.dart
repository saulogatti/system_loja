import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/sales/cubit/sales_invoice_cubit.dart';
import 'package:system_loja/screens/sales/cubit/sales_invoice_state.dart';
import 'package:system_loja/screens/utils/validators.dart';

/// Campo do número da nota sincronizado com [SalesInvoiceCubit].
class InvoiceNumberField extends StatefulWidget {
  const InvoiceNumberField({super.key});

  @override
  State<InvoiceNumberField> createState() => _InvoiceNumberFieldState();
}

class _InvoiceNumberFieldState extends State<InvoiceNumberField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final initial = context.read<SalesInvoiceCubit>().state.form.invoiceNumber;
    _controller = TextEditingController(text: initial);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocConsumer<SalesInvoiceCubit, SalesInvoiceState>(
    listenWhen: (previous, current) =>
        previous.form.invoiceNumber != current.form.invoiceNumber ||
        previous.form.enableCodeGeneration != current.form.enableCodeGeneration,
    listener: (context, state) {
      final n = state.form.invoiceNumber;
      if (_controller.text != n) {
        _controller.value = TextEditingValue(
          text: n,
          selection: TextSelection.collapsed(offset: n.length),
        );
      }
    },
    builder: (context, state) {
      final form = state.form;
      final palette = LumenThemeExt.of(context).palette;
      return LumenTextField(
        label: '${context.l10n.salesInvoiceNumberLabel} *',
        hint: form.enableCodeGeneration
            ? context.l10n.salesInvoiceNumberAutoHint
            : context.l10n.salesInvoiceNumberHint,
        icon: Icons.numbers,
        readOnly: form.enableCodeGeneration,
        controller: _controller,
        textInputAction: TextInputAction.next,
        onChanged: context.read<SalesInvoiceCubit>().updateInvoiceNumber,
        suffix: LumenIconButton.ghost(
          tooltip: form.enableCodeGeneration
              ? context.l10n.salesAutoNumberDisable
              : context.l10n.salesAutoNumberEnable,
          onPressed: () => context.read<SalesInvoiceCubit>().toggleAutoInvoiceNumber(),
          icon: Icons.generating_tokens_outlined,
          accentColor: form.enableCodeGeneration ? palette.primary : palette.textMuted,
        ),
        validator: (value) => form.enableCodeGeneration
            ? null
            : validateRequired(context.l10n, value, context.l10n.salesInvoiceNumberFieldName),
      );
    },
  );
}
