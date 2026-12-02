import 'package:flutter/material.dart';

import '../chemistry/formula_analyzer.dart';
import '../core/chem_language.dart';
import '../data/chemical_catalog.dart' show elementEnglishNames;
import '../widgets/chemical_picker.dart';

class FormulaExplorerScreen extends StatefulWidget {
  const FormulaExplorerScreen({super.key});

  @override
  State<FormulaExplorerScreen> createState() => _FormulaExplorerScreenState();
}

class _FormulaExplorerScreenState extends State<FormulaExplorerScreen> {
  late final TextEditingController _formulaController;
  ChemicalFormulaAnalysis? _analysis;
  String? _error;

  bool get _english => isEnglish(context);

  @override
  void initState() {
    super.initState();
    _formulaController = TextEditingController(text: 'Ca(OH)2');
    try {
      _analysis = FormulaAnalyzer.analyze(_formulaController.text);
    } on FormatException {
      _analysis = null;
    }
  }

  @override
  void dispose() {
    _formulaController.dispose();
    super.dispose();
  }

  void _analyse() {
    try {
      final result = FormulaAnalyzer.analyze(_formulaController.text);
      setState(() {
        _analysis = result;
        _error = null;
        _formulaController.text = result.normalizedFormula;
      });
    } on FormatException {
      setState(() {
        _analysis = null;
        _error = _english
            ? 'The formula could not be read. Check element symbols, numbers and parentheses.'
            : 'Não foi possível interpretar a fórmula. Verifica os símbolos, números e parênteses.';
      });
    } catch (_) {
      setState(() {
        _analysis = null;
        _error = _english
            ? 'An unexpected error occurred while analysing the formula.'
            : 'Ocorreu um erro inesperado ao analisar a fórmula.';
      });
    }
  }

  Future<void> _chooseFromCatalog() async {
    final item = await ChemicalPicker.show(
      context,
      title: _english ? 'Choose an element or compound' : 'Escolher elemento ou composto',
    );
    if (!mounted || item == null) return;
    _formulaController.text = item.formula;
    _analyse();
  }

  void _useExample(String formula) {
    _formulaController.text = formula;
    _analyse();
  }

  String _elementName(FormulaElementAnalysis element) {
    if (!_english) return element.namePt;
    return elementEnglishNames[element.symbol] ?? element.symbol;
  }

  @override
  Widget build(BuildContext context) {
    final english = _english;
    final analysis = _analysis;
    return Scaffold(
      appBar: AppBar(
        title: Text(english ? 'Formula explorer' : 'Explorador de fórmulas'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF087BFF), Color(0xFF342079), Color(0xFF091A3A)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.functions, color: Colors.white, size: 30),
                const SizedBox(height: 10),
                Text(
                  english ? 'Understand what a formula contains.' : 'Compreende o que existe numa fórmula.',
                  style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 7),
                Text(
                  english
                      ? 'Enter a formula to count atoms, calculate molar mass and inspect each element’s mass contribution.'
                      : 'Introduz uma fórmula para contar átomos, calcular a massa molar e analisar a contribuição de cada elemento.',
                  style: const TextStyle(color: Colors.white70, height: 1.45),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            english ? 'Chemical formula' : 'Fórmula química',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          TextField(
            key: const ValueKey('formula-explorer-input'),
            controller: _formulaController,
            textCapitalization: TextCapitalization.none,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _analyse(),
            decoration: InputDecoration(
              hintText: english ? 'Example: Ca(OH)2' : 'Exemplo: Ca(OH)2',
              prefixIcon: const Icon(Icons.science_outlined),
              suffixIcon: IconButton(
                tooltip: english ? 'Choose from catalogue' : 'Escolher no catálogo',
                onPressed: _chooseFromCatalog,
                icon: const Icon(Icons.search),
              ),
            ),
          ),
          const SizedBox(height: 9),
          FilledButton.icon(
            onPressed: _analyse,
            icon: const Icon(Icons.calculate_outlined),
            label: Text(english ? 'Analyse formula' : 'Analisar fórmula'),
          ),
          const SizedBox(height: 10),
          Text(
            english ? 'Try an example' : 'Experimenta um exemplo',
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 7),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: ['H2O', 'H2SO4', 'Ca(OH)2', 'Al2(SO4)3', 'C6H12O6']
                .map((formula) => ActionChip(
                      label: Text(formula),
                      onPressed: () => _useExample(formula),
                    ))
                .toList(),
          ),
          if (_error != null) ...[
            const SizedBox(height: 14),
            Card(
              child: ListTile(
                leading: const Icon(Icons.error_outline, color: Colors.orange),
                title: Text(_error!),
              ),
            ),
          ],
          if (analysis != null) ...[
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(17),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      english ? 'Formula analysed' : 'Fórmula analisada',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    SelectableText(
                      _pretty(analysis.normalizedFormula),
                      style: const TextStyle(fontSize: 30, color: Color(0xFF16D9F5), fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 13),
                    Wrap(
                      spacing: 9,
                      runSpacing: 9,
                      children: [
                        _Metric(
                          label: english ? 'Total atoms' : 'Total de átomos',
                          value: analysis.totalAtoms.toString(),
                        ),
                        _Metric(
                          label: english ? 'Elements' : 'Elementos',
                          value: analysis.elements.length.toString(),
                        ),
                        _Metric(
                          label: english ? 'Molar mass' : 'Massa molar',
                          value: analysis.molarMass.toStringAsFixed(3) + ' g/mol',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              english ? 'Atom count and mass contribution' : 'Contagem de átomos e contribuição em massa',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
            ),
            Card(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 13, 14, 9),
                    child: Row(
                      children: [
                        Expanded(flex: 4, child: Text(english ? 'ELEMENT' : 'ELEMENTO', style: _headerStyle)),
                        Expanded(child: Text(english ? 'ATOMS' : 'ÁTOMOS', textAlign: TextAlign.end, style: _headerStyle)),
                        Expanded(flex: 2, child: Text(english ? 'MASS %' : 'MASSA %', textAlign: TextAlign.end, style: _headerStyle)),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  ...analysis.elements.map((element) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(element.symbol + ' • ' + _elementName(element),
                                      style: const TextStyle(fontWeight: FontWeight.w800)),
                                  Text(
                                    element.atomCount.toString() + ' × ' +
                                        element.atomicMass.toStringAsFixed(3) + ' = ' +
                                        element.massContribution.toStringAsFixed(3) + ' u',
                                    style: TextStyle(fontSize: 11, color: Theme.of(context).colorScheme.onSurfaceVariant),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(child: Text(element.atomCount.toString(), textAlign: TextAlign.end)),
                            Expanded(
                              flex: 2,
                              child: Text(element.massPercent.toStringAsFixed(2) + '%',
                                  textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.w800)),
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      english ? 'How the result is calculated' : 'Como se calcula o resultado',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      english
                          ? '1. Read each element symbol and its subscript. 2. Multiply the atomic mass of each element by its atom count. 3. Add the contributions to obtain the molar mass. 4. Divide each element’s mass contribution by the total and multiply by 100 to obtain its mass percentage.'
                          : '1. Identifica cada símbolo e o respectivo índice. 2. Multiplica a massa atómica de cada elemento pelo número de átomos. 3. Soma as contribuições para obter a massa molar. 4. Divide a contribuição de cada elemento pela massa total e multiplica por 100 para obter a percentagem em massa.',
                      style: const TextStyle(height: 1.5),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      (english ? 'Total atom count: ' : 'Contagem: ') +
                          analysis.atomCounts.entries.map((entry) => entry.key + ' = ' + entry.value.toString()).join('  •  '),
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline, color: Colors.orange),
              title: Text(english ? 'Formula support and limits' : 'Fórmulas suportadas e limites'),
              subtitle: Text(
                english
                    ? 'Supports element symbols, numeric subscripts and parentheses, including nested groups. Hydrates, explicit ionic charges and isotope notation are not supported in this formula analyser.'
                    : 'Suporta símbolos dos elementos, índices numéricos e parênteses, incluindo grupos aninhados. Hidratos, cargas iónicas explícitas e notação isotópica não são suportados neste analisador.',
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            english
                ? 'Atomic masses are standard or representative values. For some radioactive elements, the displayed value is an approximate mass number.'
                : 'As massas atómicas são valores padrão ou representativos. Para alguns elementos radioactivos, o valor apresentado é um número de massa aproximado.',
            style: TextStyle(fontSize: 11, height: 1.4, color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  static const TextStyle _headerStyle = TextStyle(fontSize: 9, letterSpacing: 1, fontWeight: FontWeight.w900);

  String _pretty(String formula) => formula.replaceAllMapped(
        RegExp(r'([A-Za-z\)])([0-9]+)'),
        (match) => match.group(1)! + match.group(2)!.split('').map(_subscript).join(),
      );

  String _subscript(String value) {
    const digits = {'0':'₀','1':'₁','2':'₂','3':'₃','4':'₄','5':'₅','6':'₆','7':'₇','8':'₈','9':'₉'};
    return digits[value] ?? value;
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;
  const _Metric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Container(
        constraints: const BoxConstraints(minWidth: 90),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Theme.of(context).colorScheme.primary.withValues(alpha: .09),
          border: Border.all(color: Theme.of(context).colorScheme.primary.withValues(alpha: .2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 10, color: Theme.of(context).colorScheme.onSurfaceVariant)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w900)),
          ],
        ),
      );
}
