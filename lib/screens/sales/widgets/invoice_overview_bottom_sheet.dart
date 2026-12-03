import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/models/invoice.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/utils/extension_date_time.dart';

/// Exibe um bottom sheet com visão geral dos dados da nota fiscal.
///
/// Substitui o diálogo de detalhes, apresentando as informações da nota
/// num painel deslizante com lista de itens e dados de pagamento.
class InvoiceOverviewBottomSheet extends StatelessWidget {
  /// Cria uma instância de [InvoiceOverviewBottomSheet].
  const InvoiceOverviewBottomSheet({required this.invoice, super.key});

  /// Nota fiscal cujas informações serão exibidas.
  final Invoice invoice;

  /// Exibe o bottom sheet de visão geral da nota fiscal.
  static Future<void> show(BuildContext context, Invoice invoice) => showLumenBottomSheet<void>(
    context: context,
    builder: (_) => InvoiceOverviewBottomSheet(invoice: invoice),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final data = invoice.data;
    final palette = LumenThemeExt.of(context).palette;

    // O sheet do kit dimensiona pelo conteúdo, então a altura é fixada aqui
    // (60% da tela) e a lista de itens rola dentro dela.
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.6,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: palette.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.receipt_long, size: 28, color: palette.primary),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.salesInvoiceShort(data.invoiceNumber),
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold, color: palette.textPrimary),
                      ),
                      Text(
                        l10n.salesInvoiceId('${invoice.id}'),
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: palette.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const LumenDivider(),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  _InfoRow(
                    icon: data.customerId != null ? Icons.person_outline : Icons.business_outlined,
                    label: data.customerId != null ? l10n.salesCustomer : l10n.salesCompany,
                    value: data.personDisplayName,
                  ),
                  _InfoRow(
                    icon: Icons.badge_outlined,
                    label: data.customerId != null ? l10n.fieldCpf : l10n.fieldCnpj,
                    value: data.personDocument,
                  ),
                  _InfoRow(
                    icon: Icons.payment_outlined,
                    label: l10n.salesPaymentMethodLabel,
                    value: data.paymentMethod,
                  ),
                  _InfoRow(
                    icon: Icons.calendar_today_outlined,
                    label: l10n.salesIssueDate,
                    value: data.issueDate.toFormattedDate(),
                  ),
                  _InfoRow(
                    icon: Icons.attach_money,
                    label: l10n.salesTotalValue,
                    value: 'R\$ ${data.totalValue.toStringAsFixed(2)}',
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.salesItemsWithCount(data.items.length),
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold, color: palette.textPrimary),
                  ),
                  const SizedBox(height: 8),
                  ...data.items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Semantics(
                        label: l10n.salesItemSemantic(
                          item.quantity,
                          item.productName,
                          'R\$ ${item.totalValue.toStringAsFixed(2)}',
                        ),
                        excludeSemantics: true,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                '${item.quantity}× ${item.productName}',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: palette.textPrimary),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              'R\$ ${item.totalValue.toStringAsFixed(2)}',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: palette.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            LumenButton.ghost(
              label: l10n.actionClose,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Invoice>('invoice', invoice));
  }
}

/// Linha de informação com ícone, rótulo e valor.
class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final palette = LumenThemeExt.of(context).palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Semantics(
        label: '$label: $value',
        excludeSemantics: true,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: palette.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.labelSmall
                        ?.copyWith(color: palette.textSecondary),
                  ),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: palette.textPrimary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<IconData>('icon', icon));
    properties.add(StringProperty('label', label));
    properties.add(StringProperty('value', value));
  }
}
