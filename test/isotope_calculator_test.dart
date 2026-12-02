import 'package:flutter_test/flutter_test.dart';
import 'package:chemmaster/chemistry/isotope_calculator.dart';

void main() {
  group('Isotope calculations', () {
    test('mass number is protons plus neutrons', () {
      final chlorine35 = IsotopeResult.calculate(atomicNumber: 17, massNumber: 35);
      expect(chlorine35.neutrons, 18);
      expect(chlorine35.electrons, 17);
    });

    test('supports carbon-14 without changing the element identity', () {
      final carbon14 = IsotopeResult.calculate(atomicNumber: 6, massNumber: 14);
      expect(carbon14.atomicNumber, 6);
      expect(carbon14.neutrons, 8);
    });

    test('rejects a mass number below the atomic number', () {
      expect(
        () => IsotopeResult.calculate(atomicNumber: 8, massNumber: 7),
        throwsArgumentError,
      );
    });

    test('calculates ion electron count when charge is supplied', () {
      final sodiumIon = IsotopeResult.calculate(
        atomicNumber: 11,
        massNumber: 23,
        charge: 1,
      );
      expect(sodiumIon.electrons, 10);
      expect(sodiumIon.neutrons, 12);
    });

    test('renders standard nuclide notation', () {
      final chlorine = IsotopeResult.calculate(atomicNumber: 17, massNumber: 35);
      expect(chlorine.notation('Cl'), '³⁵₁₇Cl');
    });

    test('includes textbook isotope examples and useful abundance ranges', () {
      expect(isotopeCatalog['H']!.map((item) => item.massNumber), containsAll([1, 2, 3]));
      expect(isotopeCatalog['O']!.map((item) => item.massNumber), containsAll([16, 17, 18]));
      expect(isotopeCatalog['Cl']!.map((item) => item.massNumber), containsAll([35, 37]));
      expect(isotopeCatalog['C']!.firstWhere((item) => item.massNumber == 14).isStable, isFalse);
      expect(isotopeCatalog['Cl']!.every((item) => item.abundancePt != null), isTrue);
    });
  });
}
