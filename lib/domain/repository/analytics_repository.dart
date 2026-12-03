import 'package:system_loja/application/system_error_manager.dart';
import 'package:system_loja/core/interface/i_analytics_repository.dart';
import 'package:system_loja/core/models/analytics_point.dart';
import 'package:system_loja/core/models/invoice.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/data/database/dao/invoice_dao.dart';

/// Repositório de analytics de vendas e compras usando Drift.
///
/// {@category repositorios}
/// {@subCategory Relatórios}
///
/// Agrega dados de [InvoiceDao] para produzir listas de [AnalyticsPoint]
/// agrupadas por data ou por produto. Todos os erros são capturados
/// internamente e devolvidos como [ResultStatus.error] com [RepositoryError].
///
/// Resolver com `appInjection.get<IAnalyticsRepository>()`.
///
/// ```dart
/// final repository = appInjection.get<IAnalyticsRepository>();
/// final resultado = await repository.getAnalyticsByDate();
/// resultado.when(
///   onSuccess: (points) => print(points.length),
///   onError: (mensagem) => print(mensagem),
/// );
/// ```
///
/// Veja também:
/// - [IAnalyticsRepository] - contrato da interface
/// - [InvoiceDao] - DAO do Drift
class AnalyticsRepository implements IAnalyticsRepository {
  AnalyticsRepository({required this._invoiceDao});
  final InvoiceDao _invoiceDao;

  /// Agrupamento por data de emissão (DD/MM).
  ///
  /// Carrega notas de saída (vendas) e entrada (compras) separadamente
  /// e as combina num mapa por data para compor os pontos do gráfico.
  @override
  Future<ResultStatus<List<AnalyticsPoint>, RepositoryError>> getAnalyticsByDate() async {
    try {
      final exits = await _invoiceDao.getExitInvoices();
      final entries = await _invoiceDao.getEntryInvoices();

      final salesByDate = <String, _Accumulator>{};
      final purchasesByDate = <String, _Accumulator>{};

      for (final invoice in exits) {
        final label = _dateLabel(invoice.data.issueDate);
        final acc = salesByDate.putIfAbsent(label, _Accumulator.new);
        acc.add(invoice.data.totalValue, _itemCount(invoice));
      }

      for (final invoice in entries) {
        final label = _dateLabel(invoice.data.issueDate);
        final acc = purchasesByDate.putIfAbsent(label, _Accumulator.new);
        acc.add(invoice.data.totalValue, _itemCount(invoice));
      }

      final allDates = {...salesByDate.keys, ...purchasesByDate.keys}.toList()..sort();

      final points = [
        for (final date in allDates)
          AnalyticsPoint(
            label: date,
            salesValue: salesByDate[date]?.value ?? 0.0,
            purchaseValue: purchasesByDate[date]?.value ?? 0.0,
            productsCount: (salesByDate[date]?.count ?? 0) + (purchasesByDate[date]?.count ?? 0),
          ),
      ];

      return ResultStatus.success(points);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.analytics),
      );
    }
  }

  /// Agrupamento por nome do produto.
  ///
  /// Itera sobre os itens de todas as notas de saída (vendas) e entrada
  /// (compras) e agrupa os totais por nome de produto.
  @override
  Future<ResultStatus<List<AnalyticsPoint>, RepositoryError>> getAnalyticsByProduct() async {
    try {
      final exits = await _invoiceDao.getExitInvoices();
      final entries = await _invoiceDao.getEntryInvoices();

      final salesByProduct = <String, _Accumulator>{};
      final purchasesByProduct = <String, _Accumulator>{};

      for (final invoice in exits) {
        for (final item in invoice.data.items) {
          final acc = salesByProduct.putIfAbsent(item.productName, _Accumulator.new);
          acc.add(item.totalValue, item.quantity);
        }
      }

      for (final invoice in entries) {
        for (final item in invoice.data.items) {
          final acc = purchasesByProduct.putIfAbsent(item.productName, _Accumulator.new);
          acc.add(item.totalValue, item.quantity);
        }
      }

      final allProducts = {...salesByProduct.keys, ...purchasesByProduct.keys}.toList()..sort();

      final points = [
        for (final product in allProducts)
          AnalyticsPoint(
            label: product,
            salesValue: salesByProduct[product]?.value ?? 0.0,
            purchaseValue: purchasesByProduct[product]?.value ?? 0.0,
            productsCount:
                (salesByProduct[product]?.count ?? 0) + (purchasesByProduct[product]?.count ?? 0),
          ),
      ];

      return ResultStatus.success(points);
    } catch (e, stackTrace) {
      await reportError(e, stackTrace);
      return ResultStatus.error(
        const OperationFailed(RepositoryOperation.load, entity: RepositoryEntity.analytics),
      );
    }
  }

  /// Formata a data de emissão como DD/MM para uso como rótulo.
  String _dateLabel(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month';
  }

  /// Soma as quantidades de todos os itens de uma nota.
  int _itemCount(Invoice invoice) => invoice.data.items.fold(0, (sum, item) => sum + item.quantity);
}

/// Acumulador interno para valor monetário e contagem de itens.
class _Accumulator {
  double value = 0;
  int count = 0;

  void add(double v, int c) {
    value += v;
    count += c;
  }
}
