import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chemmaster/screens/formula_explorer_screen.dart';

void main() {
  testWidgets('formula explorer presents results in Portuguese', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('pt'),
        supportedLocales: [Locale('pt'), Locale('en')],
        home: FormulaExplorerScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Explorador de fórmulas'), findsOneWidget);
    expect(find.text('74.092 g/mol'), findsOneWidget);
    expect(find.text('Contagem de átomos e contribuição em massa'), findsOneWidget);
  });

  testWidgets('formula explorer presents results in English and analyses a new formula', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en'),
        supportedLocales: [Locale('pt'), Locale('en')],
        home: FormulaExplorerScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Formula explorer'), findsOneWidget);
    expect(find.text('Formula support and limits'), findsOneWidget);

    await tester.tap(find.widgetWithText(ActionChip, 'H2O'));
    await tester.pumpAndSettle();

    expect(find.text('18.015 g/mol'), findsOneWidget);
    expect(find.textContaining('Oxygen'), findsOneWidget);
  });
}
