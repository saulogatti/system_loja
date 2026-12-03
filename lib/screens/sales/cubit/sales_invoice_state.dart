import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:system_loja/core/models/invoice_type.dart';
import 'package:system_loja/core/models/system_config/price_configuration.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/screens/sales/models/invoice_line_entry.dart';
import 'package:system_loja/screens/sales/models/person_selection.dart';

part 'sales_invoice_state.freezed.dart';

/// O que aconteceu na validação ou no envio da nota; a tela escolhe a frase traduzida.
@freezed
sealed class SalesInvoiceMessage with _$SalesInvoiceMessage {
  /// Saída acima do estoque; [available] é o saldo do produto.
  const factory SalesInvoiceMessage.insufficientStock({required int available}) =
      SalesInvoiceInsufficientStock;
  const factory SalesInvoiceMessage.noItems() = SalesInvoiceNoItems;
  const factory SalesInvoiceMessage.personRequired() = SalesInvoicePersonRequired;
  const factory SalesInvoiceMessage.paymentMethodRequired() = SalesInvoicePaymentMethodRequired;

  /// Falha ao registrar a nota; a tela traduz [error] com `error.text(l10n)`.
  const factory SalesInvoiceMessage.saveError({required RepositoryError error}) =
      SalesInvoiceSaveError;
}

/// Dados editáveis do formulário de nota fiscal.
@freezed
abstract class SalesInvoiceFormData with _$SalesInvoiceFormData {
  const factory SalesInvoiceFormData({
    @Default(InvoiceType.exit) InvoiceType invoiceType,
    PaymentMethodType? paymentMethod,
    PersonSelection? person,
    @Default({}) Map<int, InvoiceLineEntry> linesByProductId,
    @Default([]) List<int> orderedProductIds,
    @Default(false) bool enableCodeGeneration,
    @Default('') String invoiceNumber,
    @Default(false) bool isSubmitting,
  }) = _SalesInvoiceFormData;
}

/// Estado da tela: edição normal ou feedback transitório (SnackBar) sem campo opcional solto.
@freezed
sealed class SalesInvoiceState with _$SalesInvoiceState {
  const factory SalesInvoiceState.editing({required SalesInvoiceFormData form}) =
      SalesInvoiceEditing;

  /// O que exibir na UI; após o SnackBar, volta para [SalesInvoiceState.editing] com o mesmo [form].
  const factory SalesInvoiceState.feedback({
    required SalesInvoiceFormData form,
    required SalesInvoiceMessage message,
  }) = SalesInvoiceFeedback;
}

/// Acesso unificado aos campos do formulário em qualquer variante de [SalesInvoiceState].
extension SalesInvoiceStateFormX on SalesInvoiceState {
  SalesInvoiceFormData get form => switch (this) {
    SalesInvoiceEditing(:final form) => form,
    SalesInvoiceFeedback(:final form) => form,
  };
}

/// Totais e lista ordenada derivados do formulário (fora do Cubit, para respeitar o bloc_lint).
extension SalesInvoiceFormDataTotals on SalesInvoiceFormData {
  double computeTotal() => linesByProductId.values.fold<double>(
    0,
    (sum, line) => sum + line.product.price * line.quantity,
  );

  List<InvoiceLineEntry> buildOrderedLines() => orderedProductIds
      .map((id) => linesByProductId[id])
      .whereType<InvoiceLineEntry>()
      .toList(growable: false);
}
