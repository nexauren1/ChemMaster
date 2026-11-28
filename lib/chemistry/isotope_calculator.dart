class IsotopeResult {
  final int atomicNumber;
  final int massNumber;
  final int neutrons;
  final int electrons;
  const IsotopeResult({
    required this.atomicNumber,
    required this.massNumber,
    required this.neutrons,
    required this.electrons,
  });

  factory IsotopeResult.calculate({
    required int atomicNumber,
    required int massNumber,
    int? charge,
  }) {
    if (atomicNumber < 1 || massNumber < atomicNumber) {
      throw ArgumentError('O número de massa A tem de ser igual ou superior a Z.');
    }
    final ionicCharge = charge ?? 0;
    final electronCount = atomicNumber - ionicCharge;
    if (electronCount < 0) {
      throw ArgumentError('A carga indicada não pode produzir um número negativo de electrões.');
    }
    return IsotopeResult(
      atomicNumber: atomicNumber,
      massNumber: massNumber,
      neutrons: massNumber - atomicNumber,
      electrons: electronCount,
    );
  }

  static const _superscripts = '⁰¹²³⁴⁵⁶⁷⁸⁹';
  static const _subscripts = '₀₁₂₃₄₅₆₇₈₉';

  static String _mapDigits(int value, String alphabet) {
    return value.toString().split('').map((digit) {
      return alphabet[int.parse(digit)];
    }).join();
  }

  /// Standard nuclide notation, for example ³⁵₁₇Cl.
  String notation(String symbol) =>
      '${_mapDigits(massNumber, _superscripts)}${_mapDigits(atomicNumber, _subscripts)}$symbol';
}

class IsotopeRecord {
  final int massNumber;
  final bool isStable;
  final String notePt;
  final String noteEn;
  final String? abundancePt;
  final String? abundanceEn;
  const IsotopeRecord({
    required this.massNumber,
    required this.isStable,
    required this.notePt,
    required this.noteEn,
    this.abundancePt,
    this.abundanceEn,
  });
}

const isotopeCatalog = <String, List<IsotopeRecord>>{
  'H': [
    IsotopeRecord(massNumber: 1, isStable: true, notePt: 'Prótio: o núcleo tem apenas um protão.', noteEn: 'Protium: its nucleus contains only one proton.', abundancePt: '99,972–99,999%', abundanceEn: '99.972–99.999%'),
    IsotopeRecord(massNumber: 2, isStable: true, notePt: 'Deutério: tem um neutrão além do protão.', noteEn: 'Deuterium: it has one neutron in addition to its proton.', abundancePt: '0,001–0,028%', abundanceEn: '0.001–0.028%'),
    IsotopeRecord(massNumber: 3, isStable: false, notePt: 'Trítio: isótopo radioactivo usado em aplicações específicas.', noteEn: 'Tritium: a radioactive isotope used in specialised applications.'),
  ],
  'He': [
    IsotopeRecord(massNumber: 3, isStable: true, notePt: 'Hélio-3: dois protões e um neutrão.', noteEn: 'Helium-3: two protons and one neutron.', abundancePt: '≈0,0002%', abundanceEn: '≈0.0002%'),
    IsotopeRecord(massNumber: 4, isStable: true, notePt: 'Hélio-4: dois protões e dois neutrões.', noteEn: 'Helium-4: two protons and two neutrons.', abundancePt: '≈99,9998%', abundanceEn: '≈99.9998%'),
  ],
  'C': [
    IsotopeRecord(massNumber: 12, isStable: true, notePt: 'Carbono-12: seis protões e seis neutrões.', noteEn: 'Carbon-12: six protons and six neutrons.', abundancePt: '98,84–99,04%', abundanceEn: '98.84–99.04%'),
    IsotopeRecord(massNumber: 13, isStable: true, notePt: 'Carbono-13: seis protões e sete neutrões.', noteEn: 'Carbon-13: six protons and seven neutrons.', abundancePt: '0,96–1,16%', abundanceEn: '0.96–1.16%'),
    IsotopeRecord(massNumber: 14, isStable: false, notePt: 'Carbono-14: radioactivo; usado na datação de materiais orgânicos.', noteEn: 'Carbon-14: radioactive; used to date organic materials.'),
  ],
  'N': [
    IsotopeRecord(massNumber: 14, isStable: true, notePt: 'Nitrogénio-14: sete protões e sete neutrões.', noteEn: 'Nitrogen-14: seven protons and seven neutrons.', abundancePt: '99,578–99,663%', abundanceEn: '99.578–99.663%'),
    IsotopeRecord(massNumber: 15, isStable: true, notePt: 'Nitrogénio-15: sete protões e oito neutrões.', noteEn: 'Nitrogen-15: seven protons and eight neutrons.', abundancePt: '0,337–0,422%', abundanceEn: '0.337–0.422%'),
  ],
  'O': [
    IsotopeRecord(massNumber: 16, isStable: true, notePt: 'Oxigénio-16: oito protões e oito neutrões.', noteEn: 'Oxygen-16: eight protons and eight neutrons.', abundancePt: '99,738–99,776%', abundanceEn: '99.738–99.776%'),
    IsotopeRecord(massNumber: 17, isStable: true, notePt: 'Oxigénio-17: oito protões e nove neutrões.', noteEn: 'Oxygen-17: eight protons and nine neutrons.', abundancePt: '0,0367–0,0400%', abundanceEn: '0.0367–0.0400%'),
    IsotopeRecord(massNumber: 18, isStable: true, notePt: 'Oxigénio-18: oito protões e dez neutrões.', noteEn: 'Oxygen-18: eight protons and ten neutrons.', abundancePt: '0,187–0,222%', abundanceEn: '0.187–0.222%'),
  ],
  'Cl': [
    IsotopeRecord(massNumber: 35, isStable: true, notePt: 'Cloro-35: dezassete protões e dezoito neutrões.', noteEn: 'Chlorine-35: seventeen protons and eighteen neutrons.', abundancePt: '75,5–76,1%', abundanceEn: '75.5–76.1%'),
    IsotopeRecord(massNumber: 37, isStable: true, notePt: 'Cloro-37: dezassete protões e vinte neutrões.', noteEn: 'Chlorine-37: seventeen protons and twenty neutrons.', abundancePt: '23,9–24,5%', abundanceEn: '23.9–24.5%'),
  ],
  'S': [
    IsotopeRecord(massNumber: 32, isStable: true, notePt: 'Enxofre-32: dezasseis protões e dezasseis neutrões.', noteEn: 'Sulfur-32: sixteen protons and sixteen neutrons.', abundancePt: '94,41–95,29%', abundanceEn: '94.41–95.29%'),
    IsotopeRecord(massNumber: 33, isStable: true, notePt: 'Enxofre-33: dezasseis protões e dezassete neutrões.', noteEn: 'Sulfur-33: sixteen protons and seventeen neutrons.', abundancePt: '0,729–0,797%', abundanceEn: '0.729–0.797%'),
    IsotopeRecord(massNumber: 34, isStable: true, notePt: 'Enxofre-34: dezasseis protões e dezoito neutrões.', noteEn: 'Sulfur-34: sixteen protons and eighteen neutrons.', abundancePt: '3,96–4,77%', abundanceEn: '3.96–4.77%'),
    IsotopeRecord(massNumber: 36, isStable: true, notePt: 'Enxofre-36: dezasseis protões e vinte neutrões.', noteEn: 'Sulfur-36: sixteen protons and twenty neutrons.', abundancePt: '0,0129–0,0187%', abundanceEn: '0.0129–0.0187%'),
  ],
};
