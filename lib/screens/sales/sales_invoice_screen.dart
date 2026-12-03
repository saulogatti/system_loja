import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/company.dart';
import 'package:system_loja/core/models/customer.dart';
import 'package:system_loja/core/models/invoice_type.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/sales/cubit/sales_cubit.dart';
import 'package:system_loja/screens/sales/cubit/sales_invoice_cubit.dart';
import 'package:system_loja/screens/sales/cubit/sales_invoice_state.dart';
import 'package:system_loja/screens/sales/models/person_selection.dart';
import 'package:system_loja/screens/sales/sales_messages.dart';
import 'package:system_loja/screens/sales/widgets/sales_invoice/invoice_line_tile.dart';
import 'package:system_loja/screens/sales/widgets/sales_invoice/invoice_number_field.dart';
import 'package:system_loja/screens/sales/widgets/sales_invoice/invoice_quantity_dialog.dart';
import 'package:system_loja/screens/sales/widgets/sales_invoice/invoice_total_bar.dart';
import 'package:system_loja/screens/sales/widgets/sales_invoice/invoice_type_segmented.dart';
import 'package:system_loja/screens/sales/widgets/sales_invoice/select_product_dialog.dart';
import 'package:system_loja/screens/widgets/empty_widget.dart';

/// Evita SnackBar duplicado ao reemitir o mesmo [SalesInvoiceFeedback].
bool _shouldListenForFeedbackSnackBar(SalesInvoiceState previous, SalesInvoiceState current) {
  if (current is! SalesInvoiceFeedback) return false;
  if (previous is! SalesInvoiceFeedback) return true;
  return previous.message != current.message;
}

/// Tela de emissão e edição de nota fiscal de venda ou compra.
///
/// {@category apresentacao}
/// {@subCategory Vendas}
@RoutePage()
class SalesInvoiceScreen extends StatelessWidget {
  const SalesInvoiceScreen({
    required this.paymentMethods,
    required this.customers,
    required this.companies,
    required this.salesCubit,
    required this.products,
    super.key,
  });
  final List<PaymentMethodType> paymentMethods;
  final Map<int, Customer> customers;
  final Map<int, Company> companies;
  final SalesCubit salesCubit;
  final List<Product> products;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => SalesInvoiceCubit(salesCubit: salesCubit, paymentMethods: paymentMethods),
    child: _SalesInvoiceBody(
      paymentMethods: paymentMethods,
      customers: customers,
      companies: companies,
      products: products,
    ),
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IterableProperty<PaymentMethodType>('paymentMethods', paymentMethods));
    properties.add(DiagnosticsProperty<Map<int, Customer>>('customers', customers));
    properties.add(DiagnosticsProperty<Map<int, Company>>('companies', companies));
    properties.add(DiagnosticsProperty<SalesCubit>('salesCubit', salesCubit));
    properties.add(IterableProperty<Product>('products', products));
  }
}

class _SalesInvoiceBody extends StatefulWidget {
  const _SalesInvoiceBody({
    required this.paymentMethods,
    required this.customers,
    required this.companies,
    required this.products,
  });
  final List<PaymentMethodType> paymentMethods;

  final Map<int, Customer> customers;
  final Map<int, Company> companies;
  final List<Product> products;

  @override
  State<_SalesInvoiceBody> createState() => _SalesInvoiceBodyState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IterableProperty<PaymentMethodType>('paymentMethods', paymentMethods));
    properties.add(DiagnosticsProperty<Map<int, Customer>>('customers', customers));
    properties.add(DiagnosticsProperty<Map<int, Company>>('companies', companies));
    properties.add(IterableProperty<Product>('products', products));
  }
}

class _SalesInvoiceBodyState extends State<_SalesInvoiceBody> {
  final _formKey = GlobalKey<FormState>();

  late final List<PersonSelection> _personOptions = [
    ...widget.customers.values.map(CustomerSelection.new),
    ...widget.companies.values.map(CompanySelection.new),
  ];

  @override
  Widget build(BuildContext context) => BlocListener<SalesInvoiceCubit, SalesInvoiceState>(
    listenWhen: _shouldListenForFeedbackSnackBar,
    listener: (context, state) {
      if (state case SalesInvoiceFeedback(:final message)) {
        showLumenSnackBar(
          context: context,
          message: message.text(context.l10n),
          tone: LumenStatusTone.danger,
        );
        context.read<SalesInvoiceCubit>().consumeFeedback();
      }
    },
    child: Scaffold(
      appBar: LumenAppBar(
        title: context.l10n.salesInvoiceTitle,
        leading: const AutoLeadingButton(),
      ),
      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              sliver: SliverMainAxisGroup(
                slivers: [
                  const SliverToBoxAdapter(child: InvoiceNumberField()),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  SliverToBoxAdapter(
                    child: BlocSelector<SalesInvoiceCubit, SalesInvoiceState, InvoiceType>(
                      selector: (state) => state.form.invoiceType,
                      builder: (context, invoiceType) => InvoiceTypeSegmented(
                        invoiceType: invoiceType,
                        onChanged: context.read<SalesInvoiceCubit>().setInvoiceType,
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  SliverToBoxAdapter(
                    child: BlocSelector<SalesInvoiceCubit, SalesInvoiceState, PersonSelection?>(
                      selector: (state) => state.form.person,
                      builder: (context, person) => LumenDropdown<PersonSelection>(
                        value: person,
                        label: '${context.l10n.salesPersonLabel} *',
                        hint: context.l10n.hintFullName,
                        icon: person?.icon ?? Icons.person_search,
                        items: _personOptions
                            .map(
                              (p) => LumenDropdownItem<PersonSelection>(
                                value: p,
                                label: '${p.displayName} (${p.document})',
                              ),
                            )
                            .toList(),
                        onChanged: (value) => context.read<SalesInvoiceCubit>().setPerson(value),
                        validator: (value) {
                          if (value == null) {
                            return context.l10n.salesPersonRequired;
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  SliverToBoxAdapter(
                    child: BlocSelector<SalesInvoiceCubit, SalesInvoiceState, PaymentMethodType?>(
                      selector: (state) => state.form.paymentMethod,
                      builder: (context, paymentMethod) => LumenDropdown<PaymentMethodType>(
                        value: paymentMethod,
                        label: '${context.l10n.salesPaymentMethodLabel} *',
                        hint: context.l10n.salesPaymentMethodHint,
                        icon: Icons.payment,
                        items: widget.paymentMethods
                            .map(
                              (method) => LumenDropdownItem<PaymentMethodType>(
                                value: method,
                                label: method.name,
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value == null) return;
                          context.read<SalesInvoiceCubit>().setPaymentMethod(value);
                        },
                        validator: (value) {
                          if (value == null) {
                            return context.l10n.salesPaymentMethodRequired;
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  SliverToBoxAdapter(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          context.l10n.salesItemsTitle,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: LumenThemeExt.of(context).palette.textPrimary,
                          ),
                        ),
                        LumenButton(
                          label: context.l10n.salesAddItem,
                          icon: Icons.add,
                          onPressed: _onAddItem,
                        ),
                      ],
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  BlocBuilder<SalesInvoiceCubit, SalesInvoiceState>(
                    buildWhen: (previous, current) =>
                        previous.form.linesByProductId != current.form.linesByProductId ||
                        previous.form.orderedProductIds != current.form.orderedProductIds,
                    builder: (context, state) {
                      final orderedLines = state.form.buildOrderedLines();
                      if (orderedLines.isEmpty) {
                        return SliverToBoxAdapter(
                          child: EmptyWidget(
                            message: context.l10n.salesNoItems,
                            subMessage: context.l10n.salesNoItemsSub,
                            icon: Icons.remove_shopping_cart,
                            semanticLabel: context.l10n.salesNoItemsSemantic,
                          ),
                        );
                      }
                      return SliverList.builder(
                        itemCount: orderedLines.length,
                        itemBuilder: (context, index) {
                          final line = orderedLines[index];
                          return InvoiceLineTile(
                            entry: line,
                            onDelete: () => _confirmDelete(context, line.product),
                          );
                        },
                      );
                    },
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  SliverToBoxAdapter(
                    child: BlocSelector<SalesInvoiceCubit, SalesInvoiceState, double>(
                      selector: (state) => state.form.computeTotal(),
                      builder: (context, total) => InvoiceTotalBar(total: total),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  SliverToBoxAdapter(
                    child: BlocSelector<SalesInvoiceCubit, SalesInvoiceState, bool>(
                      selector: (state) => state.form.isSubmitting,
                      builder: (context, isSubmitting) => LumenButton(
                        label: context.l10n.salesSaveInvoice,
                        busy: isSubmitting,
                        expand: true,
                        onPressed: _onSave,
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 32)),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Future<void> _onAddItem() async {
    final product = await showDialog<Product>(
      context: context,
      builder: (context) => SelectProductDialog(products: widget.products),
    );

    if (product == null || !mounted) return;
    final invoiceCubit = context.read<SalesInvoiceCubit>();
    final quantity = await showDialog<int>(
      context: context,
      builder: (context) =>
          InvoiceQuantityDialog(product: product, invoiceType: invoiceCubit.state.form.invoiceType),
    );

    if (quantity == null || !mounted) return;

    invoiceCubit.addOrMergeLine(product, quantity);
  }

  void _onSave() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<SalesInvoiceCubit>().submit();
    }
  }

  Future<void> _confirmDelete(BuildContext context, Product product) async {
    final confirmed = await showLumenDialog<bool>(
      context: context,
      title: context.l10n.salesRemoveItemTitle,
      content: Text(context.l10n.salesRemoveItemConfirm(product.name)),
      actions: [
        LumenButton.outline(
          label: context.l10n.actionCancel,
          onPressed: () => Navigator.of(context).pop(false),
        ),
        LumenButton.danger(
          label: context.l10n.actionRemove,
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    );

    if (confirmed == true && context.mounted) {
      context.read<SalesInvoiceCubit>().removeLine(product.id);
    }
  }
}
