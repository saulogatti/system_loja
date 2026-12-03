import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/utils/repository_error.dart';
import 'package:system_loja/screens/sales/cubit/sales_invoice_state.dart';
import 'package:system_loja/screens/sales/sales_messages.dart';

import '../../support/localized_app.dart';

void main() {
  final l10n = testL10n();

  group('SalesInvoiceMessageText', () {
    test('traduz cada mensagem do formulário', () {
      expect(
        const SalesInvoiceMessage.insufficientStock(available: 7).text(l10n),
        'Estoque insuficiente! Disponível: 7',
      );
      expect(const SalesInvoiceMessage.noItems().text(l10n), 'Erro: Adicione pelo menos um item!');
      expect(
        const SalesInvoiceMessage.personRequired().text(l10n),
        'Selecione um cliente ou empresa',
      );
      expect(
        const SalesInvoiceMessage.paymentMethodRequired().text(l10n),
        'Selecione uma forma de pagamento',
      );
      expect(
        const SalesInvoiceMessage.saveError(error: InsufficientStock('Café')).text(l10n),
        'Estoque insuficiente para o produto Café',
      );
      expect(
        const SalesInvoiceMessage.saveError(
          error: OperationFailed(RepositoryOperation.create, entity: RepositoryEntity.sale),
        ).text(l10n),
        'Erro ao salvar venda',
      );
    });

    test('mensagens com os mesmos dados são iguais (evita snackbar duplicado)', () {
      expect(
        const SalesInvoiceMessage.insufficientStock(available: 3),
        const SalesInvoiceMessage.insufficientStock(available: 3),
      );
    });
  });
}
