import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/screens/sales/cubit/sales_invoice_state.dart';
import 'package:system_loja/screens/sales/cubit/sales_state.dart';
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
      expect(const SalesInvoiceMessage.saveError(detail: 'Falha X').text(l10n), 'Falha X');
    });

    test('mensagens com os mesmos dados são iguais (evita snackbar duplicado)', () {
      expect(
        const SalesInvoiceMessage.insufficientStock(available: 3),
        const SalesInvoiceMessage.insufficientStock(available: 3),
      );
    });
  });

  group('salesErrorText', () {
    String text(SalesErrorKind kind) => salesErrorText(
      l10n,
      kind: kind,
      detail: 'boom',
      repositoryFallback: l10n.salesLoadInvoicesError,
    );

    test('erro do repositório usa o prefixo da tela', () {
      expect(text(SalesErrorKind.repository), 'Erro ao carregar notas fiscais! boom');
    });

    test('erro específico não duplica o prefixo', () {
      expect(text(SalesErrorKind.loadCustomers), 'Erro ao carregar clientes: boom');
      expect(text(SalesErrorKind.loadSales), 'Erro ao carregar vendas: boom');
      expect(text(SalesErrorKind.loadCompanies), 'Erro ao carregar empresas: boom');
      expect(text(SalesErrorKind.loadProducts), 'Erro ao carregar produtos! boom');
    });
  });
}
