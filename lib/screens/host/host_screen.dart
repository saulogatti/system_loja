import 'package:auto_route/auto_route.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/route/route_app.gr.dart';

/// Shell com abas de navegação principal do aplicativo.
///
/// {@category apresentacao}
/// {@subCategory Sistema}
@RoutePage()
class HostScreen extends StatelessWidget {
  const HostScreen({super.key});

  static const List<LumenNavItem> _navItems = [
    LumenNavItem(icon: Icons.home, label: 'Home'),
    LumenNavItem(icon: Icons.person_add, label: 'Cadastro'),
    LumenNavItem(icon: Icons.shopping_cart, label: 'Vendas'),
    LumenNavItem(icon: Icons.bar_chart, label: 'Relatórios'),
    LumenNavItem(icon: Icons.settings, label: 'Configurações'),
  ];

  @override
  Widget build(BuildContext context) => AutoTabsScaffold(
    appBarBuilder: (context, tabsRouter) =>
        LumenAppBar(title: tabsRouter.topRoute.title(context), leading: const AutoLeadingButton()),
    routes: [
      const SalesPurchaseAnalyticsRoute(),
      const CadastroGroupRoute(),
      const SalesRoute(),
      RelatoriosRoute(),
      const SettingsRoute(),
    ],
    transitionBuilder: (context, child, animation) =>
        FadeTransition(opacity: animation, child: child),

    bottomNavigationBuilder: (context, tabsRouter) => LumenBottomNavBar(
      items: _navItems,
      selectedIndex: tabsRouter.activeIndex,
      onChanged: tabsRouter.setActiveIndex,
    ),
  );
}
