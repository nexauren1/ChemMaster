import 'package:flutter_test/flutter_test.dart';
import 'package:chemmaster/chemistry/equation_analysis.dart';
import 'package:chemmaster/chemistry/equation_balancer.dart';
import 'package:chemmaster/chemistry/formula_parser.dart';
import 'package:chemmaster/chemistry/reaction_predictor.dart';
import 'package:chemmaster/data/chemical_catalog.dart';
import 'package:chemmaster/data/periodic_elements.dart';
import 'package:chemmaster/data/reaction_localization.dart';

void main() {
  group('Release candidate reaction coverage', () {
    test('every curated reactant combination returns a balanced equation', () {
      final combinations = ReactionPredictor.curatedReactantSets;
      expect(combinations.length, greaterThanOrEqualTo(75));
      expect(combinations.toSet().length, combinations.length,
          reason: 'The reaction catalogue should not contain duplicate inputs.');

      for (final combination in combinations) {
        final result = ReactionPredictor.predict(combination);
        expect(result, isNotNull, reason: combination);
        expect(
          EquationAnalysis.isBalanced(result!.equation),
          isTrue,
          reason: '${result.title}: ${result.equation}',
        );
        final english = localizedReactionText(result, true);
        expect(english.title, isNot(result.title),
            reason: 'Missing English title for ${result.title}');
      }
    });

    test('known reagent and product formulas are covered by the catalogue', () {
      final selectable = {
        ...chemicalCatalog.map((item) => item.formula),
        ...periodicElements.map((element) => element.symbol),
      };
      for (final combination in ReactionPredictor.curatedReactantSets) {
        final prediction = ReactionPredictor.predict(combination)!;
        for (final formula in combination.split(' + ')) {
          expect(selectable, contains(formula), reason: 'Missing reactant $formula');
          expect(FormulaParser.parse(formula), isNotEmpty);
        }
        final productSide = prediction.equation.split('→').last;
        for (final term in productSide.split('+')) {
          final formula = term.trim().replaceFirst(RegExp(r'^\d+\s*'), '');
          expect(selectable, contains(formula), reason: 'Missing product $formula');
          final parsed = FormulaParser.parse(formula);
          expect(parsed, isNotEmpty, reason: 'Invalid product formula $formula');
        }
      }
    });

    test('molecular sulfur can be selected and used in sulfide reactions', () {
      final sulfur = commonSubstances.firstWhere((item) => item.formula == 'S8');
      expect(formulaForReaction(sulfur), 'S8');
      final result = ReactionPredictor.predict('K + S8');
      expect(result, isNotNull);
      expect(result!.equation, '16K + S8 → 8K2S');
      expect(EquationAnalysis.isBalanced(result.equation), isTrue);
    });

    test('precipitation and nitrogen/sulfur examples return expected products', () {
      expect(
        ReactionPredictor.predict('AgNO3 + KBr')!.equation,
        'AgNO3 + KBr → AgBr + KNO3',
      );
      expect(
        ReactionPredictor.predict('Pb(NO3)2 + KI')!.equation,
        'Pb(NO3)2 + 2KI → PbI2 + 2KNO3',
      );
      expect(
        ReactionPredictor.predict('N2 + H2')!.equation,
        'N2 + 3H2 → 2NH3',
      );
      expect(
        ReactionPredictor.predict('Cl2 + H2O')!.equation,
        'Cl2 + H2O → HCl + HClO',
      );
    });
  });

  group('EquationBalancer input robustness', () {
    test('keeps provided coefficients and removes phase labels', () {
      expect(
        EquationBalancer.balance('2H2(g) + O2(g) -> H2O(l)'),
        '2H2 + O2 → 2H2O',
      );
    });

    test('balances equations with nested polyatomic groups', () {
      expect(
        EquationBalancer.balance('Pb(NO3)2 + KI -> PbI2 + KNO3'),
        'Pb(NO3)2 + 2KI → PbI2 + 2KNO3',
      );
    });

    test('rejects equations with no atom-conserving positive solution', () {
      expect(
        () => EquationBalancer.balance('NaCl -> Na + O2'),
        throwsFormatException,
      );
    });
  });
}
