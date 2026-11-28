import 'formula_parser.dart';

class _Q {
  final int n, d;
  _Q(int numerator, [int denominator = 1])
      : n = denominator < 0 ? -numerator : numerator,
        d = denominator < 0 ? -denominator : denominator {
    if (denominator == 0) throw StateError('Divisão por zero');
  }

  static int gcd(int a, int b) => b == 0 ? a.abs() : gcd(b, a % b);
  _Q norm() {
    final g = gcd(n, d);
    return _Q(n ~/ g, d ~/ g);
  }

  _Q operator +(_Q b) => _Q(n * b.d + b.n * d, d * b.d).norm();
  _Q operator -(_Q b) => _Q(n * b.d - b.n * d, d * b.d).norm();
  _Q operator *(_Q b) => _Q(n * b.n, d * b.d).norm();
  _Q operator /(_Q b) => _Q(n * b.d, d * b.n).norm();
  bool get zero => n == 0;
}

class _EquationTerm {
  final String formula;
  final int givenCoefficient;
  const _EquationTerm(this.formula, this.givenCoefficient);
}

class EquationBalancer {
  static _EquationTerm _readTerm(String raw) {
    final match = RegExp(r'^\s*([0-9]+)?\s*(.+?)\s*$').firstMatch(raw);
    if (match == null) throw const FormatException('Fórmula química inválida.');
    final coefficient = int.tryParse(match.group(1) ?? '') ?? 1;
    if (coefficient < 1) throw const FormatException('O coeficiente tem de ser positivo.');
    var formula = match.group(2)!.trim();
    // Physical-state labels do not affect atom counts.
    formula = formula.replaceAll(RegExp(r'\s*\((aq|s|l|g)\)\s*$', caseSensitive: false), '');
    return _EquationTerm(FormulaParser.normalize(formula), coefficient);
  }

  static String balance(String input) {
    final normalized = input
        .replaceAll('→', '->')
        .replaceAll('⇒', '->')
        .replaceAll('⇌', '->')
        .replaceAll('⟶', '->')
        .replaceAll('=>', '->')
        .replaceAll('=', '->')
        .replaceAll('＋', '+');
    final sides = normalized.split('->');
    if (sides.length != 2) {
      throw const FormatException('Separa reagentes e produtos com uma seta.');
    }
    final left = sides[0].split('+').map(_readTerm).toList();
    final right = sides[1].split('+').map(_readTerm).toList();
    final terms = [...left, ...right];
    if (left.isEmpty || right.isEmpty || terms.any((t) => t.formula.isEmpty) ||
        terms.length > 12) {
      throw const FormatException('Número de substâncias inválido (limite: 12 termos).');
    }

    final parsed = terms.map((t) => FormulaParser.parse(t.formula)).toList();
    final elements = parsed.expand((m) => m.keys).toSet().toList()..sort();
    if (elements.isEmpty || elements.length > 14) {
      throw const FormatException('Equação demasiado complexa para esta versão.');
    }

    final matrix = elements.map((element) => List.generate(terms.length, (column) {
      final direction = column < left.length ? 1 : -1;
      final given = terms[column].givenCoefficient;
      return _Q(direction * (parsed[column][element] ?? 0) * given);
    })).toList();

    final rows = matrix.length;
    final columns = terms.length;
    var pivotRow = 0;
    final pivots = <int>[];

    // Reduced row-echelon form over exact rational numbers.
    for (var column = 0; column < columns && pivotRow < rows; column++) {
      var selected = pivotRow;
      while (selected < rows && matrix[selected][column].zero) {
        selected++;
      }
      if (selected == rows) continue;
      final temp = matrix[pivotRow];
      matrix[pivotRow] = matrix[selected];
      matrix[selected] = temp;

      final pivot = matrix[pivotRow][column];
      for (var c = 0; c < columns; c++) {
        matrix[pivotRow][c] = matrix[pivotRow][c] / pivot;
      }
      for (var r = 0; r < rows; r++) {
        if (r == pivotRow) continue;
        final factor = matrix[r][column];
        if (factor.zero) continue;
        for (var c = 0; c < columns; c++) {
          matrix[r][c] = matrix[r][c] - factor * matrix[pivotRow][c];
        }
      }
      pivots.add(column);
      pivotRow++;
    }

    final free = List.generate(columns, (i) => i)
        .where((i) => !pivots.contains(i)).toList();
    if (free.isEmpty) {
      throw const FormatException('Não existe solução não nula para esta equação.');
    }

    final limits = switch (free.length) {
      1 => 5000,
      2 => 300,
      3 => 70,
      4 => 18,
      5 => 9,
      6 => 6,
      _ => 4,
    };
    const maxCandidates = 250000;
    var candidates = 0;
    List<int>? best;
    var bestScore = 1 << 60;

    void evaluate(List<int> freeValues) {
      final x = List<_Q>.filled(columns, _Q(0));
      for (var i = 0; i < free.length; i++) {
        x[free[i]] = _Q(freeValues[i]);
      }
      for (var row = 0; row < pivots.length; row++) {
        var sum = _Q(0);
        for (var column = 0; column < columns; column++) {
          if (column != pivots[row]) {
            sum = sum + matrix[row][column] * x[column];
          }
        }
        x[pivots[row]] = _Q(0) - sum;
      }
      if (x.any((value) => value.zero)) return;

      final sign = x.first.n < 0 ? -1 : 1;
      if (x.any((value) => value.n * sign <= 0)) return;

      var lcm = 1;
      for (final value in x) {
        final d = value.d;
        lcm = (lcm ~/ _Q.gcd(lcm, d)) * d;
      }
      final integerValues = x
          .map((value) => value.n * (lcm ~/ value.d) * sign)
          .toList();
      final divisor = integerValues.reduce(_Q.gcd);
      final reduced = integerValues.map((value) => value ~/ divisor).toList();
      if (reduced.any((value) => value <= 0)) return;

      final score = reduced.fold<int>(0, (sum, value) => sum + value);
      if (score < bestScore) {
        bestScore = score;
        best = reduced;
      }
    }

    void search(int at, List<int> values) {
      if (candidates >= maxCandidates) return;
      if (at == free.length) {
        candidates++;
        evaluate(values);
        return;
      }
      for (var value = 1; value <= limits; value++) {
        if (candidates >= maxCandidates) return;
        search(at + 1, [...values, value]);
      }
    }

    search(0, []);
    final multipliers = best;
    if (multipliers == null) {
      throw const FormatException(
        'Não foi encontrada uma solução inteira positiva. Confirma as fórmulas, os produtos e as condições da reacção.',
      );
    }

    // Fold coefficients supplied by the learner into the newly calculated ones.
    final finalCoefficients = List.generate(
      terms.length,
      (i) => multipliers[i] * terms[i].givenCoefficient,
    );
    final common = finalCoefficients.reduce(_Q.gcd);
    final reducedCoefficients = finalCoefficients.map((v) => v ~/ common).toList();

    // Final independent atom-count verification guards against solver regressions.
    for (final element in elements) {
      var leftCount = 0;
      var rightCount = 0;
      for (var i = 0; i < left.length; i++) {
        leftCount += (parsed[i][element] ?? 0) * reducedCoefficients[i];
      }
      for (var i = 0; i < right.length; i++) {
        final index = left.length + i;
        rightCount += (parsed[index][element] ?? 0) * reducedCoefficients[index];
      }
      if (leftCount != rightCount) {
        throw StateError('Falha interna na conservação do elemento $element.');
      }
    }

    String formatSide(List<_EquationTerm> side, int offset) {
      return List.generate(side.length, (i) {
        final coefficient = reducedCoefficients[offset + i];
        final formula = side[i].formula;
        return (coefficient == 1 ? '' : coefficient.toString()) + formula;
      }).join(' + ');
    }

    return formatSide(left, 0) + ' → ' + formatSide(right, left.length);
  }
}
