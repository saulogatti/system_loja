import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/application/app_injection.dart';
import 'package:system_loja/core/interface/i_company_repository.dart';
import 'package:system_loja/core/interface/i_customer_repository.dart';
import 'package:system_loja/core/interface/i_log_repository.dart';
import 'package:system_loja/core/interface/i_product_repository.dart';
import 'package:system_loja/core/interface/i_sales_repository.dart';
import 'package:system_loja/core/interface/i_system_repository.dart';
import 'package:system_loja/core/interface/i_user_repository.dart';
import 'package:system_loja/screens/configuracoes/bloc/logs_cubit.dart';
import 'package:system_loja/screens/configuracoes/bloc/user_cubit.dart';
import 'package:system_loja/screens/home/bloc/home_bloc.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/person_registration/bloc/person_bloc.dart';
import 'package:system_loja/screens/route/route_app.dart';
import 'package:system_loja/screens/sales/cubit/sales_cubit.dart';
import 'package:system_loja/screens/settings/settings_service.dart';

/// Ponto de entrada: inicializa o binding, registra o DI e executa [SystemLojaApp].
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupAppInjection();
  runApp(const SystemLojaApp());
}

/// Widget raiz do aplicativo, com providers de BLoC, tema e roteador.
///
/// {@category apresentacao}
/// {@subCategory Sistema}
class SystemLojaApp extends StatelessWidget {
  const SystemLojaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = appInjection.get<SettingsService>();
    //sem add event aqui, apeans o bloc provider
    return MultiBlocProvider(
      providers: [
        BlocProvider<SalesCubit>(
          create: (context) => SalesCubit(
            appInjection.get<ISalesRepository>(),
            appInjection.get<ICustomerRepository>(),
            appInjection.get<IProductRepository>(),
            appInjection.get<ISystemRepository>(),
            appInjection.get<ICompanyRepository>(),
          ),
        ),
        BlocProvider<UserCubit>(
          create: (context) => UserCubit(appInjection.get<IUserRepository>()),
        ),
        BlocProvider<LogsCubit>(create: (context) => LogsCubit(appInjection.get<ILogRepository>())),
        BlocProvider<PersonBloc>(
          create: (context) => PersonBloc(
            appInjection.get<ICustomerRepository>(),
            appInjection.get<ICompanyRepository>(),
          ),
        ),
        BlocProvider<HomeBloc>(
          create: (context) => HomeBloc(appInjection.get<ISystemRepository>()),
        ),
      ],
      child: ListenableBuilder(
        listenable: Listenable.merge([
          settings.currentThemeNotifier,
          settings.currentLocaleNotifier,
        ]),
        builder: (context, child) => MaterialApp.router(
          onGenerateTitle: (context) => context.l10n.appTitle,
          localizationsDelegates: AppL10n.delegates,
          supportedLocales: AppL10n.supportedLocales,
          // `null` segue o idioma do sistema; fora da lista, vale o primeiro (pt).
          locale: settings.currentLocaleNotifier.value,
          theme: settings.currentTheme,
          themeMode: settings.temaEscuro ? ThemeMode.dark : ThemeMode.light,
          routerConfig: appInjection.get<RouteApp>().config(),
        ),
      ),
    );
  }
}
