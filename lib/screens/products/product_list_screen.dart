import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_product_repository.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/products/cubit/product_cubit.dart';
import 'package:system_loja/screens/products/cubit/product_state.dart';
import 'package:system_loja/screens/products/product_messages.dart';
import 'package:system_loja/screens/products/widgets/product_list.dart';
import 'package:system_loja/screens/route/route_app.gr.dart';

/// Exibe a listagem de produtos cadastrados.
///
/// {@category apresentacao}
/// {@subCategory Cadastros}
@RoutePage()
class ProductListScreen extends StatefulWidget implements AutoRouteWrapper {
  const ProductListScreen({super.key});
  static final ValueNotifier<int> _reloadSignal = ValueNotifier<int>(0);

  @override
  State<ProductListScreen> createState() => ProductListScreenState();

  @override
  Widget wrappedRoute(BuildContext context) => BlocProvider<ProductCubit>(
    create: (_) => ProductCubit(appInjection.get<IProductRepository>()),
    child: this,
  );

  static void requestReload() {
    _reloadSignal.value++;
  }
}

class ProductListScreenState extends State<ProductListScreen> {
  @override
  Widget build(BuildContext context) => BlocListener<ProductCubit, ProductState>(
    listener: (context, state) {
      if (state is ProductStateError) {
        showLumenSnackBar(
          context: context,
          message: state.kind.message(context.l10n, error: state.error, detail: state.detail),
          tone: LumenStatusTone.danger,
        );
      }
    },
    child: BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state is ProductStateLoading) {
          return const Center(child: LumenCircularProgress());
        }

        final produtos = _extractProducts(state);
        return Padding(
          padding: const EdgeInsets.all(16),
          child: ProductList(products: produtos, onProductTap: _abrirEdicaoProduto),
        );
      },
    ),
  );

  @override
  void dispose() {
    ProductListScreen._reloadSignal.removeListener(_reloadProducts);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    ProductListScreen._reloadSignal.addListener(_reloadProducts);
  }

  Future<void> _abrirEdicaoProduto(Product produto) async {
    final changed = await context.router.push<bool>(ProductDetailRoute(product: produto));

    if (changed == true && mounted) {
      _reloadProducts();
    }
  }

  List<Product> _extractProducts(ProductState state) => switch (state) {
    ProductStateInsertSuccess(:final produtos) => produtos,
    ProductStateUpdateSuccess(:final produtos) => produtos,
    ProductStateDeleteSuccess(:final produtos) => produtos,
    ProductStateLoaded(:final produtos) => produtos,
    _ => <Product>[],
  };

  void _reloadProducts() {
    if (!mounted) {
      return;
    }
    context.read<ProductCubit>().loadAllProducts();
  }
}
