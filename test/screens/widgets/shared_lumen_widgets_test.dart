import 'package:flutter_test/flutter_test.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/screens/widgets/card_list_item.dart';
import 'package:system_loja/screens/widgets/empty_widget.dart';
import 'package:system_loja/screens/widgets/overlay_app_widget.dart';
import 'package:system_loja/screens/widgets/report_widget.dart';

import '../../support/localized_app.dart';

Widget _app(Widget child) => localizedApp(child);

void main() {
  group('EmptyWidget', () {
    testWidgets('desenha LumenEmptyState com mensagem, submensagem e ação', (tester) async {
      await tester.pumpWidget(
        _app(
          EmptyWidget(
            message: 'Nada aqui',
            subMessage: 'Cadastre um item',
            action: TextButton(onPressed: () {}, child: const Text('Adicionar')),
          ),
        ),
      );

      expect(find.byType(LumenEmptyState), findsOneWidget);
      expect(find.text('Nada aqui'), findsOneWidget);
      expect(find.text('Cadastre um item'), findsOneWidget);
      expect(find.text('Adicionar'), findsOneWidget);
    });

    testWidgets('usa semanticLabel quando informado', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        _app(const EmptyWidget(message: 'Nada aqui', semanticLabel: 'Lista vazia')),
      );

      expect(find.bySemanticsLabel('Lista vazia'), findsOneWidget);
      handle.dispose();
    });
  });

  group('CardListItem', () {
    testWidgets('mostra inicial, título, subtítulo e chama onTap', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        _app(CardListItem(title: 'maria', subTitle: 'Cliente', onTap: () => tapped = true)),
      );

      expect(find.byType(LumenCard), findsOneWidget);
      expect(find.byType(LumenAvatar), findsOneWidget);
      expect(find.text('M'), findsOneWidget);
      expect(find.text('maria'), findsOneWidget);
      expect(find.text('Cliente'), findsOneWidget);
      expect(find.byTooltip('Excluir maria'), findsNothing);

      await tester.tap(find.text('maria'));
      expect(tapped, isTrue);
    });

    testWidgets('mostra botão de excluir quando onDelete é informado', (tester) async {
      var deleted = false;
      await tester.pumpWidget(
        _app(
          CardListItem(
            title: 'Produto',
            subTitle: '',
            onTap: () {},
            onDelete: () => deleted = true,
          ),
        ),
      );

      await tester.tap(find.byTooltip('Excluir Produto'));
      expect(deleted, isTrue);
    });
  });

  group('ReportSelector', () {
    testWidgets('com dados abre o menu e repassa a ação escolhida', (tester) async {
      ReportAction? chosen;
      await tester.pumpWidget(
        _app(ReportSelector(hasData: true, onAction: (action) async => chosen = action)),
      );

      await tester.tap(find.byType(LumenMenuButton<ReportAction>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Imprimir PDF'));
      await tester.pumpAndSettle();

      expect(chosen, ReportAction.printPdf);
    });

    testWidgets('sem dados não abre o menu', (tester) async {
      await tester.pumpWidget(_app(ReportSelector(hasData: false, onAction: (action) async {})));

      await tester.tap(find.byType(LumenMenuButton<ReportAction>), warnIfMissed: false);
      await tester.pumpAndSettle();

      expect(find.text('Exportar CSV'), findsNothing);
    });
  });

  group('OverlayApp', () {
    testWidgets('insere e remove o painel de loading', (tester) async {
      final overlay = OverlayApp();
      const host = SizedBox();
      await tester.pumpWidget(_app(host));
      final context = tester.element(find.byType(SizedBox).last);

      overlay.createHighlightOverlay(
        label: 'Carregando...',
        color: Colors.black,
        context: context,
        widget: host,
      );
      await tester.pump();

      expect(find.byType(LumenLoadingPanel), findsOneWidget);
      expect(find.text('Carregando...'), findsOneWidget);

      overlay.removeHighlightOverlay();
      await tester.pump();

      expect(find.byType(LumenLoadingPanel), findsNothing);
    });
  });
}
