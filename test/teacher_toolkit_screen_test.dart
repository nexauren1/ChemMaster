import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chemmaster/screens/teacher_toolkit_screen.dart';

void main() {
  testWidgets('teacher toolkit explains the lesson flow in Portuguese', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('pt'),
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [Locale('pt'), Locale('en')],
        home: TeacherToolkitScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ferramentas para professores'), findsOneWidget);
    expect(find.text('Exemplo de aula de 50 minutos'), findsOneWidget);
    final equationTool = find.text('Construtor de equações');
    await tester.scrollUntilVisible(
      equationTool,
      120,
      scrollable: find.byType(Scrollable).first,
    );
    expect(equationTool, findsOneWidget);
  });

  testWidgets('teacher toolkit is translated into English', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en'),
        supportedLocales: [Locale('pt'), Locale('en')],
        home: TeacherToolkitScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Teacher toolkit'), findsOneWidget);
    expect(find.text('A sample 50-minute lesson'), findsOneWidget);
    final formulaTool = find.text('Formula explorer');
    await tester.scrollUntilVisible(
      formulaTool,
      120,
      scrollable: find.byType(Scrollable).first,
    );
    expect(formulaTool, findsOneWidget);
  });
}
