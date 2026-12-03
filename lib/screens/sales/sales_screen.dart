import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/company.dart';
import 'package:system_loja/core/models/customer.dart';
import 'package:system_loja/core/models/invoice.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/route/route_app.gr.dart';
import 'package:system_loja/screens/sales/cubit/sales_cubit.dart';
import 'package:system_loja/screens/sales/cubit/sales_state.dart';
import 'package:system_loja/screens/sales/sales_messages.dart';
import 'package:system_loja/screens/sales/widgets/invoice_card.dart';
import 'package:system_loja/screens/sales/widgets/invoice_overview_bottom_sheet.dart';
import 'package:system_loja/screens/utils/locale_format.dart';
import 'package:system_loja/screens/widgets/empty_widget.dart';
import 'package:system_loja/screens/widgets/loading_overlay.dart';

/// Tela de listagem e acompanhamento das notas de venda e compra.
///
/// {@category apresentacao}
/// {@subCategory Vendas}
@RoutePage()
class SalesView extends StatefulWidget {
  const SalesView({super.key});

  @override
  State<SalesView> createState() => _SalesViewState();
}

class _SalesLoadedAllViewData {
  const _SalesLoadedAllViewData({
    required this.products,
    required this.paymentMethods,
    required this.customers,
    required this.companies,
  });
  final List<Product> products;
  final List<PaymentMethodType> paymentMethods;
  final Map<int, Customer> customers;
  final Map<int, Company> companies;
}

class _SalesViewState extends State<SalesView> {
  static const SliverGridDelegateWithMaxCrossAxisExtent _invoiceGridDelegate =
      SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 350,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 188,
      );

  @override
  Widget build(BuildContext context) {
    // Usar o SalesCubit do contexto (Provider global)
    final salesCubit = context.read<SalesCubit>();

    return Scaffold(
      body: BlocConsumer<SalesCubit, SalesState>(
        // REMOVIDO: bloc: _salesCubit,
        listener: (context, state) {
          switch (state) {
            case SalesInitial():
              break;

            case SalesError():
              showLumenSnackBar(
                context: context,
                message: salesErrorText(
                  context.l10n,
                  kind: state.kind,
                  detail: state.detail,
                  repositoryFallback: context.l10n.salesLoadInvoicesError,
                ),
                tone: LumenStatusTone.danger,
              );
            case SalesLoadProductsFailure():
              showLumenSnackBar(
                context: context,
                message: salesErrorText(
                  context.l10n,
                  kind: state.kind,
                  detail: state.detail,
                  repositoryFallback: context.l10n.salesLoadProductsError,
                ),
                tone: LumenStatusTone.danger,
              );
            case SalesLoaded() || SalesLoadedCustomers() || SalesLoadedAll():
              break;
            case SalesLoading():
              // Loading overlay é exibido através do builder
              break;
            case SalesSaved():
              showLumenSnackBar(
                context: context,
                message: context.l10n.salesSavedSuccess(state.items.values.last.data.invoiceNumber),
                tone: LumenStatusTone.success,
              );
              salesCubit.loadProducts();
              // CORRIGIDO: Usar AutoRouter
              context.router.maybePop(true);
            case SalesLoadingProducts():
              // Loading overlay é exibido através do builder
              break;
          }
        },
        builder: (context, state) {
          final palette = LumenThemeExt.of(context).palette;
          final invoices = _extractInvoices(state);
          final totalValue = invoices.fold<double>(
            0,
            (sum, invoice) => sum + invoice.data.totalValue,
          );

          return Stack(
            children: [
              Column(
                children: [
                  if (invoices.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: SizedBox(
                        width: double.infinity,
                        child: LumenCard(
                          glow: true,
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.analytics_outlined, color: palette.primary, size: 24),
                                  const SizedBox(width: 8),
                                  Text(
                                    context.l10n.salesTotalSalesValue,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: palette.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                context.formatCurrency(totalValue),
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: palette.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                context.l10n.salesInvoiceCount(invoices.length),
                                style: TextStyle(fontSize: 14, color: palette.textMuted),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  Expanded(
                    child: invoices.isEmpty
                        ? EmptyWidget(
                            message: context.l10n.salesEmptyInvoices,
                            subMessage: context.l10n.salesEmptyInvoicesSub,
                            icon: Icons.receipt_long,
                            semanticLabel: context.l10n.salesEmptyInvoicesSemantic,
                          )
                        : GridView.builder(
                            padding: const EdgeInsets.all(12),
                            gridDelegate: _invoiceGridDelegate,
                            itemCount: invoices.length,
                            itemBuilder: (context, index) {
                              final nf = invoices[index];
                              return InvoiceCard(
                                invoice: nf,
                                onTap: () => _mostrarDetalhesNota(nf),
                              );
                            },
                          ),
                  ),
                ],
              ),
              // Exibe o overlay de loading quando necessário
              if (state is SalesLoading || state is SalesLoadingProducts)
                LoadingOverlay(
                  message: switch (state) {
                    SalesLoading() => context.l10n.salesLoadingSales,
                    SalesLoadingProducts() => context.l10n.salesLoadingProducts,
                    _ => context.l10n.loading,
                  },
                ),
            ],
          );
        },
      ),
      floatingActionButton: LumenFab.extended(
        onPressed: () => _adicionarNotaFiscal(salesCubit),
        icon: Icons.add,
        label: context.l10n.salesNewInvoice,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    // Usar o cubit do contexto após o primeiro frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final salesCubit = context.read<SalesCubit>();
      salesCubit.loadProducts();
    });
  }

  Future<void> _adicionarNotaFiscal(SalesCubit salesCubit) async {
    final viewData = _extractLoadedAll(salesCubit.state);
    if (viewData == null) {
      showLumenSnackBar(
        context: context,
        message: context.l10n.salesWaitForData,
        tone: LumenStatusTone.warning,
      );
      return;
    }

    if (viewData.customers.isEmpty && viewData.companies.isEmpty) {
      showLumenSnackBar(
        context: context,
        message: context.l10n.salesNoPeopleRegistered,
        tone: LumenStatusTone.danger,
      );
      return;
    }

    if (viewData.products.isEmpty) {
      showLumenSnackBar(
        context: context,
        message: context.l10n.salesNoProductsRegistered,
        tone: LumenStatusTone.danger,
      );
      return;
    }

    final result = await context.router.root.push(
      SalesInvoiceRoute(
        paymentMethods: viewData.paymentMethods,
        products: viewData.products,
        salesCubit: salesCubit,
        customers: viewData.customers,
        companies: viewData.companies,
      ),
    );

    if (result == true) {
      await salesCubit.loadProducts();
    }
  }

  List<Invoice> _extractInvoices(SalesState state) => switch (state) {
    SalesLoadedAll(:final invoices) => invoices.values.toList(growable: false),
    SalesLoaded(:final items) || SalesSaved(:final items) => items.values.toList(growable: false),
    _ => const <Invoice>[],
  };

  _SalesLoadedAllViewData? _extractLoadedAll(SalesState state) => switch (state) {
    SalesLoadedAll(:final products, :final paymentMethods, :final customers, :final companies) =>
      _SalesLoadedAllViewData(
        products: products,
        paymentMethods: paymentMethods,
        customers: customers,
        companies: companies,
      ),
    _ => null,
  };

  void _mostrarDetalhesNota(Invoice nf) {
    InvoiceOverviewBottomSheet.show(context, nf);
  }
}
