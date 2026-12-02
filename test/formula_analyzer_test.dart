import 'package:flutter_test/flutter_test.dart';
import 'package:chemmaster/chemistry/formula_analyzer.dart';

void main() {
  group('FormulaAnalyzer', () {
    test('calculates atom count and molar mass for water', () {
      final result = FormulaAnalyzer.analyze('H2O');
      expect(result.normalizedFormula, 'H2O');
      expect(result.totalAtoms, 3);
      expect(result.atomCounts, {'H': 2, 'O': 1});
      expect(result.molarMass, closeTo(18.015, 0.001));
    });

    test('counts nested groups and calculates calcium hydroxide mass', () {
      final result = FormulaAnalyzer.analyze('Ca(OH)2');
      expect(result.totalAtoms, 5);
      expect(result.atomCounts, {'Ca': 1, 'O': 2, 'H': 2});
      expect(result.molarMass, closeTo(74.092, 0.001));
      expect(result.elements.length, 3);
      expect(result.elements.fold<double>(0, (sum, item) => sum + item.massPercent),
          closeTo(100, 0.001));
    });

    test('accepts subscript characters and lower-case formula input', () {
      final result = FormulaAnalyzer.analyze(' h₂so₄ ');
      expect(result.normalizedFormula, 'H2SO4');
      expect(result.atomCounts, {'H': 2, 'S': 1, 'O': 4});
    });

    test('rejects unsupported charges and hydrate notation clearly', () {
      expect(() => FormulaAnalyzer.analyze('SO4^2-'), throwsFormatException);
      expect(() => FormulaAnalyzer.analyze('CuSO4.5H2O'), throwsFormatException);
    });
  });
}
