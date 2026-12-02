import '../data/periodic_elements.dart';
import 'formula_parser.dart';

class FormulaElementAnalysis {
  final String symbol;
  final String namePt;
  final double atomicMass;
  final int atomCount;
  final double massContribution;
  final double massPercent;

  const FormulaElementAnalysis({
    required this.symbol,
    required this.namePt,
    required this.atomicMass,
    required this.atomCount,
    required this.massContribution,
    required this.massPercent,
  });
}

class ChemicalFormulaAnalysis {
  final String normalizedFormula;
  final Map<String, int> atomCounts;
  final int totalAtoms;
  final double molarMass;
  final List<FormulaElementAnalysis> elements;

  const ChemicalFormulaAnalysis({
    required this.normalizedFormula,
    required this.atomCounts,
    required this.totalAtoms,
    required this.molarMass,
    required this.elements,
  });
}

class FormulaAnalyzer {
  static final Map<String, ChemicalElement> _elementsBySymbol = {
    for (final element in periodicElements) element.symbol: element,
  };

  static ChemicalFormulaAnalysis analyze(String input) {
    final normalized = FormulaParser.normalize(input);
    final atomCounts = FormulaParser.parse(normalized);
    if (atomCounts.isEmpty) {
      throw const FormatException('The formula contains no recognised atoms.');
    }

    final entries = atomCounts.entries.toList()
      ..sort((a, b) {
        final aNumber = _elementsBySymbol[a.key]?.number ?? 999;
        final bNumber = _elementsBySymbol[b.key]?.number ?? 999;
        return aNumber.compareTo(bNumber);
      });

    var totalAtoms = 0;
    var molarMass = 0.0;
    for (final entry in entries) {
      final element = _elementsBySymbol[entry.key];
      if (element == null) {
        throw FormatException('Atomic mass unavailable for ' + entry.key + '.');
      }
      totalAtoms += entry.value;
      molarMass += element.atomicMass * entry.value;
    }

    if (!molarMass.isFinite || molarMass <= 0) {
      throw const FormatException('Could not calculate a valid formula mass.');
    }

    final elements = entries.map((entry) {
      final element = _elementsBySymbol[entry.key]!;
      final contribution = element.atomicMass * entry.value;
      return FormulaElementAnalysis(
        symbol: entry.key,
        namePt: element.name,
        atomicMass: element.atomicMass,
        atomCount: entry.value,
        massContribution: contribution,
        massPercent: contribution / molarMass * 100,
      );
    }).toList(growable: false);

    return ChemicalFormulaAnalysis(
      normalizedFormula: normalized,
      atomCounts: Map.unmodifiable(atomCounts),
      totalAtoms: totalAtoms,
      molarMass: molarMass,
      elements: elements,
    );
  }
}
