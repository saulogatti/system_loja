import 'package:auto_route/auto_route.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/route/route_app.gr.dart';

/// Shell com abas de navegação principal do aplicativo.
///
/// {@category apresentacao}
/// {@subCategory Sistema}
@RoutePage()
class HostScreen extends StatelessWidget {
  const HostScreen({super.key});

  List<LumenNavItem> _navItems(BuildContext context) {
    final l10n = context.l10n;
    return [
      LumenNavItem(icon: Icons.home, label: l10n.navHome),
      LumenNavItem(icon: Icons.person_add, label: l10n.navRegister),
      LumenNavItem(icon: Icons.shopping_cart, label: l10n.navSales),
      LumenNavItem(icon: Icons.bar_chart, label: l10n.navReports),
      LumenNavItem(icon: Icons.settings, label: l10n.navSettings),
    ];
  }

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
      items: _navItems(context),
      selectedIndex: tabsRouter.activeIndex,
      onChanged: tabsRouter.setActiveIndex,
    ),
  );
}
