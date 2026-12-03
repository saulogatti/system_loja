import 'package:auto_route/auto_route.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/person_registration/person_list_screen.dart';
import 'package:system_loja/screens/products/product_list_screen.dart';
import 'package:system_loja/screens/route/route_app.gr.dart';

/// Tela do grupo Cadastro.
///
/// {@category apresentacao}
/// {@subCategory Cadastros}
///
/// Esta tela é um contêiner para as abas de listagem de pessoa e produto.
/// Ela utiliza AutoTabsRouter para gerenciar as abas e exibir o conteúdo correspondente a cada uma.
/// A navegação entre as abas é feita através de uma TabBar no topo da tela.
/// Os cadastros são abertos via FloatingActionButton em tela separada.
@RoutePage()
class CadastroGroupScreen extends StatefulWidget {
  const CadastroGroupScreen({super.key});

  @override
  State<CadastroGroupScreen> createState() => _CadastroGroupScreenState();
}

class _CadastroGroupScreenState extends State<CadastroGroupScreen> {
  @override
  Widget build(BuildContext context) => AutoTabsRouter(
    routes: const [PersonListRoute(), ProductListRoute()],
    builder: (context, child) {
      final tabsRouter = AutoTabsRouter.of(context);
      final isPersonTab = tabsRouter.activeIndex == 0;

      return Scaffold(
        body: Column(
          children: [
            LumenTabs(
              selectedIndex: tabsRouter.activeIndex,
              onChanged: tabsRouter.setActiveIndex,
              items: [
                LumenTabItem(label: context.l10n.hostTabPeople, icon: Icons.people),
                LumenTabItem(label: context.l10n.hostTabProducts, icon: Icons.inventory),
              ],
            ),
            Expanded(child: child),
          ],
        ),
        floatingActionButton: LumenFab.extended(
          onPressed: () => _handleFabAction(isPersonTab: isPersonTab),
          icon: isPersonTab ? Icons.person_add : Icons.add_box,
          label: isPersonTab ? context.l10n.hostRegisterPerson : context.l10n.hostRegisterProduct,
        ),
      );
    },
  );

  Future<void> _handleFabAction({required bool isPersonTab}) async {
    final rootRouter = context.router.root;
    final result = isPersonTab
        ? await rootRouter.push<bool>(const PersonRegistrationRoute())
        : await rootRouter.push<bool>(const ProductInfoRoute());

    if (result != true || !mounted) {
      return;
    }

    if (isPersonTab) {
      PersonListScreen.requestReload();
    } else {
      ProductListScreen.requestReload();
    }
  }
}
