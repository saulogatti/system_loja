import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_category_repository.dart';
import 'package:system_loja/core/models/product_category.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/screens/categories/cubit/category_cubit.dart';
import 'package:system_loja/screens/categories/cubit/category_state.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/repository_error_text.dart';

/// Widget de seleção e criação de categorias de produto.
///
/// Permite selecionar uma categoria existente de um dropdown ou criar uma nova
/// através de um diálogo. As categorias são carregadas do banco de dados
/// através do CategoryCubit.
class ProductCategoryWidget extends StatefulWidget {
  const ProductCategoryWidget({
    super.key,
    this.selectedCategoryId,
    this.onChanged,
    this.required = false,
    this.enabled = true,
  });

  /// ID da categoria selecionada
  final int? selectedCategoryId;

  /// Callback chamado quando a categoria é alterada
  final ValueChanged<int?>? onChanged;

  /// Indica se o campo é obrigatório
  final bool required;

  /// Indica se o campo está habilitado
  final bool enabled;

  @override
  State<ProductCategoryWidget> createState() => _ProductCategoryWidgetState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IntProperty('selectedCategoryId', selectedCategoryId));
    properties.add(ObjectFlagProperty<ValueChanged<int?>?>.has('onChanged', onChanged));
    properties.add(DiagnosticsProperty<bool>('required', required));
    properties.add(DiagnosticsProperty<bool>('enabled', enabled));
  }
}

class _ProductCategoryWidgetState extends State<ProductCategoryWidget> {
  int? _selectedCategoryId;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => CategoryCubit(repository: appInjection.get<ICategoryRepository>()),
    child: BlocConsumer<CategoryCubit, CategoryState>(
      listener: (context, state) {
        state.mapOrNull(
          created: (createdState) {
            showLumenSnackBar(
              context: context,
              message: context.l10n.categoriesCreatedSuccess,
              tone: LumenStatusTone.success,
            );
          },
        );
      },
      builder: (context, state) => state.when(
        initial: () => const LumenCircularProgress(),
        loading: () => const LumenCircularProgress(),
        loaded: (categories) => _buildDropdown(context, categories),
        created: (categories) => _buildDropdown(context, categories),
        updated: (categories) => _buildDropdown(context, categories),
        deleted: (categories) => _buildDropdown(context, categories),
        error: (error) => _buildErrorWidget(context, error),
      ),
    ),
  );

  @override
  void initState() {
    super.initState();
    _selectedCategoryId = widget.selectedCategoryId;
  }

  Widget _buildDropdown(BuildContext context, List<ProductCategory> categories) => Row(
    children: [
      Expanded(
        child: LumenDropdown<int>(
          value: _selectedCategoryId,
          hint: context.l10n.productsSelectCategory,
          label: widget.required
              ? context.l10n.fieldRequiredMarker(context.l10n.fieldCategory)
              : context.l10n.fieldCategory,
          icon: Icons.category,
          items: categories
              .map((category) => LumenDropdownItem<int>(value: category.id, label: category.name))
              .toList(),
          onChanged: widget.enabled
              ? (value) {
                  setState(() => _selectedCategoryId = value);

                  widget.onChanged?.call(value);
                }
              : null,
          validator: widget.required
              ? (value) {
                  if (value == null) {
                    return context.l10n.productsSelectCategory;
                  }
                  return null;
                }
              : null,
        ),
      ),
      const SizedBox(width: 8),
      LumenIconButton.ghost(
        onPressed: widget.enabled ? () => _showCreateCategoryDialog(context) : null,
        icon: Icons.add,
        tooltip: context.l10n.productsAddCategoryTooltip,
      ),
    ],
  );

  Widget _buildErrorWidget(BuildContext context, RepositoryError error) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        error.text(context.l10n),
        style: TextStyle(color: LumenThemeExt.of(context).palette.danger),
      ),
      const SizedBox(height: 8),
      LumenButton(
        onPressed: () => context.read<CategoryCubit>().loadCategories(),
        icon: Icons.refresh,
        label: context.l10n.actionRetry,
      ),
    ],
  );

  Future<void> _showCreateCategoryDialog(BuildContext parentContext) async {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final isSubmitting = ValueNotifier<bool>(false);

    await showLumenDialog<void>(
      context: context,
      title: context.l10n.categoriesNew,
      content: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LumenTextField(
              controller: nameController,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              label: context.l10n.fieldRequiredMarker(context.l10n.fieldName),
              hint: context.l10n.categoriesHintName,
              icon: Icons.category,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return context.l10n.validationRequired(context.l10n.fieldName);
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            LumenTextField(
              controller: descriptionController,
              keyboardType: TextInputType.multiline,
              textCapitalization: TextCapitalization.sentences,
              maxLength: 500,
              label: context.l10n.fieldDescription,
              hint: context.l10n.categoriesHintDescription,
              icon: Icons.description,
              minLines: 3,
              maxLines: null,
            ),
          ],
        ),
      ),
      actions: [
        ValueListenableBuilder<bool>(
          valueListenable: isSubmitting,
          builder: (context, loading, _) => LumenButton.outline(
            onPressed: loading ? null : () => context.router.pop(),
            label: context.l10n.actionCancel,
          ),
        ),
        ValueListenableBuilder<bool>(
          valueListenable: isSubmitting,
          builder: (context, loading, _) => LumenButton(
            busy: loading,
            label: context.l10n.actionCreate,
            onPressed: loading
                ? null
                : () async {
                    if (formKey.currentState!.validate()) {
                      isSubmitting.value = true;
                      try {
                        // Use parent context to access the cubit
                        final cubit = parentContext.read<CategoryCubit>();
                        await cubit.createCategory(
                          name: nameController.text.trim(),
                          description: descriptionController.text.trim().isEmpty
                              ? null
                              : descriptionController.text.trim(),
                        );

                        if (context.mounted) {
                          context.router.pop();
                        }
                      } finally {
                        if (context.mounted) {
                          isSubmitting.value = false;
                        }
                      }
                    }
                  },
          ),
        ),
      ],
    );

    isSubmitting.dispose();
  }
}
