import 'package:flutter/material.dart';

import '../core/chem_language.dart';
import 'formula_explorer_screen.dart';
import 'reaction_workbench.dart';
import 'advanced_chemistry_screens.dart';
import 'isotope_explorer_screen.dart';

class TeacherToolkitScreen extends StatelessWidget {
  const TeacherToolkitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final english = isEnglish(context);
    final scheme = Theme.of(context).colorScheme;
    final lessonSteps = english
        ? const [
            ('5 min', 'Activate prior knowledge', 'Begin with a question, a familiar example or a prediction.'),
            ('10 min', 'Explain one central idea', 'Use a diagram, formula, periodic-table entry or short worked example.'),
            ('15 min', 'Explore together', 'Demonstrate a reaction or calculation and ask learners to predict each step.'),
            ('15 min', 'Guided practice', 'Let learners solve a related problem and explain their reasoning.'),
            ('5 min', 'Check understanding', 'Use one exit question and address the most common misconception.'),
          ]
        : const [
            ('5 min', 'Activar conhecimentos prévios', 'Começa com uma pergunta, um exemplo familiar ou uma previsão.'),
            ('10 min', 'Explicar uma ideia central', 'Usa um esquema, uma fórmula, a tabela periódica ou um exemplo resolvido.'),
            ('15 min', 'Explorar em conjunto', 'Demonstra uma reacção ou cálculo e pede aos alunos que antecipem cada passo.'),
            ('15 min', 'Prática orientada', 'Pede aos alunos que resolvam um problema relacionado e expliquem o raciocínio.'),
            ('5 min', 'Verificar a compreensão', 'Usa uma pergunta de saída e esclarece a dificuldade mais comum.'),
          ];

    final tools = [
      _TeacherTool(
        title: english ? 'Formula explorer' : 'Explorador de fórmulas',
        description: english ? 'Show atom counts, molar mass and mass composition.' : 'Mostra a contagem de átomos, massa molar e composição em massa.',
        icon: Icons.functions,
        page: const FormulaExplorerScreen(),
      ),
      _TeacherTool(
        title: english ? 'Equation builder' : 'Construtor de equações',
        description: english ? 'Demonstrate coefficients and conservation of atoms.' : 'Demonstra coeficientes e conservação dos átomos.',
        icon: Icons.balance,
        page: const EquationBuilderScreen(),
      ),
      _TeacherTool(
        title: english ? 'Reaction discovery' : 'Descoberta de reacções',
        description: english ? 'Explore selected reactions with explanations and limitations.' : 'Explora reacções seleccionadas com explicações e limitações.',
        icon: Icons.science_outlined,
        page: const ProductDiscoveryScreen(),
      ),
      _TeacherTool(
        title: english ? 'Atomic structure' : 'Estrutura atómica',
        description: english ? 'Calculate protons, neutrons and electrons for an isotope.' : 'Calcula protões, neutrões e electrões de um isótopo.',
        icon: Icons.hub_outlined,
        page: const AtomicStructureScreen(),
      ),
      _TeacherTool(
        title: english ? 'Electron configuration' : 'Configuração electrónica',
        description: english ? 'Explore orbitals and shell distribution.' : 'Explora orbitais e distribuição por camadas.',
        icon: Icons.electric_bolt,
        page: const ElectronDistributionScreen(),
      ),
      _TeacherTool(
        title: english ? 'Isotope explorer' : 'Explorador de isótopos',
        description: english ? 'Compare isotope notation and calculate A, Z and N.' : 'Compara a notação isotópica e calcula A, Z e N.',
        icon: Icons.bubble_chart_outlined,
        page: const IsotopeExplorerScreen(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(english ? 'Teacher toolkit' : 'Ferramentas para professores'),
      ),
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
                colors: [Color(0xFF087BFF), Color(0xFF342079), Color(0xFF091A3A)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.cast_for_education, color: Colors.white, size: 31),
                const SizedBox(height: 11),
                Text(
                  english ? 'Teach concepts, not just answers.' : 'Ensina conceitos, não apenas respostas.',
                  style: const TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 8),
                Text(
                  english
                      ? 'Use the chemistry tools as classroom demonstrations, guided practice and discussion prompts. Adapt every activity to your learners and local curriculum.'
                      : 'Usa as ferramentas como demonstrações, prática orientada e pontos de partida para discussão. Adapta cada actividade aos alunos e ao currículo local.',
                  style: const TextStyle(color: Colors.white70, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            english ? 'A sample 50-minute lesson' : 'Exemplo de aula de 50 minutos',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Text(
            english ? 'A flexible template, not a fixed teaching standard.' : 'Uma estrutura flexível, não uma norma obrigatória de ensino.',
            style: TextStyle(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 9),
          ...lessonSteps.map((step) => Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: scheme.primary.withValues(alpha: .12),
                    child: Text(step.$1, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: scheme.primary)),
                  ),
                  title: Text(step.$2, style: const TextStyle(fontWeight: FontWeight.w800)),
                  subtitle: Text(step.$3),
                ),
              )),
          const SizedBox(height: 15),
          Text(
            english ? 'Classroom tools' : 'Ferramentas para a aula',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 5),
          ...tools.map((tool) => Card(
                child: ListTile(
                  leading: Icon(tool.icon, color: scheme.primary, size: 27),
                  title: Text(tool.title, style: const TextStyle(fontWeight: FontWeight.w800)),
                  subtitle: Text(tool.description),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => tool.page),
                  ),
                ),
              )),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    english ? 'Questions that reveal understanding' : 'Perguntas que revelam compreensão',
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 9),
                  ...(english
                          ? const [
                              'Why must an equation have the same number of each atom on both sides?',
                              'Why can coefficients change while formula subscripts must stay fixed?',
                              'What information does the atomic number provide?',
                              'How does changing the amount of solute affect concentration?',
                              'Which reaction conditions could change the products formed?',
                            ]
                          : const [
                              'Por que razão uma equação deve ter o mesmo número de cada átomo nos dois lados?',
                              'Por que podemos alterar coeficientes, mas não os índices das fórmulas?',
                              'Que informação fornece o número atómico?',
                              'Como muda a concentração quando alteramos a quantidade de soluto?',
                              'Que condições de reacção podem alterar os produtos formados?',
                            ])
                      .map((question) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.help_outline, size: 18, color: scheme.primary),
                                const SizedBox(width: 8),
                                Expanded(child: Text(question, style: const TextStyle(height: 1.4))),
                              ],
                            ),
                          )),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: scheme.tertiaryContainer.withValues(alpha: .28),
            child: ListTile(
              leading: const Icon(Icons.fact_check_outlined),
              title: Text(english ? 'Teaching and scientific review' : 'Revisão pedagógica e científica'),
              subtitle: Text(
                english
                    ? 'ChemMaster is a teaching companion, not a certified curriculum or a replacement for professional judgement. Reaction discovery is a curated learning library, not a universal prediction engine. Review content and safety guidance before classroom use.'
                    : 'O ChemMaster é um recurso complementar, não um currículo certificado nem substituto do julgamento profissional. A descoberta de reacções é uma biblioteca didáctica seleccionada, não um motor universal de previsão. Revê os conteúdos e as orientações de segurança antes de os usar na aula.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TeacherTool {
  final String title;
  final String description;
  final IconData icon;
  final Widget page;

  const _TeacherTool({
    required this.title,
    required this.description,
    required this.icon,
    required this.page,
  });
}
