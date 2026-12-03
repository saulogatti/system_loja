import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_product_repository.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/products/cubit/product_cubit.dart';
import 'package:system_loja/screens/products/cubit/product_state.dart';
import 'package:system_loja/screens/products/product_list_screen.dart';
import 'package:system_loja/screens/products/product_messages.dart';
import 'package:system_loja/screens/products/widgets/product_category_widget.dart';
import 'package:system_loja/screens/utils/locale_format.dart';

/// Tela de detalhes do produto com opções de edição e exclusão.
///
/// {@category apresentacao}
/// {@subCategory Cadastros}
///
/// Permite visualizar informações completas do produto e realizar operações como:
/// - Editar dados do produto
/// - Deletar produto
@RoutePage()
class ProductDetailScreen extends StatefulWidget implements AutoRouteWrapper {
  const ProductDetailScreen({required this.product, super.key, this.productList = const []});
  final Product product;
  final List<Product> productList;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Product>('product', product));
    properties.add(IterableProperty<Product>('productList', productList));
  }

  @override
  Widget wrappedRoute(BuildContext context) => BlocProvider<ProductCubit>(
    create: (_) => ProductCubit(appInjection.get<IProductRepository>()),
    child: this,
  );
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late final TextEditingController _nomeController;
  late final TextEditingController _codigoController;
  late final TextEditingController _precoController;
  late final TextEditingController _estoqueController;
  late final TextEditingController _descricaoController;
  int? _selectedCategoryId;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) => BlocConsumer<ProductCubit, ProductState>(
    listener: (context, state) {
      switch (state) {
        case ProductStateUpdateSuccess():
          showLumenSnackBar(
            context: context,
            message: context.l10n.productsUpdatedSuccess,
            tone: LumenStatusTone.success,
          );
          ProductListScreen.requestReload();
          context.router.maybePop(true);
        case ProductStateDeleteSuccess():
          showLumenSnackBar(
            context: context,
            message: context.l10n.productsDeletedSuccess,
            tone: LumenStatusTone.success,
          );
          ProductListScreen.requestReload();
          context.router.maybePop(true);
        case ProductStateError(:final kind, :final error, :final detail):
          showLumenSnackBar(
            context: context,
            message: kind.message(context.l10n, error: error, detail: detail),
            tone: LumenStatusTone.danger,
          );
        default:
          break;
      }
    },
    builder: (context, state) {
      final isLoading = state is ProductStateLoading;
      final l10n = context.l10n;
      return Scaffold(
        appBar: LumenAppBar(
          title: l10n.productsDetailsTitle,
          leading: const AutoLeadingButton(),
          actions: [
            LumenIconButton.ghost(
              icon: Icons.delete,
              accentColor: LumenThemeExt.of(context).palette.danger,
              busy: isLoading,
              onPressed: isLoading ? null : _confirmarExclusao,
              tooltip: l10n.actionDeleteItem(widget.product.name),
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
                // Ícone e nome do produto
                Center(
                  child: LumenAvatar(
                    radius: 50,
                    initials: widget.product.name.trim().isEmpty
                        ? '?'
                        : widget.product.name.trim().substring(0, 1).toUpperCase(),
                  ),
                ),
                const SizedBox(height: 24),

                // Informações principais do produto
                LumenCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.productsInfoTitle,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      LumenTextField(
                        controller: _nomeController,
                        textInputAction: TextInputAction.next,
                        textCapitalization: TextCapitalization.words,
                        label: l10n.fieldRequiredMarker(l10n.fieldName),
                        hint: l10n.productsHintName,
                        icon: Icons.inventory_2,
                        enabled: !isLoading,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return l10n.validationRequired(l10n.fieldName);
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      LumenTextField(
                        controller: _codigoController,
                        label: l10n.fieldRequiredMarker(l10n.fieldCode),
                        hint: l10n.hintProductCode,
                        icon: Icons.qr_code,
                        enabled: false,
                        readOnly: true,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: LumenTextField(
                              controller: _precoController,
                              textInputAction: TextInputAction.next,
                              label: l10n.fieldRequiredMarker(l10n.productsFieldPriceBrl),
                              hint: l10n.hintPrice,
                              icon: Icons.attach_money,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              enabled: !isLoading,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return l10n.validationRequired(l10n.fieldPrice);
                                }
                                final preco = double.tryParse(value.trim().replaceAll(',', '.'));
                                if (preco == null || preco < 0) {
                                  return l10n.productsPriceInvalid;
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: LumenTextField(
                              controller: _estoqueController,
                              textInputAction: TextInputAction.next,
                              label: l10n.fieldRequiredMarker(l10n.fieldStock),
                              hint: l10n.hintStock,
                              icon: Icons.inventory,
                              keyboardType: TextInputType.number,
                              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              enabled: !isLoading,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return l10n.validationRequired(l10n.fieldStock);
                                }
                                final estoque = int.tryParse(value.trim());
                                if (estoque == null || estoque < 0) {
                                  return l10n.productsStockInvalid;
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ProductCategoryWidget(
                        selectedCategoryId: _selectedCategoryId,
                        enabled: !isLoading,
                        onChanged: (categoryId) {
                          setState(() {
                            _selectedCategoryId = categoryId;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      LumenTextField(
                        controller: _descricaoController,
                        keyboardType: TextInputType.multiline,
                        textCapitalization: TextCapitalization.sentences,
                        maxLength: Product.descriptionMaxLength,
                        label: l10n.fieldDescription,
                        hint: l10n.productsHintDescription,
                        icon: Icons.description,
                        enabled: !isLoading,
                        minLines: 3,
                        maxLines: null,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Card com informações do sistema
                LumenCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.productsSystemInfoTitle,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      _buildInfoRow(
                        context,
                        l10n.productsFieldId,
                        widget.product.code,
                        Icons.numbers,
                      ),
                      const LumenDivider(),
                      _buildInfoRow(
                        context,
                        l10n.productsFieldRegistrationDate,
                        context.formatDateTime(widget.product.registrationDate),
                        Icons.calendar_today,
                      ),
                      const LumenDivider(),
                      _buildInfoRow(
                        context,
                        l10n.productsFieldUpdateDate,
                        context.formatDateTime(widget.product.lastUpdatedDate),
                        Icons.calendar_today,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: LumenButton.outline(
                        onPressed: isLoading ? null : () => context.router.maybePop(false),
                        label: l10n.actionBack,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: LumenButton(
                        onPressed: isLoading ? null : _salvarAlteracoes,
                        busy: isLoading,
                        label: l10n.productsSaveChanges,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );

  @override
  void dispose() {
    _nomeController.dispose();
    _codigoController.dispose();
    _precoController.dispose();
    _estoqueController.dispose();
    _descricaoController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _nomeController = TextEditingController(text: widget.product.name);
    _codigoController = TextEditingController(text: widget.product.code);
    _precoController = TextEditingController(text: widget.product.price.toStringAsFixed(2));
    _estoqueController = TextEditingController(text: widget.product.stockQuantity.toString());
    _descricaoController = TextEditingController(text: widget.product.description);
    _selectedCategoryId = widget.product.categoryId;
  }

  Widget _buildInfoRow(BuildContext context, String label, String value, IconData icon) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Semantics(
      label: context.l10n.semanticsLabelValue(label, value),
      excludeSemantics: true,
      child: Row(
        children: [
          Icon(icon, size: 20, color: LumenThemeExt.of(context).palette.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: LumenThemeExt.of(context).palette.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  void _confirmarExclusao() {
    final l10n = context.l10n;
    showLumenDialog<void>(
      context: context,
      title: l10n.confirmDeleteTitle,
      content: Text(l10n.productsDeleteConfirm),
      actions: [
        LumenButton.outline(label: l10n.actionCancel, onPressed: () => context.router.maybePop()),
        LumenButton.danger(
          label: l10n.actionDelete,
          onPressed: () {
            context.router.maybePop(); // Fecha o diálogo
            context.read<ProductCubit>().deleteProduct(widget.product.id);
          },
        ),
      ],
    );
  }

  void _salvarAlteracoes() {
    if (_formKey.currentState!.validate()) {
      final preco = double.parse(_precoController.text.trim().replaceAll(',', '.'));
      final estoque = int.parse(_estoqueController.text.trim());

      final updatedProduct = widget.product.copyWith(
        name: _nomeController.text.trim(),

        price: preco,
        stockQuantity: estoque,
        description: _descricaoController.text.trim(),
        categoryId: _selectedCategoryId,

        lastUpdatedDate: DateTime.now(),
      );

      context.read<ProductCubit>().updateProduct(updatedProduct);
    }
  }
}
