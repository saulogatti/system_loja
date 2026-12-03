import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:system_loja/core/models/invoice.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/core/models/report/product_details_report_data.dart';
import 'package:system_loja/core/models/report/relatorio_overview_data.dart';

part 'relatorio_state.freezed.dart';

/// Qual carga dos relatórios falhou. A tela traduz em `relatorio_messages.dart`.
enum RelatorioErrorKind { categories, entryInvoices, exitInvoices, products }

/// Estados para a tela de relatórios.
@freezed
@immutable
sealed class RelatorioState with _$RelatorioState {
  /// Estado de erro ao carregar dados.
  factory RelatorioState.error({required RelatorioErrorKind kind, required String detail}) =
      RelatorioError;

  /// Estado inicial antes de qualquer carregamento.
  factory RelatorioState.initial() = RelatorioInitial;

  /// Estado com dados carregados com sucesso.
  factory RelatorioState.loaded({
    required Map<int, String> categoryNamesById,
    required Map<int, Invoice> entryInvoices,
    required Map<int, Invoice> exitInvoices,
    required List<Product> products,
    required RelatorioEstoqueOverviewData estoqueOverview,
    required RelatorioNotasOverviewData notasOverview,
    ProductDetailsReportData? selectedProductDetails,
  }) = RelatorioLoaded;

  /// Estado de carregamento dos dados.
  factory RelatorioState.loading() = RelatorioLoading;
}
