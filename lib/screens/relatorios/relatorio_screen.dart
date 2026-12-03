import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_category_repository.dart';
import 'package:system_loja/core/interface/i_product_repository.dart';
import 'package:system_loja/core/interface/i_sales_repository.dart';
import 'package:system_loja/core/models/invoice.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/core/models/report/product_invoice_movement.dart';
import 'package:system_loja/core/models/report/product_movement_summary.dart';
import 'package:system_loja/core/models/report/relatorio_overview_data.dart';
import 'package:system_loja/core/services/product_movement_report_service.dart';
import 'package:system_loja/core/services/relatorio_overview_service.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/relatorios/cubit/relatorio_cubit.dart';
import 'package:system_loja/screens/relatorios/cubit/relatorio_state.dart';
import 'package:system_loja/screens/relatorios/relatorio_messages.dart';
import 'package:system_loja/screens/sales/widgets/invoice_overview_bottom_sheet.dart';
import 'package:system_loja/screens/utils/locale_format.dart';
import 'package:system_loja/screens/widgets/empty_widget.dart';

/// Tela de relatórios com abas para notas fiscais (entrada/saída) e estoque.
///
/// {@category apresentacao}
/// {@subCategory Relatórios}
@RoutePage()
class RelatoriosScreen extends StatelessWidget implements AutoRouteWrapper {
  /// Cria uma instância de [RelatoriosScreen].
  const RelatoriosScreen({
    super.key,
    this.salesRepository,
    this.productRepository,
    this.categoryRepository,
  });
  final ISalesRepository? salesRepository;
  final IProductRepository? productRepository;
  final ICategoryRepository? categoryRepository;

  @override
  Widget build(BuildContext context) => const _RelatoriosBody();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<ISalesRepository?>('salesRepository', salesRepository));
    properties.add(
      DiagnosticsProperty<IProductRepository?>('productRepository', productRepository),
    );
    properties.add(
      DiagnosticsProperty<ICategoryRepository?>('categoryRepository', categoryRepository),
    );
  }

  @override
  Widget wrappedRoute(BuildContext context) => BlocProvider<RelatorioCubit>(
    create: (_) => RelatorioCubit(
      salesRepository ?? appInjection.get<ISalesRepository>(),
      productRepository ?? appInjection.get<IProductRepository>(),
      categoryRepository ?? appInjection.get<ICategoryRepository>(),
      appInjection.get<ProductMovementReportService>(),
      appInjection.get<RelatorioOverviewService>(),
    ),
    child: this,
  );
}

/// Corpo da tela de relatórios: abas e conteúdo conforme o estado do cubit.
class _RelatoriosBody extends StatefulWidget {
  const _RelatoriosBody();

  @override
  State<_RelatoriosBody> createState() => _RelatoriosBodyState();
}

class _RelatoriosBodyState extends State<_RelatoriosBody> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;

    return Column(
      children: [
        LumenTabs(
          items: [
            LumenTabItem(label: context.l10n.reportsTabInvoices, icon: Icons.receipt_long),
            LumenTabItem(label: context.l10n.fieldStock, icon: Icons.inventory_2),
          ],
          selectedIndex: _selectedTab,
          onChanged: (index) => setState(() => _selectedTab = index),
        ),
        Expanded(
          child: BlocBuilder<RelatorioCubit, RelatorioState>(
            builder: (context, state) => switch (state) {
              RelatorioInitial() ||
              RelatorioLoading() => const Center(child: LumenCircularProgress()),
              RelatorioError(:final kind, :final detail) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: palette.danger),
                    const SizedBox(height: 16),
                    Text(
                      kind.message(context.l10n, detail),
                      style: TextStyle(color: palette.danger),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    LumenButton(
                      onPressed: () => context.read<RelatorioCubit>().carregarRelatorios(),
                      icon: Icons.refresh,
                      label: context.l10n.actionRetry,
                    ),
                  ],
                ),
              ),
              RelatorioLoaded(
                :final categoryNamesById,
                :final entryInvoices,
                :final exitInvoices,
                :final estoqueOverview,
                :final notasOverview,
                :final products,
              ) =>
                IndexedStack(
                  index: _selectedTab,
                  children: [
                    _NotasFiscaisTab(
                      entryInvoices: entryInvoices,
                      exitInvoices: exitInvoices,
                      notasOverview: notasOverview,
                    ),
                    _EstoqueTab(
                      categoryNamesById: categoryNamesById,
                      products: products,
                      estoqueOverview: estoqueOverview,
                    ),
                  ],
                ),
            },
          ),
        ),
      ],
    );
  }
}

/// Aba de relatório de estoque de produtos.
class _EstoqueTab extends StatelessWidget {
  const _EstoqueTab({
    required this.categoryNamesById,
    required this.products,
    required this.estoqueOverview,
  });
  final Map<int, String> categoryNamesById;
  final List<Product> products;
  final RelatorioEstoqueOverviewData estoqueOverview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final sorted = estoqueOverview.produtosOrdenadosPorEstoque;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: _ResumoEstoqueRow(
            total: estoqueOverview.totalProdutos,
            semEstoque: estoqueOverview.produtosSemEstoque,
            estoqueBaixo: estoqueOverview.produtosComEstoqueBaixo,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: _SectionHeader(
            title: l10n.reportsProductsCount(products.length),
            icon: Icons.inventory_2,
            color: LumenThemeExt.of(context).palette.primary,
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => context.read<RelatorioCubit>().carregarRelatorios(),
            child: sorted.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    children: [
                      EmptyWidget(
                        message: l10n.reportsNoProducts,
                        subMessage: l10n.reportsProductListEmpty,
                        icon: Icons.inventory_2_outlined,
                        semanticLabel: l10n.reportsProductListEmptySemantic,
                      ),
                    ],
                  )
                : LumenGrid.extent(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    physics: const AlwaysScrollableScrollPhysics(),
                    maxCrossAxisExtent: 420,
                    mainAxisExtent: 128,
                    itemCount: sorted.length,
                    itemBuilder: (context, index) {
                      final product = sorted[index];
                      return _ProdutoTile(
                        product: product,
                        categoryName: _resolveCategoryName(context, product, categoryNamesById),
                        onTap: () => _openProductDetails(context, product),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Map<int, String>>('categoryNamesById', categoryNamesById));
    properties.add(IterableProperty<Product>('products', products));
    properties.add(
      DiagnosticsProperty<RelatorioEstoqueOverviewData>('estoqueOverview', estoqueOverview),
    );
  }

  void _openProductDetails(BuildContext context, Product product) {
    final cubit = context.read<RelatorioCubit>();
    cubit.prepareProductDetails(product);

    final currentState = cubit.state;
    if (currentState is! RelatorioLoaded || currentState.selectedProductDetails == null) {
      return;
    }

    final details = currentState.selectedProductDetails!;
    _ProductDetailsBottomSheet.show(
      context,
      product: product,
      // O nome vem do resolvedor da tela, que traduz "sem categoria"; o do cubit fica em pt.
      categoryName: _resolveCategoryName(context, product, currentState.categoryNamesById),
      entries: details.entries,
      exits: details.exits,
      summary: details.summary,
    );
  }

  String _resolveCategoryName(
    BuildContext context,
    Product product,
    Map<int, String> categoryNamesById,
  ) {
    final categoryId = product.categoryId;
    if (categoryId == null) {
      return context.l10n.reportsNoCategory;
    }
    return categoryNamesById[categoryId] ?? context.l10n.reportsCategoryNumber(categoryId);
  }
}

enum _InvoiceFilterType { entrada, saida }

/// Item de lista para uma nota fiscal.
class _InvoiceTile extends StatelessWidget {
  const _InvoiceTile({required this.invoice, required this.color});
  final Invoice invoice;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final data = invoice.data;
    final destino = data.personDisplayName;
    final formattedValue = context.formatCurrency(data.totalValue);
    final l10n = context.l10n;
    final semanticLabel = l10n.reportsInvoiceSemantic(
      data.invoiceNumber,
      destino,
      context.formatDateTime(data.issueDate),
      formattedValue,
    );

    return Semantics(
      button: true,
      label: semanticLabel,
      onTap: () => InvoiceOverviewBottomSheet.show(context, invoice),
      onTapHint: l10n.reportsViewInvoiceDetails,
      excludeSemantics: true,
      child: LumenCard(
        accent: color,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        onTap: () => InvoiceOverviewBottomSheet.show(context, invoice),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withValues(alpha: 0.15),
              child: Icon(Icons.receipt, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.reportsInvoiceShort(data.invoiceNumber),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(destino, maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(
                    context.formatDateTime(data.issueDate),
                    style: TextStyle(
                      fontSize: 12,
                      color: LumenThemeExt.of(context).palette.textMuted,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              formattedValue,
              style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Invoice>('invoice', invoice));
    properties.add(ColorProperty('color', color));
  }
}

class _MovementSection extends StatelessWidget {
  const _MovementSection({required this.title, required this.color, required this.movements});
  final String title;
  final Color color;
  final List<ProductInvoiceMovement> movements;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;

    return LumenCard(
      accent: color,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.history, color: color, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.reportsSectionCount(title, movements.length),
                  style: TextStyle(fontWeight: FontWeight.w700, color: color),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (movements.isEmpty)
            EmptyWidget(
              message: l10n.noRecordsFound,
              subMessage: l10n.reportsNoMovements,
              icon: Icons.search_off,
              semanticLabel: l10n.reportsNoMovementsSemantic,
            )
          else
            ...movements.map((movement) {
              final invoice = movement.invoice;
              final item = movement.item;
              Future<void> onTap() => InvoiceOverviewBottomSheet.show(context, invoice);
              final unitPrice = context.formatCurrency(item.unitPrice);
              final semanticLabel = l10n.reportsMovementSemantic(
                invoice.data.invoiceNumber,
                invoice.data.personDisplayName,
                context.formatDateTime(invoice.data.issueDate),
                item.quantity,
                unitPrice,
                context.formatCurrency(item.totalValue),
              );
              return Semantics(
                button: true,
                label: semanticLabel,
                excludeSemantics: true,
                onTap: onTap,
                onTapHint: l10n.reportsViewInvoiceDetails,
                child: LumenListTile(
                  onTap: onTap,
                  dense: true,
                  accentColor: color,
                  title: l10n.reportsMovementTitle(
                    invoice.data.invoiceNumber,
                    invoice.data.personDisplayName,
                  ),
                  subtitle: l10n.reportsMovementSubtitle(
                    context.formatDateTime(invoice.data.issueDate),
                    item.quantity,
                    unitPrice,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        context.formatCurrency(item.totalValue),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.chevron_right, color: palette.textMuted),
                    ],
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('title', title));
    properties.add(ColorProperty('color', color));
    properties.add(IterableProperty<ProductInvoiceMovement>('movements', movements));
  }
}

/// Aba de relatório de notas fiscais (entrada e saída).
class _NotasFiscaisTab extends StatefulWidget {
  const _NotasFiscaisTab({
    required this.entryInvoices,
    required this.exitInvoices,
    required this.notasOverview,
  });
  final Map<int, Invoice> entryInvoices;
  final Map<int, Invoice> exitInvoices;
  final RelatorioNotasOverviewData notasOverview;

  @override
  State<_NotasFiscaisTab> createState() => _NotasFiscaisTabState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Map<int, Invoice>>('entryInvoices', entryInvoices));
    properties.add(DiagnosticsProperty<Map<int, Invoice>>('exitInvoices', exitInvoices));
    properties.add(DiagnosticsProperty<RelatorioNotasOverviewData>('notasOverview', notasOverview));
  }
}

class _NotasFiscaisTabState extends State<_NotasFiscaisTab> {
  _InvoiceFilterType _selectedFilter = _InvoiceFilterType.entrada;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;
    final isShowingEntries = _selectedFilter == _InvoiceFilterType.entrada;
    final invoices = (isShowingEntries ? widget.entryInvoices.values : widget.exitInvoices.values)
        .toList();

    final entryTitle = l10n.reportsEntryInvoices(widget.entryInvoices.length);
    final exitTitle = l10n.reportsExitInvoices(widget.exitInvoices.length);
    final sectionTitle = isShowingEntries ? entryTitle : exitTitle;
    final sectionColor = isShowingEntries ? palette.success : palette.warning;
    final emptyMessage = isShowingEntries
        ? l10n.reportsNoEntryInvoices
        : l10n.reportsNoExitInvoices;

    return Material(
      type: MaterialType.transparency,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: _ResumoNotasRow(
              totalEntrada: widget.notasOverview.totalEntrada,
              countEntrada: widget.notasOverview.quantidadeEntradas,
              totalSaida: widget.notasOverview.totalSaida,
              countSaida: widget.notasOverview.quantidadeSaidas,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: _SectionHeader(
                    title: entryTitle,
                    icon: Icons.arrow_downward,
                    color: palette.success,
                    isSelected: isShowingEntries,
                    onTap: () {
                      setState(() {
                        _selectedFilter = _InvoiceFilterType.entrada;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SectionHeader(
                    title: exitTitle,
                    icon: Icons.arrow_upward,
                    color: palette.warning,
                    isSelected: !isShowingEntries,
                    onTap: () {
                      setState(() {
                        _selectedFilter = _InvoiceFilterType.saida;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: _SectionHeader(
              title: sectionTitle,
              icon: isShowingEntries ? Icons.arrow_downward : Icons.arrow_upward,
              color: sectionColor,
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => context.read<RelatorioCubit>().carregarRelatorios(),
              child: invoices.isEmpty
                  ? ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                      children: [
                        EmptyWidget(
                          message: emptyMessage,
                          subMessage: l10n.reportsListEmpty,
                          icon: Icons.receipt_long_outlined,
                          semanticLabel: l10n.reportsListEmptySemantic(emptyMessage),
                        ),
                      ],
                    )
                  : LumenGrid.extent(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                      physics: const AlwaysScrollableScrollPhysics(),
                      maxCrossAxisExtent: 350,
                      mainAxisExtent: 132,
                      itemCount: invoices.length,
                      itemBuilder: (context, index) =>
                          _InvoiceTile(invoice: invoices[index], color: sectionColor),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductDetailsBottomSheet extends StatelessWidget {
  const _ProductDetailsBottomSheet({
    required this.product,
    required this.categoryName,
    required this.entries,
    required this.exits,
    required this.summary,
  });
  final Product product;
  final String categoryName;
  final List<ProductInvoiceMovement> entries;
  final List<ProductInvoiceMovement> exits;
  final ProductMovementSummary summary;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;

    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      children: [
        Text(product.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(l10n.reportsProductCode(product.code)),
        Text(l10n.reportsProductCategory(categoryName)),
        Text(l10n.reportsProductPrice(context.formatCurrency(product.price))),
        Text(l10n.reportsCurrentStock(product.stockQuantity)),
        const SizedBox(height: 12),
        _ProductMovementSummaryCard(summary: summary),
        const SizedBox(height: 16),
        _MovementSection(
          title: l10n.reportsProductEntries,
          color: palette.success,
          movements: entries,
        ),
        const SizedBox(height: 12),
        _MovementSection(title: l10n.reportsProductExits, color: palette.warning, movements: exits),
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Product>('product', product));
    properties.add(StringProperty('categoryName', categoryName));
    properties.add(IterableProperty<ProductInvoiceMovement>('entries', entries));
    properties.add(IterableProperty<ProductInvoiceMovement>('exits', exits));
    properties.add(DiagnosticsProperty<ProductMovementSummary>('summary', summary));
  }

  static Future<void> show(
    BuildContext context, {
    required Product product,
    required String categoryName,
    required List<ProductInvoiceMovement> entries,
    required List<ProductInvoiceMovement> exits,
    required ProductMovementSummary summary,
  }) => showLumenBottomSheet<void>(
    context: context,
    builder: (_) => _ProductDetailsBottomSheet(
      product: product,
      categoryName: categoryName,
      entries: entries,
      exits: exits,
      summary: summary,
    ),
  );
}

class _ProductMovementSummaryCard extends StatelessWidget {
  const _ProductMovementSummaryCard({required this.summary});
  final ProductMovementSummary summary;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;
    final saldoColor = summary.balanceQuantity >= 0 ? palette.success : palette.danger;
    return LumenCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.reportsMovementSummary, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          _SummaryLine(
            label: l10n.reportsEntries,
            quantityText: l10n.reportsUnitsShort(summary.totalEntryQuantity),
            valueText: context.formatCurrency(summary.totalEntryValue),
            color: palette.success,
          ),
          _SummaryLine(
            label: l10n.reportsExits,
            quantityText: l10n.reportsUnitsShort(summary.totalExitQuantity),
            valueText: context.formatCurrency(summary.totalExitValue),
            color: palette.warning,
          ),
          const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: LumenDivider()),
          _SummaryLine(
            label: l10n.reportsBalance,
            quantityText: l10n.reportsUnitsShort(summary.balanceQuantity),
            valueText: context.formatCurrency(summary.balanceValue),
            color: saldoColor,
            isBold: true,
          ),
        ],
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<ProductMovementSummary>('summary', summary));
  }
}

/// Item de lista para um produto com indicação de estoque.
class _ProdutoTile extends StatelessWidget {
  const _ProdutoTile({required this.product, required this.categoryName, required this.onTap});
  final Product product;
  final String categoryName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;
    final Color stockColor;
    final IconData stockIcon;

    if (product.stockQuantity == 0) {
      stockColor = palette.danger;
      stockIcon = Icons.remove_shopping_cart;
    } else if (product.stockQuantity <= 5) {
      stockColor = palette.warning;
      stockIcon = Icons.warning_amber;
    } else {
      stockColor = palette.success;
      stockIcon = Icons.check_circle_outline;
    }

    final semanticLabel = l10n.reportsProductSemantic(
      product.name,
      product.code,
      categoryName,
      product.stockQuantity,
      context.formatCurrency(product.price),
    );

    return Semantics(
      button: true,
      label: semanticLabel,
      excludeSemantics: true,
      onTap: onTap,
      onTapHint: l10n.reportsViewProductDetails,
      child: LumenCard(
        accent: stockColor,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Center(
          child: LumenListTile(
            onTap: onTap,
            accentColor: stockColor,
            leading: CircleAvatar(
              backgroundColor: stockColor.withValues(alpha: 0.15),
              child: Icon(stockIcon, color: stockColor, size: 20),
            ),
            title: product.name,
            subtitle: l10n.reportsProductSubtitle(product.code, categoryName),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      l10n.reportsUnitsShort(product.stockQuantity),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: stockColor,
                      ),
                    ),
                    Text(
                      context.formatCurrency(product.price),
                      style: TextStyle(fontSize: 12, color: palette.textMuted),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                Icon(Icons.chevron_right, color: palette.textMuted),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Product>('product', product));
    properties.add(StringProperty('categoryName', categoryName));
    properties.add(ObjectFlagProperty<VoidCallback>.has('onTap', onTap));
  }
}

/// Card de resumo para um tipo de nota fiscal.
class _ResumoCard extends StatelessWidget {
  const _ResumoCard({
    required this.titulo,
    required this.valor,
    required this.quantidade,
    required this.icon,
    required this.color,
  });
  final String titulo;
  final double valor;
  final int quantidade;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    excludeSemantics: true,
    label: context.l10n.reportsSummaryCardSemantic(
      titulo,
      context.formatCurrency(valor),
      quantidade,
    ),
    child: LumenCard(
      accent: color,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Text(
                titulo,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: color),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            context.formatCurrency(valor),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            context.l10n.reportsInvoiceCount(quantidade),
            style: TextStyle(fontSize: 12, color: LumenThemeExt.of(context).palette.textMuted),
          ),
        ],
      ),
    ),
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('titulo', titulo));
    properties.add(DoubleProperty('valor', valor));
    properties.add(IntProperty('quantidade', quantidade));
    properties.add(DiagnosticsProperty<IconData>('icon', icon));
    properties.add(ColorProperty('color', color));
  }
}

/// Card de resumo para estoque.
class _ResumoEstoqueCard extends StatelessWidget {
  const _ResumoEstoqueCard({
    required this.label,
    required this.valor,
    required this.icon,
    required this.color,
  });
  final String label;
  final int valor;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    excludeSemantics: true,
    label: context.l10n.labelWithValue(label, '$valor'),
    child: LumenCard(
      accent: color,
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            '$valor',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color),
          ),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: LumenThemeExt.of(context).palette.textMuted),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('label', label));
    properties.add(IntProperty('valor', valor));
    properties.add(DiagnosticsProperty<IconData>('icon', icon));
    properties.add(ColorProperty('color', color));
  }
}

/// Resumo de estoque com cards informativos.
class _ResumoEstoqueRow extends StatelessWidget {
  const _ResumoEstoqueRow({
    required this.total,
    required this.semEstoque,
    required this.estoqueBaixo,
  });
  final int total;
  final int semEstoque;
  final int estoqueBaixo;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: _ResumoEstoqueCard(
            label: l10n.fieldTotal,
            valor: total,
            icon: Icons.inventory_2,
            color: palette.primary,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _ResumoEstoqueCard(
            label: l10n.reportsLowStock,
            valor: estoqueBaixo,
            icon: Icons.warning_amber,
            color: palette.warning,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _ResumoEstoqueCard(
            label: l10n.reportsOutOfStock,
            valor: semEstoque,
            icon: Icons.remove_shopping_cart,
            color: palette.danger,
          ),
        ),
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IntProperty('total', total));
    properties.add(IntProperty('semEstoque', semEstoque));
    properties.add(IntProperty('estoqueBaixo', estoqueBaixo));
  }
}

/// Resumo com totais de entrada e saída.
class _ResumoNotasRow extends StatelessWidget {
  const _ResumoNotasRow({
    required this.totalEntrada,
    required this.countEntrada,
    required this.totalSaida,
    required this.countSaida,
  });
  final double totalEntrada;
  final int countEntrada;
  final double totalSaida;
  final int countSaida;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: _ResumoCard(
            titulo: l10n.reportsEntries,
            valor: totalEntrada,
            quantidade: countEntrada,
            icon: Icons.arrow_downward,
            color: palette.success,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ResumoCard(
            titulo: l10n.reportsExits,
            valor: totalSaida,
            quantidade: countSaida,
            icon: Icons.arrow_upward,
            color: palette.warning,
          ),
        ),
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DoubleProperty('totalEntrada', totalEntrada));
    properties.add(IntProperty('countEntrada', countEntrada));
    properties.add(DoubleProperty('totalSaida', totalSaida));
    properties.add(IntProperty('countSaida', countSaida));
  }
}

/// Cabeçalho de seção com ícone e cor.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.icon,
    required this.color,
    this.isSelected = false,
    this.onTap,
  });
  final String title;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    final textColor = isSelected ? color : palette.textMuted;

    final content = Row(
      children: [
        Icon(icon, color: textColor, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: textColor),
          ),
        ),
      ],
    );

    if (onTap == null) {
      return content;
    }

    return Semantics(
      button: true,
      label: context.l10n.reportsFilterSemantic(title),
      selected: isSelected,
      onTap: onTap,
      onTapHint: context.l10n.reportsApplyFilter,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Ink(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? color.withValues(alpha: 0.55) : palette.surfaceOutline,
            ),
            color: isSelected ? color.withValues(alpha: 0.1) : Colors.transparent,
          ),
          child: content,
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('title', title));
    properties.add(DiagnosticsProperty<IconData>('icon', icon));
    properties.add(ColorProperty('color', color));
    properties.add(DiagnosticsProperty<bool>('isSelected', isSelected));
    properties.add(ObjectFlagProperty<VoidCallback?>.has('onTap', onTap));
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.label,
    required this.quantityText,
    required this.valueText,
    required this.color,
    this.isBold = false,
  });
  final String label;
  final String quantityText;
  final String valueText;
  final Color color;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    final fontWeight = isBold ? FontWeight.w700 : FontWeight.w500;
    return Semantics(
      container: true,
      excludeSemantics: true,
      label: context.l10n.reportsSummaryLineSemantic(label, quantityText, valueText),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(color: color, fontWeight: fontWeight),
              ),
            ),
            Text(
              quantityText,
              style: TextStyle(color: color, fontWeight: fontWeight),
            ),
            const SizedBox(width: 12),
            Text(
              valueText,
              style: TextStyle(color: color, fontWeight: fontWeight),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('label', label));
    properties.add(StringProperty('quantityText', quantityText));
    properties.add(StringProperty('valueText', valueText));
    properties.add(ColorProperty('color', color));
    properties.add(DiagnosticsProperty<bool>('isBold', isBold));
  }
}
