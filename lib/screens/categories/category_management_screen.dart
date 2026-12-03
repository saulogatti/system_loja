import 'package:auto_route/auto_route.dart';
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

/// Tela de gerenciamento de categorias de produtos.
///
/// {@category apresentacao}
/// {@subCategory Cadastros}
///
/// Permite visualizar, criar, editar e excluir categorias.
/// Acessível através das configurações da aplicação.
@RoutePage()
class CategoryManagementScreen extends StatefulWidget implements AutoRouteWrapper {
  const CategoryManagementScreen({super.key});

  @override
  State<CategoryManagementScreen> createState() => _CategoryManagementScreenState();

  @override
  Widget wrappedRoute(BuildContext context) => BlocProvider<CategoryCubit>(
    create: (_) => CategoryCubit(repository: appInjection.get<ICategoryRepository>()),
    child: this,
  );
}

class _CategoryManagementScreenState extends State<CategoryManagementScreen> {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: LumenAppBar(
      title: context.l10n.categoriesManageTitle,
      leading: const AutoLeadingButton(),
    ),
    body: BlocConsumer<CategoryCubit, CategoryState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          loaded: (_) {},
          created: (_) {
            showLumenSnackBar(
              context: context,
              message: context.l10n.categoriesCreatedSuccess,
              tone: LumenStatusTone.success,
            );
          },
          updated: (_) {
            showLumenSnackBar(
              context: context,
              message: context.l10n.categoriesUpdatedSuccess,
              tone: LumenStatusTone.success,
            );
          },
          deleted: (_) {
            showLumenSnackBar(
              context: context,
              message: context.l10n.categoriesDeletedSuccess,
              tone: LumenStatusTone.success,
            );
          },
          error: (error) {
            showLumenSnackBar(
              context: context,
              message: error.text(context.l10n),
              tone: LumenStatusTone.danger,
            );
          },
        );
      },
      builder: (context, state) => state.when(
        initial: () => const Center(child: LumenCircularProgress()),
        loading: () => const Center(child: LumenCircularProgress()),
        loaded: _buildCategoryList,
        created: _buildCategoryList,
        updated: _buildCategoryList,
        deleted: _buildCategoryList,
        error: _buildErrorWidget,
      ),
    ),
    floatingActionButton: LumenFab.extended(
      onPressed: _showCategoryDialog,
      icon: Icons.add,
      label: context.l10n.categoriesNew,
    ),
  );

  Widget _buildCategoryList(List<ProductCategory> categories) {
    if (categories.isEmpty) {
      return LumenEmptyState(
        title: context.l10n.categoriesEmptyTitle,
        icon: Icons.category_outlined,
        message: context.l10n.categoriesEmptyMessage,
      );
    }

    return ListView.builder(
      itemCount: categories.length,
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        final category = categories[index];
        final palette = LumenThemeExt.of(context).palette;
        return LumenCard(
          padding: EdgeInsets.zero,
          child: LumenListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: ExcludeSemantics(
              child: LumenAvatar(
                initials: category.name.trim().isEmpty
                    ? '?'
                    : category.name.trim().substring(0, 1).toUpperCase(),
              ),
            ),
            title: category.name,
            subtitle: category.description,
            onTap: () => _showCategoryDialog(category: category),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                LumenIconButton.ghost(
                  icon: Icons.delete,
                  accentColor: palette.danger,
                  onPressed: () => _confirmDeleteCategory(category),
                  tooltip: context.l10n.actionDeleteItem(category.name),
                ),
                Icon(Icons.chevron_right, color: palette.textMuted),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorWidget(RepositoryError error) => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.error_outline, size: 64, color: LumenThemeExt.of(context).palette.danger),
        const SizedBox(height: 16),
        Text(context.l10n.categoriesLoadError, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(error.text(context.l10n)),
        const SizedBox(height: 16),
        LumenButton(
          onPressed: () => context.read<CategoryCubit>().loadCategories(),
          icon: Icons.refresh,
          label: context.l10n.actionRetry,
        ),
      ],
    ),
  );

  Future<void> _confirmDeleteCategory(ProductCategory category) async {
    final confirmed = await showLumenDialog<bool>(
      context: context,
      title: context.l10n.confirmDeleteTitle,
      content: Text(context.l10n.categoriesDeleteConfirm(category.name)),
      actions: [
        LumenButton.outline(
          label: context.l10n.actionCancel,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(false),
        ),
        LumenButton.danger(
          label: context.l10n.actionDelete,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(true),
        ),
      ],
    );

    if (confirmed == true && mounted) {
      await context.read<CategoryCubit>().deleteCategory(category.id);
    }
  }

  Future<void> _showCategoryDialog({ProductCategory? category}) async {
    final nameController = TextEditingController(text: category?.name ?? '');
    final descriptionController = TextEditingController(text: category?.description ?? '');
    final formKey = GlobalKey<FormState>();
    final isEdit = category != null;

    await showLumenDialog<void>(
      context: context,
      title: isEdit ? context.l10n.categoriesEdit : context.l10n.categoriesNew,
      content: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LumenTextField(
              controller: nameController,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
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
        LumenButton(
          label: context.l10n.actionSave,
          onPressed: () {
            if (formKey.currentState!.validate()) {
              if (isEdit) {
                context.read<CategoryCubit>().updateCategory(
                  id: category.id,
                  name: nameController.text.trim(),
                  description: descriptionController.text.trim().isEmpty
                      ? null
                      : descriptionController.text.trim(),
                );
              } else {
                context.read<CategoryCubit>().createCategory(
                  name: nameController.text.trim(),
                  description: descriptionController.text.trim().isEmpty
                      ? null
                      : descriptionController.text.trim(),
                );
              }
              if (mounted) {
                Navigator.of(context, rootNavigator: true).pop();
              }
            }
          },
        ),
      ],
    );
  }
}
