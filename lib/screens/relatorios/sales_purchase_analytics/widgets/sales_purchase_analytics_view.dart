import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/relatorios/sales_purchase_analytics/bloc/sales_purchase_analytics_bloc.dart';
import 'package:system_loja/screens/relatorios/sales_purchase_analytics/bloc/sales_purchase_analytics_state.dart';
import 'package:system_loja/screens/relatorios/sales_purchase_analytics/widgets/loaded_body.dart';
import 'package:system_loja/screens/relatorios/sales_purchase_analytics/widgets/states.dart';
import 'package:system_loja/screens/utils/repository_error_text.dart';

class SalesPurchaseAnalyticsView extends StatelessWidget {
  const SalesPurchaseAnalyticsView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: BlocBuilder<SalesPurchaseAnalyticsBloc, SalesPurchaseAnalyticsState>(
      builder: (context, state) => switch (state) {
        SalesPurchaseAnalyticsInitial() ||
        SalesPurchaseAnalyticsLoading() => const Center(child: LumenCircularProgress()),
        SalesPurchaseAnalyticsError(:final error) => LumenBanner(message: error.text(context.l10n)),
        SalesPurchaseAnalyticsEmpty(:final grouping) => EmptyStateView(grouping: grouping),
        SalesPurchaseAnalyticsLoaded() => LoadedBody(state: state),
      },
    ),
  );
}
