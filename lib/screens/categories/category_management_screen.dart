import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_category_repository.dart';
import 'package:system_loja/core/models/product_category.dart';
import 'package:system_loja/screens/categories/cubit/category_cubit.dart';
import 'package:system_loja/screens/categories/cubit/category_state.dart';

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
    appBar: const LumenAppBar(title: 'Gerenciar Categorias', leading: AutoLeadingButton()),
    body: BlocConsumer<CategoryCubit, CategoryState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          loaded: (_) {},
          created: (_) {
            showLumenSnackBar(
              context: context,
              message: 'Categoria criada com sucesso',
              tone: LumenStatusTone.success,
            );
          },
          updated: (_) {
            showLumenSnackBar(
              context: context,
              message: 'Categoria atualizada com sucesso',
              tone: LumenStatusTone.success,
            );
          },
          deleted: (_) {
            showLumenSnackBar(
              context: context,
              message: 'Categoria removida com sucesso',
              tone: LumenStatusTone.success,
            );
          },
          error: (message) {
            showLumenSnackBar(context: context, message: message, tone: LumenStatusTone.danger);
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
      label: 'Nova Categoria',
    ),
  );

  Widget _buildCategoryList(List<ProductCategory> categories) {
    if (categories.isEmpty) {
      return const LumenEmptyState(
        title: 'Nenhuma categoria cadastrada',
        icon: Icons.category_outlined,
        message: 'Lista de categorias vazia. Nenhuma categoria cadastrada. Toque no botão + para adicionar.',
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
                  tooltip: 'Excluir ${category.name}',
                ),
                Icon(Icons.chevron_right, color: palette.textMuted),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorWidget(String message) => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.error_outline, size: 64, color: LumenThemeExt.of(context).palette.danger),
        const SizedBox(height: 16),
        Text('Erro ao carregar categorias', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(message),
        const SizedBox(height: 16),
        LumenButton(
          onPressed: () => context.read<CategoryCubit>().loadCategories(),
          icon: Icons.refresh,
          label: 'Tentar novamente',
        ),
      ],
    ),
  );

  Future<void> _confirmDeleteCategory(ProductCategory category) async {
    final confirmed = await showLumenDialog<bool>(
      context: context,
      title: 'Confirmar Exclusão',
      content: Text(
        'Tem certeza que deseja excluir a categoria "${category.name}"?\n\n'
        'Esta ação não poderá ser desfeita e falhará se houver produtos associados.',
      ),
      actions: [
        LumenButton.outline(
          label: 'Cancelar',
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(false),
        ),
        LumenButton.danger(
          label: 'Excluir',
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
      title: isEdit ? 'Editar Categoria' : 'Nova Categoria',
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
              label: 'Nome *',
              hint: 'Ex: Eletrônicos',
              icon: Icons.category,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nome é obrigatório';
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
              label: 'Descrição',
              hint: 'Ex: Produtos eletrônicos em geral',
              icon: Icons.description,
              minLines: 3,
              maxLines: null,
            ),
          ],
        ),
      ),
      actions: [
        LumenButton(
          label: 'Salvar',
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
