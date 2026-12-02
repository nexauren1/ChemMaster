import 'package:flutter_test/flutter_test.dart';
import 'package:chemmaster/data/curriculum.dart';
import 'package:chemmaster/data/curriculum_localization.dart';
import 'package:chemmaster/data/quiz_bank.dart';
import 'package:chemmaster/data/quiz_bank_localization.dart';

void main() {
  group('Mozambique school curriculum alignment', () {
    test('grade 9 follows the six units in the national activity workbook', () {
      final grade9 = mozambiqueCurriculum.firstWhere((item) => item.grade == '9.ª classe');
      expect(grade9.units.length, 6);
      final titles = grade9.units.map((unit) => unit.title).toList();
      expect(titles, contains('I — Principais classes de compostos inorgânicos'));
      expect(titles, contains('II — Estrutura atómica e tabela periódica'));
      expect(titles, contains('III — Ligação química'));
      expect(titles.any((title) => title.contains('Cloro')), isTrue);
      expect(titles.any((title) => title.contains('Enxofre')), isTrue);
      expect(titles.any((title) => title.contains('Nitrogénio')), isTrue);

      final lessons = grade9.units.expand((unit) => unit.lessons).toList();
      expect(lessons.length, 24);
      expect(lessons.any((lesson) => lesson.id == '9-u2-2' && lesson.title.contains('Isótopos')), isTrue);
      expect(lessons.every((lesson) => englishLessons.containsKey(lesson.id)), isTrue);
    });

    test('grade 10 follows the Pearson subject sequence', () {
      final grade10 = mozambiqueCurriculum.firstWhere((item) => item.grade == '10.ª classe');
      expect(grade10.units.length, 6);
      final allLessons = grade10.units.expand((unit) => unit.lessons).toList();
      expect(allLessons.length, 27);
      expect(allLessons.every((lesson) => englishLessons.containsKey(lesson.id)), isTrue);
      expect(allLessons.any((lesson) => lesson.title.contains('Hidrocarbonetos')), isTrue);
      expect(allLessons.any((lesson) => lesson.title.contains('Fenóis')), isTrue);
      expect(allLessons.any((lesson) => lesson.title.toLowerCase().contains('aldeídos')), isTrue);
      expect(allLessons.any((lesson) => lesson.title.contains('Ésteres')), isTrue);
    });

    test('revised grade 9 and 10 unit titles have English translations', () {
      final grades = mozambiqueCurriculum.where(
        (item) => item.grade == '9.ª classe' || item.grade == '10.ª classe',
      );
      for (final grade in grades) {
        for (final unit in grade.units) {
          expect(localizedUnitTitle(unit.title, true), isNot(unit.title));
        }
      }
    });
  });

  test('the complete topic library has English translations', () {
    final allLessons = mozambiqueCurriculum
        .expand((curriculum) => curriculum.units)
        .expand((unit) => unit.lessons)
        .toList();
    expect(allLessons.length, 85);
    expect(allLessons.every((lesson) => englishLessons.containsKey(lesson.id)), isTrue);

    for (final curriculum in mozambiqueCurriculum) {
      for (final unit in curriculum.units) {
        expect(localizedUnitTitle(unit.title, true), isNot(unit.title));
      }
    }
  });

  group('Quiz challenge', () {
    test('has broad coverage across grades 7 to 12 and includes isotope practice', () {
      expect(quizBank.length, greaterThanOrEqualTo(60));
      for (final grade in [
        '7.ª classe','8.ª classe','9.ª classe','10.ª classe','11.ª classe','12.ª classe',
      ]) {
        expect(quizBank.any((question) => question.grade == grade), isTrue, reason: grade);
      }
      expect(quizBank.any((question) => question.prompt.contains('número de massa A')), isTrue);
      expect(quizBank.any((question) => question.prompt.contains('isótopos')), isTrue);
    });

    test('each question has an English prompt, answer options and explanation', () {
      for (final question in quizBank) {
        final english = localizedQuizQuestion(question, true);
        expect(english.prompt, isNot(question.prompt), reason: question.id);
        expect(english.options.length, question.options.length, reason: question.id);
        expect(english.explanation, isNot(question.explanation), reason: question.id);
        expect(localizedQuizUnit(question.unit, true), isNotEmpty);
      }
    });
  });
}
