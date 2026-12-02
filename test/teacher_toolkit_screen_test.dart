import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chemmaster/screens/teacher_toolkit_screen.dart';

void main() {
  testWidgets('teacher toolkit explains the lesson flow in Portuguese', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('pt'),
        supportedLocales: [Locale('pt'), Locale('en')],
        home: TeacherToolkitScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ferramentas para professores'), findsOneWidget);
    expect(find.text('Exemplo de aula de 50 minutos'), findsOneWidget);
    expect(find.text('Construtor de equações'), findsOneWidget);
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
    expect(find.text('Formula explorer'), findsOneWidget);
  });
}
