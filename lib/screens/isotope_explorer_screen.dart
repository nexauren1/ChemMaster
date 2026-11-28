import 'package:flutter/material.dart';

import '../chemistry/isotope_calculator.dart';
import '../core/chem_language.dart';
import '../data/chemical_catalog.dart';
import '../data/periodic_elements.dart';
import '../widgets/chemical_picker.dart';

class IsotopeExplorerScreen extends StatefulWidget {
  const IsotopeExplorerScreen({super.key});

  @override
  State<IsotopeExplorerScreen> createState() => _IsotopeExplorerScreenState();
}

class _IsotopeExplorerScreenState extends State<IsotopeExplorerScreen> {
  ChemicalElement _element = periodicElements[5];
  late final TextEditingController _massNumber;
  bool _calculateAFromNeutrons = false;
  bool get _english => isEnglish(context);

  @override
  void initState() {
    super.initState();
    _massNumber = TextEditingController(text: '12');
  }

  @override
  void dispose() {
    _massNumber.dispose();
    super.dispose();
  }

  int _suggestedMass(ChemicalElement element) {
    final records = isotopeCatalog[element.symbol];
    if (records != null && records.isNotEmpty) return records.first.massNumber;
    final value = element.atomicMass.round();
    return value < element.number ? element.number : value;
  }

  void _switchCalculationMode(bool calculateAFromNeutrons) {
    final entered = int.tryParse(_massNumber.text.trim()) ?? _suggestedMass(_element);
    final massNumber = _calculateAFromNeutrons ? _element.number + entered : entered;
    setState(() {
      _calculateAFromNeutrons = calculateAFromNeutrons;
      _massNumber.text = calculateAFromNeutrons
          ? (massNumber - _element.number).toString()
          : massNumber.toString();
    });
  }

  Future<void> _pickElement() async {
    final item = await ChemicalPicker.show(
      context,
      mode: ChemicalPickerMode.elementsOnly,
      title: _english ? 'Choose an element' : 'Escolher elemento',
    );
    if (!mounted || item == null) return;
    final next = periodicElements.firstWhere((e) => e.symbol == item.elementSymbol);
    setState(() {
      _element = next;
      final suggestedMass = _suggestedMass(next);
      _massNumber.text = _calculateAFromNeutrons
          ? (suggestedMass - next.number).toString()
          : suggestedMass.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final entered = int.tryParse(_massNumber.text.trim());
    final massNumber = entered == null
        ? null
        : (_calculateAFromNeutrons ? _element.number + entered : entered);
    IsotopeResult? result;
    String? error;
    if (entered == null || entered < 0 || massNumber == null || massNumber < _element.number) {
      error = _calculateAFromNeutrons
          ? (_english ? 'N must be a whole number equal to or greater than zero.'
              : 'N deve ser um número inteiro igual ou superior a zero.')
          : (_english ? 'A must be a whole number equal to or greater than Z.'
              : 'A deve ser um número inteiro igual ou superior a Z.');
    } else {
      result = IsotopeResult.calculate(atomicNumber: _element.number, massNumber: massNumber);
    }
    final records = isotopeCatalog[_element.symbol] ?? const <IsotopeRecord>[];
    final elementName = _english
        ? (elementEnglishNames[_element.symbol] ?? _element.name)
        : _element.name;

    return Scaffold(
      appBar: AppBar(title: Text(_english ? 'Isotope explorer' : 'Explorador de isótopos')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [scheme.primary, const Color(0xFF30206F), const Color(0xFF091A3B)],
              ),
              boxShadow: [BoxShadow(color: scheme.primary.withValues(alpha: .22), blurRadius: 22, offset: const Offset(0, 9))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  const Icon(Icons.hub_outlined, color: Colors.white, size: 28),
                  const SizedBox(width: 10),
                  Text(_english ? 'NUCLEAR LAB' : 'LABORATÓRIO NUCLEAR',
                    style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                ]),
                const SizedBox(height: 14),
                Text(_english ? 'Meet the isotopes of an element.' : 'Descobre os isótopos de cada elemento.',
                  style: const TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w900, height: 1.15)),
                const SizedBox(height: 8),
                Text(
                  _english
                    ? 'Keep the proton count fixed. Change the neutron count and see how the mass number changes.'
                    : 'Mantém o número de protões. Altera os neutrões e observa como muda o número de massa.',
                  style: const TextStyle(color: Colors.white70, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_english ? '1 • Select an element' : '1 • Escolhe um elemento',
                    style: const TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 10),
                  InkWell(
                    onTap: _pickElement,
                    borderRadius: BorderRadius.circular(17),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: scheme.primary.withValues(alpha: .08),
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: scheme.primary.withValues(alpha: .26)),
                      ),
                      child: Row(children: [
                        Container(
                          width: 58, height: 58,
                          decoration: BoxDecoration(
                            color: scheme.primary.withValues(alpha: .14),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          alignment: Alignment.center,
                          child: Text(_element.symbol,
                            style: TextStyle(fontSize: 23, color: scheme.primary, fontWeight: FontWeight.w900)),
                        ),
                        const SizedBox(width: 13),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(elementName, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                          Text(_english ? 'Atomic number Z = ' + _element.number.toString()
                              : 'Número atómico Z = ' + _element.number.toString(),
                            style: TextStyle(color: scheme.onSurfaceVariant)),
                        ])),
                        Icon(Icons.expand_more, color: scheme.primary),
                      ]),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(_english ? '2 • Choose the value you know' : '2 • Escolhe o valor que conheces',
                    style: const TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  SegmentedButton<bool>(
                    segments: [
                      ButtonSegment(
                        value: false,
                        icon: const Icon(Icons.calculate_outlined),
                        label: Text(_english ? 'I know A' : 'Sei A'),
                      ),
                      ButtonSegment(
                        value: true,
                        icon: const Icon(Icons.add_circle_outline),
                        label: Text(_english ? 'I know N' : 'Sei N'),
                      ),
                    ],
                    selected: {_calculateAFromNeutrons},
                    onSelectionChanged: (values) => _switchCalculationMode(values.first),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _massNumber,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: _calculateAFromNeutrons
                          ? (_english ? 'Neutron number N' : 'Número de neutrões N')
                          : (_english ? 'Mass number A' : 'Número de massa A'),
                      helperText: _calculateAFromNeutrons
                          ? (_english ? 'A = Z + N; enter N to calculate A.'
                              : 'A = Z + N; indica N para calcular A.')
                          : (_english ? 'N = A − Z; enter A to calculate N.'
                              : 'N = A − Z; indica A para calcular N.'),
                      prefixIcon: const Icon(Icons.numbers),
                      suffixIcon: IconButton(
                        tooltip: _english ? 'Use a common isotope' : 'Usar um isótopo comum',
                        onPressed: () => setState(() {
                          final mass = _suggestedMass(_element);
                          _massNumber.text = _calculateAFromNeutrons
                              ? (mass - _element.number).toString()
                              : mass.toString();
                        }),
                        icon: const Icon(Icons.restart_alt),
                      ),
                    ),
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 8),
                    Text(error, style: const TextStyle(color: Colors.orange)),
                  ],
                ],
              ),
            ),
          ),
          if (result != null) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: scheme.surfaceContainerHighest.withValues(alpha: .72),
                border: Border.all(color: scheme.primary.withValues(alpha: .25)),
              ),
              child: Column(
                children: [
                  Text(_english ? 'YOUR ISOTOPE' : 'O TEU ISÓTOPO',
                    style: TextStyle(fontSize: 10, letterSpacing: 1.4, fontWeight: FontWeight.w900, color: scheme.primary)),
                  const SizedBox(height: 8),
                  Text(result.notation(_element.symbol),
                    style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w900)),
                  Text(_english ? 'Nuclide notation • mass number above, atomic number below'
                      : 'Notação nuclear • número de massa em cima, número atómico em baixo',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: scheme.onSurfaceVariant, fontWeight: FontWeight.w600, fontSize: 11)),
                  const SizedBox(height: 16),
                  Row(children: [
                    Expanded(child: _ParticleCard(label: _english ? 'PROTONS' : 'PROTÕES', value: result.atomicNumber, symbol: 'p⁺', color: scheme.primary)),
                    const SizedBox(width: 8),
                    Expanded(child: _ParticleCard(label: _english ? 'NEUTRONS' : 'NEUTRÕES', value: result.neutrons, symbol: 'n⁰', color: const Color(0xFF16A58B))),
                    const SizedBox(width: 8),
                    Expanded(child: _ParticleCard(label: _english ? 'ELECTRONS' : 'ELECTRÕES', value: result.electrons, symbol: 'e⁻', color: const Color(0xFF8B62DC))),
                  ]),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(color: scheme.surface, borderRadius: BorderRadius.circular(14)),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(_english ? 'The calculation' : 'O cálculo',
                        style: const TextStyle(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 6),
                      Text('A = Z + N  →  ${result.massNumber} = ${result.atomicNumber} + ${result.neutrons}',
                        style: TextStyle(fontSize: 16, color: scheme.primary, fontWeight: FontWeight.w900)),
                      Text(_english
                        ? 'N = A − Z = ${result.massNumber} − ${result.atomicNumber} = ${result.neutrons}'
                        : 'N = A − Z = ${result.massNumber} − ${result.atomicNumber} = ${result.neutrons}'),
                    ]),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 18),
          Row(children: [
            Expanded(child: Text(_english ? 'Known isotopes of ' + elementName : 'Isótopos conhecidos de ' + elementName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900))),
            Text(records.length.toString(), style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w900)),
          ]),
          const SizedBox(height: 9),
          if (records.isEmpty)
            Card(child: Padding(
              padding: const EdgeInsets.all(15),
              child: Text(_english
                ? 'This release includes examples for selected common elements. For another element, enter A or N above and the app will calculate the other value.'
                : 'Esta versão inclui exemplos de alguns elementos comuns. Para outro elemento, indica A ou N acima e o aplicativo calcula o outro valor.'),
            ))
          else
            ...records.map((record) => Card(
              child: ListTile(
                onTap: () => setState(() => _massNumber.text = _calculateAFromNeutrons
                    ? (record.massNumber - _element.number).toString()
                    : record.massNumber.toString()),
                leading: CircleAvatar(
                  backgroundColor: record.isStable ? const Color(0xFF168B71).withValues(alpha: .14) : Colors.orange.withValues(alpha: .16),
                  child: Text(record.massNumber.toString(), style: TextStyle(fontWeight: FontWeight.w900,
                    color: record.isStable ? const Color(0xFF168B71) : Colors.orange)),
                ),
                title: Text('${_element.symbol}-${record.massNumber} • ${record.isStable ? (_english ? 'Stable' : 'Estável') : (_english ? 'Radioactive' : 'Radioactivo')}',
                  style: const TextStyle(fontWeight: FontWeight.w900)),
                subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(_english ? record.noteEn : record.notePt),
                  if (record.abundancePt != null)
                    Text((_english ? 'Natural abundance (range): ' + (record.abundanceEn ?? '') : 'Abundância natural (intervalo): ' + record.abundancePt!),
                      style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant)),
                ]),
                trailing: const Icon(Icons.add_circle_outline),
              ),
            )),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(Icons.lightbulb_outline, color: Colors.amber.shade700),
                  const SizedBox(width: 8),
                  Text(_english ? 'What is an isotope?' : 'O que é um isótopo?',
                    style: const TextStyle(fontWeight: FontWeight.w900)),
                ]),
                const SizedBox(height: 8),
                Text(_english
                  ? 'Isotopes are atoms of the same element with the same number of protons (the same Z) but different numbers of neutrons. They therefore have different mass numbers A. The element does not change because its proton number stays the same.'
                  : 'Isótopos são átomos do mesmo elemento que têm o mesmo número de protões (o mesmo Z), mas diferentes números de neutrões. Por isso, têm números de massa A diferentes. O elemento não muda porque o número de protões permanece igual.',
                  style: const TextStyle(height: 1.5)),
                const SizedBox(height: 12),
                Text(_english ? 'Remember' : 'Não confundas',
                  style: const TextStyle(fontWeight: FontWeight.w900)),
                Text(_english
                  ? 'Mass number A is a whole-number count of protons and neutrons. The atomic mass shown on the periodic table is usually a weighted average of naturally occurring isotopes and is not the same as A.'
                  : 'O número de massa A é a contagem inteira de protões e neutrões. A massa atómica apresentada na tabela periódica é normalmente uma média ponderada dos isótopos naturais e não é o mesmo que A.',
                  style: const TextStyle(height: 1.5)),
              ]),
            ),
          ),
          const SizedBox(height: 10),
          Text(_english
            ? 'Abundance intervals are based on CIAAW 2024 representative isotopic-composition ranges. Natural samples can vary.'
            : 'Os intervalos de abundância baseiam-se nos valores representativos da composição isotópica CIAAW 2024. As amostras naturais podem variar.',
            style: TextStyle(fontSize: 10, color: scheme.onSurfaceVariant)),
          Text('Source: CIAAW • Isotopic Compositions 2024',
            style: TextStyle(fontSize: 10, color: scheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _ParticleCard extends StatelessWidget {
  final String label;
  final String symbol;
  final int value;
  final Color color;
  const _ParticleCard({required this.label, required this.value, required this.symbol, required this.color});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 12),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .10),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: color.withValues(alpha: .26)),
    ),
    child: Column(children: [
      Text(symbol, style: TextStyle(fontSize: 20, color: color, fontWeight: FontWeight.w900)),
      const SizedBox(height: 4),
      Text(value.toString(), style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
      Text(label, style: const TextStyle(fontSize: 8, fontWeight: FontWeight.w900), textAlign: TextAlign.center),
    ]),
  );
}
