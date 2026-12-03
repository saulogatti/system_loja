import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_product_repository.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/products/cubit/product_cubit.dart';
import 'package:system_loja/screens/products/cubit/product_state.dart';
import 'package:system_loja/screens/products/product_messages.dart';
import 'package:system_loja/screens/products/widgets/product_form.dart';

/// Tela de cadastro de produtos.
///
/// {@category apresentacao}
/// {@subCategory Cadastros}
///
/// Esta tela é aberta via navegação para cadastrar um novo produto.
@RoutePage()
class ProductInfoScreen extends StatefulWidget implements AutoRouteWrapper {
  const ProductInfoScreen({super.key});

  @override
  State<ProductInfoScreen> createState() => _ProductInfoScreenState();

  @override
  Widget wrappedRoute(BuildContext context) => BlocProvider<ProductCubit>(
    create: (_) => ProductCubit(appInjection.get<IProductRepository>()),
    child: this,
  );
}

class _ProductInfoScreenState extends State<ProductInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _codigoController = TextEditingController();
  final _precoController = TextEditingController();
  final _estoqueController = TextEditingController();
  final _descricaoController = TextEditingController();
  int? _selectedCategoryId;

  @override
  Widget build(BuildContext context) => BlocListener<ProductCubit, ProductState>(
    listener: (context, state) {
      if (state is ProductStateInsertSuccess) {
        _showSuccess(context.l10n.productsRegisteredSuccess);
        context.router.maybePop(true);
      }
      if (state is ProductStateError) {
        _showError(state.kind.message(context.l10n, error: state.error, detail: state.detail));
      }
    },
    child: Scaffold(
      appBar: LumenAppBar(
        title: context.l10n.productsRegisterTitle,
        leading: const AutoLeadingButton(),
      ),
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          final isLoading = state is ProductStateLoading;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ProductForm(
              isLoading: isLoading,
              formKey: _formKey,
              nomeController: _nomeController,
              codigoController: _codigoController,
              precoController: _precoController,
              estoqueController: _estoqueController,
              descricaoController: _descricaoController,
              selectedCategoryId: _selectedCategoryId,
              onCategoryChanged: (categoryId) {
                setState(() {
                  _selectedCategoryId = categoryId;
                });
              },
              onSubmit: _adicionarProduto,
            ),
          );
        },
      ),
    ),
  );

  @override
  void dispose() {
    // _produtoCubit.close();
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
  }

  /// Adiciona um novo produto após validação.
  void _adicionarProduto(bool generatedCode) {
    // Valida o formulário usando os validadores
    // Os validadores já exibem mensagens específicas para cada campo
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Converte valores já validados pelos validators
    // Os validators garantem que esses valores são parseáveis
    final preco = double.parse(_precoController.text.trim());
    final codigo = _codigoController.text.trim();
    final estoque = int.parse(_estoqueController.text.trim());
    final nome = _nomeController.text.trim();

    context.read<ProductCubit>().adicionarProduto(
      nome: nome,
      codigo: codigo,
      preco: preco,
      estoque: estoque,
      descricao: _descricaoController.text.trim(),
      categoryId: _selectedCategoryId,
      codeGenerate: generatedCode,
    );
  }

  /// Exibe mensagem de erro em SnackBar.
  void _showError(String mensagem) {
    showLumenSnackBar(context: context, message: mensagem, tone: LumenStatusTone.danger);
  }

  /// Exibe mensagem de sucesso em SnackBar.
  void _showSuccess(String mensagem) {
    showLumenSnackBar(context: context, message: mensagem, tone: LumenStatusTone.success);
  }
}
