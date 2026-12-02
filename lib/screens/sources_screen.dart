import 'package:flutter/material.dart';

import '../core/chem_language.dart';

class SourcesScreen extends StatelessWidget {
  const SourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final english = isEnglish(context);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(english ? 'Sources and scientific review' : 'Fontes e revisão científica')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(19),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF087BFF), Color(0xFF30206F), Color(0xFF091A3A)],
              ),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.fact_check_outlined, color: Colors.white, size: 30),
              const SizedBox(height: 12),
              Text(
                english ? 'Learning should be traceable.' : 'A aprendizagem deve ter fontes claras.',
                style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 8),
              Text(
                english
                  ? 'ChemMaster uses school materials and scientific references. Reaction examples are curated, checked for atom conservation and presented with their limitations.'
                  : 'O ChemMaster usa materiais escolares e referências científicas. Os exemplos de reacções são seleccionados, verificados quanto à conservação dos átomos e apresentados com os seus limites.',
                style: const TextStyle(color: Colors.white70, height: 1.45),
              ),
            ]),
          ),
          const SizedBox(height: 18),
          Text(english ? 'SCHOOL MATERIALS' : 'MANUAIS ESCOLARES',
            style: TextStyle(fontSize: 11, letterSpacing: 1.4, fontWeight: FontWeight.w900, color: scheme.primary)),
          const SizedBox(height: 8),
          _SourceCard(
            icon: Icons.menu_book_outlined,
            title: english
              ? 'Chemistry • 9th Grade — My Activity Workbook'
              : 'Química • 9.ª Classe — O meu caderno de actividades',
            subtitle: english
              ? 'Republic of Mozambique • Ministry of Education and Human Development • National Directorate of Secondary Education.'
              : 'República de Moçambique • Ministério da Educação e Desenvolvimento Humano • Direcção Nacional de Ensino Secundário.',
            body: english
              ? 'Used to structure the six study units: inorganic compounds; atomic structure and the periodic table; chemical bonding; chlorine and Group 17; sulfur and Group 16; nitrogen and Group 15. Includes exercises on isotopes, electronic distribution, nomenclature, redox and reactions.'
              : 'Usado para estruturar as seis unidades: compostos inorgânicos; estrutura atómica e tabela periódica; ligação química; cloro e grupo 17; enxofre e grupo 16; nitrogénio e grupo 15. Inclui exercícios sobre isótopos, distribuição electrónica, nomenclatura, redox e reacções.',
          ),
          _SourceCard(
            icon: Icons.menu_book_outlined,
            title: english
              ? 'Saber Química • 10th Grade — Pearson'
              : 'Saber Química • 10.ª Classe — Pearson',
            subtitle: english ? 'Ana Paula Camuendo and Estevão Cocho.' : 'Ana Paula Camuendo e Estevão Cocho.',
            body: english
              ? 'Used to expand carbon and Group 14, organic chemistry, formula types, carbon chains, hydrocarbons, alcohols, phenols, aldehydes, ketones, carboxylic acids, esters, glycerides, soaps and detergents.'
              : 'Usado para ampliar carbono e grupo 14, química orgânica, tipos de fórmulas, cadeias carbónicas, hidrocarbonetos, álcoois, fenóis, aldeídos, cetonas, ácidos carboxílicos, ésteres, glicéridos, sabões e detergentes.',
          ),
          const SizedBox(height: 12),
          Text(english ? 'SCIENTIFIC REFERENCES' : 'REFERÊNCIAS CIENTÍFICAS',
            style: TextStyle(fontSize: 11, letterSpacing: 1.4, fontWeight: FontWeight.w900, color: scheme.primary)),
          const SizedBox(height: 8),
          _SourceCard(
            icon: Icons.science_outlined,
            title: 'IUPAC Gold Book',
            subtitle: english ? 'International Union of Pure and Applied Chemistry.' : 'União Internacional de Química Pura e Aplicada.',
            body: english
              ? 'Terminology for isotopes, atomic number and mass number. Isotopes have the same atomic number but different mass numbers.'
              : 'Terminologia para isótopos, número atómico e número de massa. Os isótopos têm o mesmo número atómico, mas diferentes números de massa.',
            url: 'goldbook.iupac.org',
          ),
          _SourceCard(
            icon: Icons.bar_chart_outlined,
            title: 'CIAAW • Isotopic Compositions 2024',
            subtitle: english ? 'Commission on Isotopic Abundances and Atomic Weights.' : 'Comissão de Abundâncias Isotópicas e Pesos Atómicos.',
            body: english
              ? 'Reference intervals for the natural isotopic composition of elements. Natural samples can vary; abundance ranges are not universal constants for every sample.'
              : 'Intervalos de referência para a composição isotópica natural dos elementos. As amostras naturais podem variar; os intervalos de abundância não são constantes universais para todas as amostras.',
            url: 'ciaaw.org/isotopic-abundances.htm',
          ),
          _SourceCard(
            icon: Icons.school_outlined,
            title: 'OpenStax • Chemistry',
            subtitle: english ? 'Open educational textbook and chemistry concepts.' : 'Manual educativo aberto e conceitos de Química.',
            body: english
              ? 'Used as a cross-check for chemical formulas, stoichiometry, reaction types and the law of conservation of atoms.'
              : 'Usado como verificação complementar de fórmulas químicas, estequiometria, tipos de reacções e lei da conservação dos átomos.',
            url: 'openstax.org/details/books/chemistry-2e',
          ),
          _SourceCard(
            icon: Icons.science_outlined,
            title: 'PhET • Balancing Chemical Equations',
            subtitle: english ? 'University of Colorado Boulder.' : 'Universidade do Colorado Boulder.',
            body: english
              ? 'Interactive learning model for balancing equations and visualising conservation at the particulate level.'
              : 'Modelo interactivo de aprendizagem para equilibrar equações e visualizar a conservação ao nível das partículas.',
            url: 'phet.colorado.edu',
          ),
          _SourceCard(
            icon: Icons.menu_book_outlined,
            title: 'RSC Education • Chemical formulas and equations',
            subtitle: english ? 'Royal Society of Chemistry.' : 'Royal Society of Chemistry.',
            body: english
              ? 'Teaching guidance for reading formulas, balancing equations and distinguishing coefficients from subscripts.'
              : 'Orientações pedagógicas para leitura de fórmulas, balanceamento de equações e distinção entre coeficientes e índices.',
            url: 'edu.rsc.org',
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.verified_user_outlined, color: Colors.green),
                  const SizedBox(width: 8),
                  Text(english ? 'How content is handled' : 'Como o conteúdo é tratado',
                    style: const TextStyle(fontWeight: FontWeight.w900)),
                ]),
                const SizedBox(height: 8),
                Text(
                  english
                    ? 'Lessons are rewritten as explanations and activities; this app does not reproduce complete textbook pages. Reaction prediction is a curated teaching library, not a universal chemistry engine. Conditions such as concentration, temperature, pressure, solvent and catalysts can change reaction outcomes. Unknown combinations are not assigned invented products.'
                    : 'As lições são reescritas como explicações e actividades; o aplicativo não reproduz páginas completas dos manuais. A previsão de reacções é uma biblioteca didáctica seleccionada, não um motor universal de Química. Condições como concentração, temperatura, pressão, solvente e catalisadores podem alterar os produtos. Combinações desconhecidas não recebem produtos inventados.',
                  style: const TextStyle(height: 1.5),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _SourceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String body;
  final String? url;

  const _SourceCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.body,
    this.url,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(icon, color: scheme.primary),
            const SizedBox(width: 9),
            Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w900))),
          ]),
          const SizedBox(height: 6),
          Text(subtitle, style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant)),
          const SizedBox(height: 8),
          Text(body, style: const TextStyle(height: 1.45)),
          if (url != null) ...[
            const SizedBox(height: 7),
            Text(url!, style: TextStyle(fontSize: 11, color: scheme.primary, fontWeight: FontWeight.w800)),
          ],
        ]),
      ),
    );
  }
}
