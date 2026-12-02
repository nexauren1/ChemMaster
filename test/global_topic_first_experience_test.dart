import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chemmaster/main.dart';

void main() {
  testWidgets('Academy browses concepts without showing school grades', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('pt'),
        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [Locale('pt'), Locale('en')],
        home: Scaffold(body: AcademyScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Explorar Química'), findsOneWidget);
    expect(find.text('9.ª classe'), findsNothing);
    expect(find.text('10.ª classe'), findsNothing);
    expect(find.text('Todas as classes'), findsNothing);
    final searchField = find.byKey(const ValueKey('academy-search'));
    await tester.scrollUntilVisible(
      searchField,
      120,
      scrollable: find.byType(Scrollable).first,
    );
    expect(searchField, findsOneWidget);

    await tester.enterText(searchField, 'isotopos');
    await tester.pumpAndSettle();

    expect(find.textContaining('Isótopos'), findsWidgets);
    expect(find.text('9.ª classe'), findsNothing);
    expect(find.text('10.ª classe'), findsNothing);
  });

  test('legacy quiz history labels no longer expose saved grade prefixes', () {
    expect(
      quizProgressDisplayLabel('quiz-9.ª classe-Neutralização-practice', false),
      'Neutralização • Treino',
    );
    expect(
      quizProgressDisplayLabel('quiz-10.ª classe-Neutralização-exam', true),
      'Neutralisation • Exam',
    );
    expect(
      quizProgressDisplayLabel('quiz-Todas-Todos os tópicos-practice', false),
      'Todos os tópicos • Treino',
    );
  });

  testWidgets('Quiz setup filters by topic, not by school grade', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('pt'),
        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [Locale('pt'), Locale('en')],
        home: QuizScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Arena de desafios'), findsOneWidget);
    expect(find.text('Tema'), findsOneWidget);
    expect(find.text('Classe'), findsNothing);
    expect(find.text('9.ª classe'), findsNothing);
    expect(find.text('10.ª classe'), findsNothing);
  });
}
