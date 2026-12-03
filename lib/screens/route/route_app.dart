import 'package:auto_route/auto_route.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/route/route_app.gr.dart';

/// Roteador raiz do app (`auto_route`).
///
/// {@category apresentacao}
/// {@subCategory Sistema}
///
/// Gerado em `route_app.gr.dart`. `Navigator` só para dialogs e bottom sheets.
@AutoRouterConfig(replaceInRouteName: 'View|Screen,Route')
class RouteApp extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: HostRoute.page,
      initial: true,
      children: [
        AutoRoute(
          page: SalesPurchaseAnalyticsRoute.page,
          title: (context, data) => context.l10n.routeSalesPurchaseCharts,
        ),
        AutoRoute(
          page: CadastroGroupRoute.page,
          title: (context, data) => context.l10n.navRegister,
          maintainState: false,
          children: [
            AutoRoute(
              page: PersonListRoute.page,
              title: (context, data) => context.l10n.routePersonList,
              initial: true,
              maintainState: false,
            ),

            AutoRoute(
              page: ProductListRoute.page,
              title: (context, data) => context.l10n.routeProductList,
              maintainState: false,
            ),
          ],
        ),
        AutoRoute(
          page: SalesRoute.page,
          title: (context, data) => context.l10n.navSales,
          maintainState: false,
        ),
        AutoRoute(
          page: RelatoriosRoute.page,
          title: (context, data) => context.l10n.navReports,
          maintainState: false,
        ),
        AutoRoute(
          page: SettingsRoute.page,
          title: (context, data) => context.l10n.navSettings,
          maintainState: false,
        ),
      ],
    ),

    AutoRoute(
      page: SalesInvoiceRoute.page,
      title: (context, data) => context.l10n.routeSalesInvoice,
    ),
    AutoRoute(
      page: PersonRegistrationRoute.page,
      title: (context, data) => context.l10n.routePersonRegistration,
    ),
    AutoRoute(
      page: CustomerEditRoute.page,
      title: (context, data) => context.l10n.routeCustomerEdit,
    ),
    AutoRoute(page: CompanyEditRoute.page, title: (context, data) => context.l10n.routeCompanyEdit),
    AutoRoute(
      page: ProductInfoRoute.page,
      title: (context, data) => context.l10n.routeProductRegistration,
    ),
    AutoRoute(
      page: ProductDetailRoute.page,
      title: (context, data) => context.l10n.routeProductDetail,
    ),
    AutoRoute(
      page: CategoryManagementRoute.page,
      title: (context, data) => context.l10n.routeCategoryManagement,
    ),
    AutoRoute(page: LogSystemRoute.page, title: (context, data) => context.l10n.routeSystemLogs),
    AutoRoute(
      page: LogsAnalyticsRoute.page,
      title: (context, data) => context.l10n.routeLogsAnalytics,
    ),

    AutoRoute(
      page: SystemConfigRoute.page,
      title: (context, data) => context.l10n.routeSystemConfig,
    ),
    AutoRoute(
      page: UsuarioRoute.page,
      title: (context, data) => context.l10n.routeUsers,
      maintainState: false,
    ),
    AutoRoute(
      page: IssuerConfigRoute.page,
      title: (context, data) => context.l10n.routeIssuerConfig,
    ),
    AutoRoute(page: HomeRoute.page, title: (context, data) => context.l10n.navHome),
  ];
}
