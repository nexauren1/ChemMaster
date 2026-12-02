import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chemmaster/screens/formula_explorer_screen.dart';

void main() {
  testWidgets('formula explorer presents results in Portuguese', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('pt'),
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [Locale('pt'), Locale('en')],
        home: FormulaExplorerScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Explorador de fórmulas'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('74.092 g/mol'),
      180,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('74.092 g/mol'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Contagem de átomos e contribuição em massa'),
      180,
      scrollable: find.byType(Scrollable).first,
    );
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
    final waterChip = find.widgetWithText(ActionChip, 'H2O');
    await tester.scrollUntilVisible(
      waterChip,
      120,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(waterChip);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('18.015 g/mol'),
      180,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('18.015 g/mol'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('Oxygen'),
      180,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('Oxygen'), findsWidgets);
    await tester.scrollUntilVisible(
      find.text('Formula support and limits'),
      180,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Formula support and limits'), findsOneWidget);
  });
}
