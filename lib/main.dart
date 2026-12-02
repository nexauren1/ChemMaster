import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/chem_language.dart';
import 'widgets/chemical_picker.dart';
import 'screens/reaction_workbench.dart';
import 'screens/glossary_screen.dart';
import 'screens/sources_screen.dart';
import 'screens/advanced_chemistry_screens.dart';
import 'screens/isotope_explorer_screen.dart';
import 'screens/formula_explorer_screen.dart';
import 'screens/teacher_toolkit_screen.dart';
import 'chemistry/formula_parser.dart';
import 'data/curriculum.dart';
import 'data/chemical_catalog.dart';
import 'data/periodic_elements.dart';
import 'data/quiz_bank.dart';
import 'data/curriculum_localization.dart';
import 'data/quiz_bank_localization.dart';
import 'services/progress_store.dart';

void main() => runApp(const ChemMasterApp());
const navy=Color(0xFF06142F),blue=Color(0xFF087BFF),cyan=Color(0xFF16D9F5),violet=Color(0xFF762BFF);
Route<T> neonRoute<T>(Widget page)=>PageRouteBuilder<T>(
  pageBuilder:(context,animation,secondaryAnimation)=>page,
  transitionDuration:const Duration(milliseconds:280),
  transitionsBuilder:(context,animation,secondaryAnimation,child){
    final curved=CurvedAnimation(parent:animation,curve:Curves.easeOutCubic);
    return FadeTransition(opacity:curved,child:ScaleTransition(
      scale:Tween<double>(begin:.975,end:1).animate(curved),child:child));
  },
);


class ChemMasterApp extends StatefulWidget {
  const ChemMasterApp({super.key});
  @override State<ChemMasterApp> createState()=>_ChemMasterAppState();
}
class _ChemMasterAppState extends State<ChemMasterApp> {
  bool dark=true;
  late String language;

  @override
  void initState() {
    super.initState();
    final deviceLanguage = WidgetsBinding.instance.platformDispatcher.locale.languageCode.toLowerCase();
    language = deviceLanguage == 'pt' ? 'pt' : 'en';
    SharedPreferences.getInstance().then((prefs) {
      final saved = prefs.getString('chemmaster.language');
      if (mounted && (saved == 'pt' || saved == 'en')) {
        setState(() => language = saved!);
      }
    });
  }

  Future<void> changeLanguage(String value) async {
    if (value != 'pt' && value != 'en') return;
    setState(() => language = value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('chemmaster.language', value);
  }

  @override Widget build(BuildContext context)=>MaterialApp(
    locale:Locale(language),
    localizationsDelegates:const [
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales:const [Locale('pt'),Locale('en')],
    debugShowCheckedModeBanner:false,title:'ChemMaster',
    theme:ThemeData(
      useMaterial3:true,
      brightness:dark?Brightness.dark:Brightness.light,
      colorScheme:ColorScheme.fromSeed(seedColor:blue,brightness:dark?Brightness.dark:Brightness.light,primary:blue,secondary:cyan,tertiary:violet,surface:dark?const Color(0xFF0B1D43):Colors.white),
      scaffoldBackgroundColor:dark?navy:const Color(0xFFF3F7FF),
      appBarTheme:AppBarTheme(backgroundColor:dark?navy:const Color(0xFFF3F7FF),foregroundColor:dark?Colors.white:const Color(0xFF071A3A),elevation:0,centerTitle:false),
      cardTheme:CardThemeData(color:dark?const Color(0xFF0D2452):Colors.white,elevation:dark?5:2,shadowColor:blue.withValues(alpha:.22),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(20),side:BorderSide(color:dark?cyan.withValues(alpha:.22):blue.withValues(alpha:.10))),margin:const EdgeInsets.symmetric(vertical:7)),
      inputDecorationTheme:InputDecorationTheme(filled:true,fillColor:dark?const Color(0xFF102B5D):const Color(0xFFF0F5FF),border:OutlineInputBorder(borderRadius:BorderRadius.circular(15)),enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(15),borderSide:BorderSide(color:dark?cyan.withValues(alpha:.22):blue.withValues(alpha:.16))),focusedBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(15),borderSide:const BorderSide(color:cyan,width:1.7)),contentPadding:const EdgeInsets.symmetric(horizontal:16,vertical:15)),
      filledButtonTheme:FilledButtonThemeData(style:FilledButton.styleFrom(backgroundColor:blue,foregroundColor:Colors.white,minimumSize:const Size.fromHeight(52),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(16)),textStyle:const TextStyle(fontWeight:FontWeight.w800))),
      navigationBarTheme:NavigationBarThemeData(backgroundColor:dark?const Color(0xFF071A3A):Colors.white,indicatorColor:cyan.withValues(alpha:.18),labelTextStyle:WidgetStateProperty.all(const TextStyle(fontSize:10,fontWeight:FontWeight.w700))),
      dividerColor:dark?cyan.withValues(alpha:.12):blue.withValues(alpha:.10),
    ),
    home:AppShell(dark:dark,language:language,onTheme:()=>setState(()=>dark=!dark),onLanguage:changeLanguage));
}
class AppShell extends StatefulWidget {
  final bool dark;
  final String language;
  final VoidCallback onTheme;
  final ValueChanged<String> onLanguage;
  const AppShell({
    super.key,
    required this.dark,
    required this.language,
    required this.onTheme,
    required this.onLanguage,
  });
  @override State<AppShell> createState()=>_AppShellState();
}
class _AppShellState extends State<AppShell> {
  int tab=0;
  @override Widget build(BuildContext context)=>Scaffold(
    body:SafeArea(child:IndexedStack(index:tab,children:[
      const HomeScreen(),
      const AcademyScreen(),const ToolsScreen(),const ProgressScreen(),
      SettingsScreen(
        dark:widget.dark,
        language:widget.language,
        onTheme:widget.onTheme,
        onLanguage:widget.onLanguage,
      )])),
    bottomNavigationBar:NavigationBar(
      selectedIndex:tab,
      onDestinationSelected:(v)=>setState(()=>tab=v),
      destinations:[
        NavigationDestination(icon:const Icon(Icons.home_outlined),label:chemText(context,'Início','Home')),
        NavigationDestination(icon:const Icon(Icons.menu_book_outlined),label:chemText(context,'Explorar','Explore')),
        NavigationDestination(icon:const Icon(Icons.science_outlined),label:chemText(context,'Laboratório','Lab')),
        NavigationDestination(icon:const Icon(Icons.insights_outlined),label:chemText(context,'Progresso','Progress')),
        NavigationDestination(icon:const Icon(Icons.more_horiz),label:chemText(context,'Mais','More')),
      ],
    ));
}
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final english = isEnglish(context);
    return ListView(padding:const EdgeInsets.all(18),children:[
      Row(children:[
        const CircleAvatar(radius:25,backgroundColor:blue,child:Icon(Icons.biotech,color:Colors.white,size:30)),
        const SizedBox(width:12),
        Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          const Text('ChemMaster',style:TextStyle(fontSize:25,fontWeight:FontWeight.w900)),
          Text(english?'Learn • Explore • Understand':'Aprender • Explorar • Compreender',style:const TextStyle(color:cyan)),
        ])),
      ]),
      const SizedBox(height:20),
      Container(
        padding:const EdgeInsets.all(22),
        decoration:BoxDecoration(
          borderRadius:BorderRadius.circular(24),
          gradient:const LinearGradient(colors:[Color(0xFF0756C9),Color(0xFF32117D),Color(0xFF091B43)]),
        ),
        child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Text(english?'Chemistry, made clearer.':'Química, com mais clareza.',style:const TextStyle(fontSize:23,fontWeight:FontWeight.bold)),
          const SizedBox(height:8),
          Text(english
            ?'A chemistry learning and problem-solving toolkit for students, teachers and curious minds worldwide.'
            :'Um conjunto de ferramentas para aprender e resolver problemas de Química, destinado a estudantes, professores e curiosos de todo o mundo.'),
          const SizedBox(height:12),
          Row(children:[
            const Icon(Icons.offline_bolt,color:Colors.amber),
            const SizedBox(width:8),
            Text(english?'Core tools work offline':'Ferramentas essenciais funcionam offline'),
          ]),
        ]),
      ),
      const SizedBox(height:20),
      Text(english?'Quick access':'Acesso rápido',style:const TextStyle(fontSize:19,fontWeight:FontWeight.bold)),
      const SizedBox(height:8),
      GridView.count(
        shrinkWrap:true,
        physics:const NeverScrollableScrollPhysics(),
        crossAxisCount:2,
        crossAxisSpacing:10,
        mainAxisSpacing:10,
        childAspectRatio:1.42,
        children:[
          _HomeCard(icon:Icons.auto_awesome,title:english?'Discover products':'Descobrir produtos',detail:english?'Choose reactants':'Escolher reagentes',onTap:()=>Navigator.push(context,neonRoute(const ProductDiscoveryScreen()))),
          _HomeCard(icon:Icons.functions,title:english?'Balance equation':'Equilibrar equação',detail:english?'Build both sides':'Construir os dois lados',onTap:()=>Navigator.push(context,neonRoute(const BalanceScreen()))),
          _HomeCard(icon:Icons.hub,title:english?'Atomic structure':'Estrutura atómica',detail:english?'Calculate Z, A and N':'Calcular Z, A e N',onTap:()=>Navigator.push(context,neonRoute(const AtomicStructureScreen()))),
          _HomeCard(icon:Icons.electric_bolt,title:english?'Electron configuration':'Distribuição electrónica',detail:english?'Shells and subshells':'Camadas e subníveis',onTap:()=>Navigator.push(context,neonRoute(const ElectronDistributionScreen()))),
          _HomeCard(icon:Icons.bubble_chart,title:english?'Explore isotopes':'Explorar isótopos',detail:english?'Protons, neutrons and mass number':'Protões, neutrões e número de massa',onTap:()=>Navigator.push(context,neonRoute(const IsotopeExplorerScreen()))),
          _HomeCard(icon:Icons.functions,title:english?'Explore formulas':'Explorar fórmulas',detail:english?'Atoms, molar mass and composition':'Átomos, massa molar e composição',onTap:()=>Navigator.push(context,neonRoute(const FormulaExplorerScreen()))),
          _HomeCard(icon:Icons.cast_for_education,title:english?'Teacher toolkit':'Ferramentas para professores',detail:english?'Classroom support':'Apoio para as aulas',onTap:()=>Navigator.push(context,neonRoute(const TeacherToolkitScreen()))),
        ],
      ),
      const SizedBox(height:12),
      Card(child:ListTile(
        leading:const Icon(Icons.grid_on,color:cyan),
        title:Text(english?'Explore the periodic table':'Explorar a tabela periódica'),
        subtitle:Text(english?'118 elements, organized by family':'118 elementos, organizados por família'),
        trailing:const Icon(Icons.chevron_right),
        onTap:()=>Navigator.push(context,neonRoute(const PeriodicScreen())),
      )),
      Card(child:ListTile(
        leading:const Icon(Icons.bubble_chart,color:cyan),
        title:Text(english?'Discover isotopes':'Descobrir isótopos'),
        subtitle:Text(english?'Calculate A, Z and neutrons':'Calcular A, Z e neutrões'),
        trailing:const Icon(Icons.chevron_right),
        onTap:()=>Navigator.push(context,neonRoute(const IsotopeExplorerScreen())),
      )),
      Card(child:ListTile(
        leading:const Icon(Icons.calculate,color:cyan),
        title:Text(english?'Chemistry calculators':'Calculadoras de Química'),
        subtitle:Text(english?'Moles, molar mass and solutions':'Moles, massa molar e soluções'),
        trailing:const Icon(Icons.chevron_right),
        onTap:()=>Navigator.push(context,neonRoute(const CalculatorsScreen())),
      )),
    ]);
  }
}
class _HomeCard extends StatelessWidget {
  final IconData icon;final String title,detail;final VoidCallback onTap;
  const _HomeCard({required this.icon,required this.title,required this.detail,required this.onTap});
  @override Widget build(BuildContext context)=>Container(
    decoration:BoxDecoration(
      borderRadius:BorderRadius.circular(20),
      gradient:const LinearGradient(begin:Alignment.topLeft,end:Alignment.bottomRight,colors:[Color(0xFF123879),Color(0xFF091A3D)]),
      border:Border.all(color:cyan.withValues(alpha:.34)),
      boxShadow:[BoxShadow(color:blue.withValues(alpha:.16),blurRadius:17,offset:const Offset(0,5))],
    ),
    child:InkWell(onTap:onTap,borderRadius:BorderRadius.circular(20),child:Padding(
      padding:const EdgeInsets.all(14),
      child:Column(mainAxisAlignment:MainAxisAlignment.center,crossAxisAlignment:CrossAxisAlignment.start,children:[
        Container(width:42,height:42,decoration:BoxDecoration(borderRadius:BorderRadius.circular(14),gradient:const LinearGradient(colors:[blue,violet]),boxShadow:[BoxShadow(color:cyan.withValues(alpha:.24),blurRadius:12)]),child:Icon(icon,color:Colors.white,size:24)),
        const SizedBox(height:10),
        Text(title,style:const TextStyle(fontWeight:FontWeight.w900,color:Colors.white)),
        Text(detail,style:TextStyle(fontSize:11,color:Colors.white.withValues(alpha:.72))),
      ]),
    )),
  );
}

String _normaliseChemistrySearch(String input) {
  var value = input.trim().toLowerCase();
  const replacements = {
    'á': 'a', 'à': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a',
    'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e',
    'í': 'i', 'ì': 'i', 'î': 'i', 'ï': 'i',
    'ó': 'o', 'ò': 'o', 'ô': 'o', 'õ': 'o', 'ö': 'o',
    'ú': 'u', 'ù': 'u', 'û': 'u', 'ü': 'u',
    'ç': 'c', 'ñ': 'n',
    '₀': '0', '₁': '1', '₂': '2', '₃': '3', '₄': '4',
    '₅': '5', '₆': '6', '₇': '7', '₈': '8', '₉': '9',
    '−': '-', '–': '-', '—': '-',
  };
  for (final entry in replacements.entries) {
    value = value.replaceAll(entry.key, entry.value);
  }
  return value;
}

class AcademyScreen extends StatefulWidget {
  const AcademyScreen({super.key});
  @override
  State<AcademyScreen> createState() => _AcademyScreenState();
}

class _AcademyScreenState extends State<AcademyScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<MapEntry<String, List<Lesson>>> _topicGroups(bool english) {
    final groups = <String, List<Lesson>>{};
    for (final collection in mozambiqueCurriculum) {
      for (final unit in collection.units) {
        final title = localizedUnitTitle(unit.title, english)
            .replaceFirst(RegExp(r'^[IVXLCDM]+\s*[—–-]\s*'), '')
            .trim();
        groups.putIfAbsent(title, () => <Lesson>[]).addAll(unit.lessons);
      }
    }

    final query = _normaliseChemistrySearch(_searchController.text);
    final filtered = <MapEntry<String, List<Lesson>>>[];
    for (final entry in groups.entries) {
      final matches = entry.value.where((lesson) {
        final searchable = [
          entry.key,
          localizedLessonTitle(lesson, english),
          localizedLessonSummary(lesson, english),
          localizedLessonBody(lesson, english),
          localizedLessonExample(lesson, english),
        ].join(' ');
        final normalisedSearchable = _normaliseChemistrySearch(searchable);
        return query.isEmpty || normalisedSearchable.contains(query);
      }).toList();
      if (matches.isNotEmpty) {
        filtered.add(MapEntry(entry.key, matches));
      }
    }
    filtered.sort((a, b) => a.key.compareTo(b.key));
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final english = isEnglish(context);
    final groups = _topicGroups(english);
    final topicCount = groups.length;
    final lessonCount = groups.fold<int>(
      0,
      (total, group) => total + group.value.length,
    );

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Text(
          english ? 'Explore Chemistry' : 'Explorar Química',
          style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 5),
        Text(
          english
              ? 'A global learning library, with examples and applications connected to Mozambique.'
              : 'Uma biblioteca de aprendizagem global, com exemplos e aplicações também ligados a Moçambique.',
          style: const TextStyle(height: 1.45),
        ),
        const SizedBox(height: 15),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0756C9), Color(0xFF32117D), Color(0xFF091B43)],
            ),
          ),
          child: Row(
            children: [
              const Icon(Icons.public, color: Colors.white, size: 31),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  english
                      ? 'Explore connected concepts and learn at your own pace.'
                      : 'Explora conceitos relacionados e aprende ao teu próprio ritmo.',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          key: const ValueKey('academy-search'),
          controller: _searchController,
          onChanged: (_) => setState(() {}),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: english
                ? 'Search topics, formulas or explanations'
                : 'Pesquisar temas, fórmulas ou explicações',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isEmpty
                ? null
                : IconButton(
                    tooltip: english ? 'Clear search' : 'Limpar pesquisa',
                    onPressed: () {
                      _searchController.clear();
                      setState(() {});
                    },
                    icon: const Icon(Icons.close),
                  ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _LibraryStat(
                label: english ? 'TOPIC AREAS' : 'ÁREAS TEMÁTICAS',
                value: topicCount.toString(),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _LibraryStat(
                label: english ? 'LEARNING NOTES' : 'CONTEÚDOS',
                value: lessonCount.toString(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (groups.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 36),
            child: Column(
              children: [
                const Icon(Icons.search_off, size: 42, color: cyan),
                const SizedBox(height: 10),
                Text(
                  english
                      ? 'No topics match this search.'
                      : 'Nenhum tema corresponde a esta pesquisa.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          )
        else
          ...groups.map((group) => Card(
                child: ExpansionTile(
                  key: ValueKey('${group.key}-${_searchController.text.trim()}'),
                  initiallyExpanded: _searchController.text.trim().isNotEmpty,
                  leading: const Icon(Icons.menu_book, color: cyan),
                  title: Text(
                    group.key,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    group.value.length.toString() +
                        (english ? ' topics' : ' conteúdos'),
                  ),
                  children: group.value
                      .map((lesson) => ListTile(
                            contentPadding: const EdgeInsets.fromLTRB(18, 2, 14, 2),
                            title: Text(
                              localizedLessonTitle(lesson, english),
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            subtitle: Text(
                              localizedLessonSummary(lesson, english),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios, size: 15),
                            onTap: () => Navigator.push(
                              context,
                              neonRoute(LessonScreen(lesson: lesson)),
                            ),
                          ))
                      .toList(),
                ),
              )),
        const SizedBox(height: 12),
        Text(
          english
              ? 'The library starts with topics relevant to Mozambique and is designed to grow with international content and examples.'
              : 'A biblioteca começa com temas relevantes para Moçambique e foi pensada para crescer com conteúdos e exemplos internacionais.',
          style: const TextStyle(fontSize: 12, color: Colors.amber, height: 1.4),
        ),
      ],
    );
  }
}

class _LibraryStat extends StatelessWidget {
  final String label;
  final String value;
  const _LibraryStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: .55),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: cyan.withValues(alpha: .2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
            Text(label, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800)),
          ],
        ),
      );
}

class LessonScreen extends StatelessWidget {
  final Lesson lesson;
  const LessonScreen({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    final english = isEnglish(context);
    return Scaffold(
      appBar: AppBar(title: Text(localizedLessonTitle(lesson, english))),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withValues(alpha: .09),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: cyan.withValues(alpha: .22)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  english ? 'KEY IDEA' : 'IDEIA-CHAVE',
                  style: const TextStyle(
                    color: cyan,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  localizedLessonSummary(lesson, english),
                  style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900, height: 1.35),
                ),
              ],
            ),
          ),
          const SizedBox(height: 13),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    english ? 'Explanation' : 'Explicação',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    localizedLessonBody(lesson, english),
                    style: const TextStyle(fontSize: 16, height: 1.6),
                  ),
                ],
              ),
            ),
          ),
          Card(
            child: ExpansionTile(
              initiallyExpanded: true,
              leading: const Icon(Icons.lightbulb_outline, color: Colors.orange),
              title: Text(
                english ? 'Worked example' : 'Exemplo explicado',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(17, 0, 17, 17),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      localizedLessonExample(lesson, english),
                      style: const TextStyle(fontSize: 15, height: 1.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () async {
              await ProgressStore.completeLesson(lesson.id);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      english ? 'Topic marked as completed.' : 'Tema marcado como concluído.',
                    ),
                  ),
                );
              }
            },
            icon: const Icon(Icons.check),
            label: Text(english ? 'Mark topic as completed' : 'Marcar tema como concluído'),
          ),
        ],
      ),
    );
  }
}

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final english = isEnglish(context);
    return ListView(padding:const EdgeInsets.all(18),children:[
      Text(english?'Chemistry lab':'Laboratório de Química',style:const TextStyle(fontSize:27,fontWeight:FontWeight.w900)),
      Text(english
        ?'A practical toolbox for solving, exploring and understanding chemistry.'
        :'Um conjunto de ferramentas para resolver, explorar e compreender Química.'),
      const SizedBox(height:18),
      _LabSection(
        title:english?'REACTIONS & EQUATIONS':'REACÇÕES E EQUAÇÕES',
        children:[
          _ToolTile(english?'Discover products':'Descobrir produtos',english?'Choose reactants from the catalog':'Escolhe reagentes no catálogo',Icons.auto_awesome,const ProductDiscoveryScreen()),
          _ToolTile(english?'Build and balance an equation':'Construir e equilibrar equação',english?'Choose substances on both sides':'Escolhe substâncias nos dois lados',Icons.functions,const BalanceScreen()),
          _ToolTile(english?'Reaction types':'Tipos de reacções',english?'Synthesis, decomposition, acid-base and more':'Síntese, decomposição, ácido-base e mais',Icons.sync_alt,const ReactionScreen()),
        ],
      ),
      _LabSection(
        title:english?'ELEMENTS & ATOMS':'ELEMENTOS E ÁTOMOS',
        children:[
          _ToolTile(english?'Periodic table':'Tabela periódica',english?'118 elements by family':'118 elementos por família',Icons.grid_on,const PeriodicScreen()),
          _ToolTile(english?'Atomic structure':'Estrutura atómica',english?'Calculate Z, A, neutrons and particles':'Calcular Z, A, neutrões e partículas',Icons.hub,const AtomicStructureScreen()),
          _ToolTile(english?'Electron configuration':'Distribuição electrónica',english?'Electron configuration and shells':'Configuração electrónica e camadas',Icons.electric_bolt,const ElectronDistributionScreen()),
          _ToolTile(english?'Isotope explorer':'Explorador de isótopos',english?'Find isotopes and calculate A, Z and N':'Descobrir isótopos e calcular A, Z e N',Icons.bubble_chart,const IsotopeExplorerScreen()),
        ],
      ),
      _LabSection(
        title:english?'CALCULATIONS & SOLUTIONS':'CÁLCULOS E SOLUÇÕES',
        children:[
          _ToolTile(english?'Formula explorer':'Explorador de fórmulas',english?'Atom counts, molar mass and mass composition':'Contagem de átomos, massa molar e composição em massa',Icons.functions,const FormulaExplorerScreen()),
          _ToolTile(english?'Chemistry calculators':'Calculadoras químicas',english?'Molar mass, moles, concentration, density and dilution':'Massa molar, mol, concentração, densidade e diluição',Icons.calculate,const CalculatorsScreen()),
        ],
      ),
      _LabSection(
        title:english?'TEACHING SUPPORT':'APOIO AO ENSINO',
        children:[
          _ToolTile(english?'Teacher toolkit':'Ferramentas para professores',english?'Lesson structure, classroom prompts and chemistry demonstrations':'Estrutura de aula, perguntas e demonstrações de Química',Icons.cast_for_education,const TeacherToolkitScreen()),
        ],
      ),
      _LabSection(
        title:english?'LEARN & PRACTISE':'APRENDER E PRATICAR',
        children:[
          _ToolTile(english?'Nomenclature':'Nomenclatura',english?'Oxides, acids, bases and salts':'Óxidos, ácidos, bases e sais',Icons.spellcheck,const NomenclatureScreen()),
          _ToolTile(english?'Exercises and tests':'Exercícios e testes',english?'Check knowledge and see explanations':'Avaliar conhecimentos e ver explicações',Icons.quiz,const QuizScreen()),
          _ToolTile(english?'Chemistry glossary':'Glossário de Química',english?'Search important terms and examples':'Pesquisar termos e exemplos importantes',Icons.menu_book,const GlossaryScreen()),
        ],
      ),
    ]);
  }
}
class _LabSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _LabSection({required this.title,required this.children});
  @override
  Widget build(BuildContext context)=>Padding(
    padding:const EdgeInsets.only(top:10,bottom:9),
    child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Padding(
        padding:const EdgeInsets.only(left:4,bottom:6),
        child:Text(title,style:const TextStyle(fontSize:11,letterSpacing:1.2,fontWeight:FontWeight.w900,color:cyan)),
      ),
      Card(child:Column(children:children)),
    ]),
  );
}
class _ToolTile extends StatelessWidget {
  final String title,detail;final IconData icon;final Widget page;
  const _ToolTile(this.title,this.detail,this.icon,this.page);
  @override Widget build(BuildContext context)=>Card(child:ListTile(leading:Icon(icon,color:cyan,size:28),title:Text(title),subtitle:Text(detail),trailing:const Icon(Icons.chevron_right),onTap:()=>Navigator.push(context,neonRoute(page))));
}

class BalanceScreen extends StatelessWidget {
  const BalanceScreen({super.key});
  @override
  Widget build(BuildContext context) => const EquationBuilderScreen();
}

class CalculatorsScreen extends StatefulWidget {
  const CalculatorsScreen({super.key});

  @override
  State<CalculatorsScreen> createState() => _CalculatorsScreenState();
}

class _CalculatorsScreenState extends State<CalculatorsScreen> {
  final formula = TextEditingController(text: 'H2SO4');
  final mass = TextEditingController(text: '10');
  final molar = TextEditingController(text: '98.08');
  final moles = TextEditingController(text: '0.5');
  final volume = TextEditingController(text: '2');
  final densityMass = TextEditingController(text: '20');
  final densityVolume = TextEditingController(text: '5');
  final solute = TextEditingController(text: '10');
  final solution = TextEditingController(text: '100');
  final c1 = TextEditingController(text: '2');
  final v1 = TextEditingController(text: '50');
  final v2 = TextEditingController(text: '100');

  String r0 = '—', r1 = '—', r2 = '—', r3 = '—', r4 = '—', r5 = '—';
  bool get _english => isEnglish(context);

  static final weights = {
    for (final element in periodicElements) element.symbol: element.atomicMass,
  };

  Future<void> _selectFormula() async {
    final item = await ChemicalPicker.show(
      context,
      mode: ChemicalPickerMode.all,
      title: _english ? 'Choose an element or compound' : 'Escolher elemento ou composto',
    );
    if (!mounted || item == null) return;
    setState(() => formula.text = item.formula);
  }

  Widget _formulaSelector() => OutlinedButton.icon(
        onPressed: _selectFormula,
        icon: const Icon(Icons.search),
        label: Text(
          (_english ? 'Choose formula: ' : 'Escolher fórmula: ') + prettyFormula(formula.text),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
      );

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _runCalculation(void Function() calculation) {
    try {
      calculation();
      setState(() {});
    } on FormatException catch (error) {
      _showError(error.message.toString());
    } catch (_) {
      _showError(_english
          ? 'Check the entered values and try again.'
          : 'Verifica os valores introduzidos e tenta novamente.');
    }
  }

  double _value(TextEditingController controller) {
    final parsed = double.tryParse(controller.text.trim().replaceAll(',', '.'));
    if (parsed == null || !parsed.isFinite) {
      throw FormatException(_english
          ? 'Enter a valid number in every field.'
          : 'Introduz um número válido em todos os campos.');
    }
    return parsed;
  }

  void _calculateMolarMass() {
    _runCalculation(() {
      late final Map<String, int> atoms;
      try {
        atoms = FormulaParser.parse(formula.text);
      } catch (_) {
        throw FormatException(_english
            ? 'Check the chemical formula and try again.'
            : 'Verifica a fórmula química e tenta novamente.');
      }
      var total = 0.0;
      for (final entry in atoms.entries) {
        final atomicMass = weights[entry.key];
        if (atomicMass == null) {
          throw FormatException((_english ? 'Atomic mass unavailable for ' : 'Massa atómica não disponível para ') + entry.key + '.');
        }
        total += atomicMass * entry.value;
      }
      r0 = total.toStringAsFixed(3) + ' g/mol';
    });
  }

  void _calculateAmount() {
    _runCalculation(() {
      final sampleMass = _value(mass);
      final molarMass = _value(molar);
      if (sampleMass < 0 || molarMass <= 0) {
        throw FormatException(_english
            ? 'Mass must be zero or greater and molar mass must be positive.'
            : 'A massa deve ser não negativa e a massa molar deve ser positiva.');
      }
      r1 = (sampleMass / molarMass).toStringAsFixed(4) + ' mol';
    });
  }

  void _calculateConcentration() {
    _runCalculation(() {
      final amount = _value(moles);
      final solutionVolume = _value(volume);
      if (amount < 0 || solutionVolume <= 0) {
        throw FormatException(_english
            ? 'Amount must be zero or greater and volume must be positive.'
            : 'A quantidade deve ser não negativa e o volume deve ser positivo.');
      }
      r2 = (amount / solutionVolume).toStringAsFixed(4) + ' mol/L';
    });
  }

  void _calculateDensity() {
    _runCalculation(() {
      final sampleMass = _value(densityMass);
      final sampleVolume = _value(densityVolume);
      if (sampleMass < 0 || sampleVolume <= 0) {
        throw FormatException(_english
            ? 'Mass must be zero or greater and volume must be positive.'
            : 'A massa deve ser não negativa e o volume deve ser positivo.');
      }
      r3 = (sampleMass / sampleVolume).toStringAsFixed(4) + ' g/mL';
    });
  }

  void _calculateMassPercentage() {
    _runCalculation(() {
      final soluteMass = _value(solute);
      final solutionMass = _value(solution);
      if (soluteMass < 0 || solutionMass <= 0 || soluteMass > solutionMass) {
        throw FormatException(_english
            ? 'Solute mass must be between zero and the total solution mass.'
            : 'A massa do soluto deve estar entre zero e a massa total da solução.');
      }
      r4 = (soluteMass / solutionMass * 100).toStringAsFixed(2) + ' % m/m';
    });
  }

  void _calculateDilution() {
    _runCalculation(() {
      final initialConcentration = _value(c1);
      final initialVolume = _value(v1);
      final finalVolume = _value(v2);
      if (initialConcentration < 0 || initialVolume <= 0 || finalVolume < initialVolume) {
        throw FormatException(_english
            ? 'Use a non-negative initial concentration and a final volume greater than or equal to the initial volume.'
            : 'Usa uma concentração inicial não negativa e um volume final maior ou igual ao volume inicial.');
      }
      r5 = (initialConcentration * initialVolume / finalVolume).toStringAsFixed(4) + ' mol/L';
    });
  }

  InputDecoration _decoration(String label) =>
      InputDecoration(labelText: label, border: const OutlineInputBorder());

  Widget _field(TextEditingController controller, String label) => TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: _decoration(label),
      );

  Widget _panel(
    String title,
    String formulaText,
    String explanation,
    List<Widget> children,
  ) =>
      ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: cyan.withValues(alpha: .09),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: cyan.withValues(alpha: .2)),
            ),
            child: SelectableText(
              formulaText,
              style: const TextStyle(color: cyan, fontSize: 17, fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(13),
              child: Text(explanation, style: const TextStyle(height: 1.5)),
            ),
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      );

  Widget _result(String value) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(value, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: cyan)),
        ),
      );

  @override
  void dispose() {
    for (final controller in [
      formula, mass, molar, moles, volume, densityMass, densityVolume,
      solute, solution, c1, v1, v2,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final english = _english;
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: Text(english ? 'Chemistry calculators' : 'Calculadoras químicas'),
          bottom: TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: english ? 'Molar mass' : 'Massa molar'),
              Tab(text: english ? 'Amount' : 'Quantidade'),
              Tab(text: english ? 'Concentration' : 'Concentração'),
              Tab(text: english ? 'Density' : 'Densidade'),
              Tab(text: english ? 'Percentage' : 'Percentagem'),
              Tab(text: english ? 'Dilution' : 'Diluição'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _panel(
              english ? 'Molar mass' : 'Massa molar',
              'M = Σ (atomic mass × atom count)',
              english
                  ? 'Choose or enter a chemical formula. Multiply the atomic mass of each element by the number of its atoms, then add the contributions. The result is expressed in g/mol.'
                  : 'Escolhe ou introduz uma fórmula química. Multiplica a massa atómica de cada elemento pelo número de átomos e soma as contribuições. O resultado é apresentado em g/mol.',
              [
                _formulaSelector(),
                FilledButton(onPressed: _calculateMolarMass, child: Text(english ? 'Calculate' : 'Calcular')),
                _result(r0),
              ],
            ),
            _panel(
              english ? 'Amount of substance' : 'Quantidade de matéria',
              'n = m / M',
              english
                  ? 'Divide the sample mass m, in grams, by the molar mass M, in g/mol. The result n is the amount of substance in moles.'
                  : 'Divide a massa da amostra m, em gramas, pela massa molar M, em g/mol. O resultado n é a quantidade de matéria em mol.',
              [
                _field(mass, english ? 'Mass (g)' : 'Massa (g)'),
                _field(molar, english ? 'Molar mass (g/mol)' : 'Massa molar (g/mol)'),
                FilledButton(onPressed: _calculateAmount, child: Text(english ? 'Calculate' : 'Calcular')),
                _result(r1),
              ],
            ),
            _panel(
              english ? 'Molar concentration' : 'Concentração molar',
              'C = n / V',
              english
                  ? 'Divide the amount of solute n, in moles, by the final solution volume V, in litres. The result is mol/L.'
                  : 'Divide a quantidade de soluto n, em mol, pelo volume final da solução V, em litros. O resultado é mol/L.',
              [
                _field(moles, english ? 'Amount (mol)' : 'Quantidade (mol)'),
                _field(volume, english ? 'Volume (L)' : 'Volume (L)'),
                FilledButton(onPressed: _calculateConcentration, child: Text(english ? 'Calculate' : 'Calcular')),
                _result(r2),
              ],
            ),
            _panel(
              english ? 'Density' : 'Densidade',
              'd = m / V',
              english
                  ? 'Divide the sample mass m by its volume V. With grams and millilitres, the result is g/mL.'
                  : 'Divide a massa da amostra m pelo seu volume V. Usando gramas e mililitros, o resultado é g/mL.',
              [
                _field(densityMass, english ? 'Mass (g)' : 'Massa (g)'),
                _field(densityVolume, english ? 'Volume (mL)' : 'Volume (mL)'),
                FilledButton(onPressed: _calculateDensity, child: Text(english ? 'Calculate' : 'Calcular')),
                _result(r3),
              ],
            ),
            _panel(
              english ? 'Mass percentage concentration' : 'Concentração percentual em massa',
              '% m/m = (solute mass / solution mass) × 100',
              english
                  ? 'Divide the solute mass by the total solution mass, then multiply by 100. Both masses must use the same unit.'
                  : 'Divide a massa do soluto pela massa total da solução e multiplica por 100. As duas massas devem usar a mesma unidade.',
              [
                _field(solute, english ? 'Solute mass (g)' : 'Massa do soluto (g)'),
                _field(solution, english ? 'Solution mass (g)' : 'Massa da solução (g)'),
                FilledButton(onPressed: _calculateMassPercentage, child: Text(english ? 'Calculate' : 'Calcular')),
                _result(r4),
              ],
            ),
            _panel(
              english ? 'Dilution' : 'Diluição',
              'C₁ × V₁ = C₂ × V₂',
              english
                  ? 'For a dilution of the same solute, the amount of solute stays constant. Multiply the initial concentration by the initial volume, then divide by the final volume.'
                  : 'Numa diluição do mesmo soluto, a quantidade de soluto mantém-se. Multiplica a concentração inicial pelo volume inicial e divide pelo volume final.',
              [
                _field(c1, english ? 'Initial concentration (mol/L)' : 'Concentração inicial (mol/L)'),
                _field(v1, english ? 'Initial volume (mL)' : 'Volume inicial (mL)'),
                _field(v2, english ? 'Final volume (mL)' : 'Volume final (mL)'),
                FilledButton(onPressed: _calculateDilution, child: Text(english ? 'Calculate final concentration' : 'Calcular concentração final')),
                _result(r5),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PeriodicScreen extends StatefulWidget {
  const PeriodicScreen({super.key});
  @override State<PeriodicScreen> createState()=>_PeriodicScreenState();
}
class _PeriodicScreenState extends State<PeriodicScreen>{
  final search=TextEditingController();
  String query='';
  bool get _english=>isEnglish(context);

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  String _name(ChemicalElement element) =>
      _english ? (elementEnglishNames[element.symbol] ?? element.name) : element.name;

  String _category(String category) {
    if (!_english) return category;
    const names={
      'Não metal':'Nonmetal',
      'Gás nobre':'Noble gas',
      'Metal alcalino':'Alkali metal',
      'Metal alcalino-terroso':'Alkaline earth metal',
      'Semimetal':'Metalloid',
      'Halogéneo':'Halogen',
      'Metal de transição':'Transition metal',
      'Metal pós-transição':'Post-transition metal',
      'Lantanídeo':'Lanthanide',
      'Actinídeo':'Actinide',
    };
    return names[category]??category;
  }

  @override
  Widget build(BuildContext context){
    final elements=periodicElements.where((e)=>
      e.name.toLowerCase().contains(query.toLowerCase()) ||
      (elementEnglishNames[e.symbol]??'').toLowerCase().contains(query.toLowerCase()) ||
      e.symbol.toLowerCase().contains(query.toLowerCase()) ||
      e.number.toString()==query
    ).toList();
    return Scaffold(
      appBar:AppBar(title:Text(_english?'Periodic table • 118 elements':'Tabela periódica • 118 elementos')),
      body:Column(children:[
        Padding(
          padding:const EdgeInsets.all(12),
          child:TextField(
            controller:search,
            onChanged:(v)=>setState(()=>query=v),
            decoration:InputDecoration(
              prefixIcon:const Icon(Icons.search),
              hintText:_english?'Search element by name, symbol or Z':'Pesquisar elemento por nome, símbolo ou Z',
              border:const OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child:GridView.builder(
            padding:const EdgeInsets.all(10),
            itemCount:elements.length,
            gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount:4,crossAxisSpacing:7,mainAxisSpacing:7,childAspectRatio:.95,
            ),
            itemBuilder:(context,i){
              final e=elements[i];
              return Card(
                child:InkWell(
                  onTap:()=>showDialog(
                    context:context,
                    builder:(_)=>AlertDialog(
                      title:Text(e.symbol+' — '+_name(e)),
                      content:Text(
                        (_english?'Atomic number: ':'Número atómico: ')+e.number.toString()+
                        '\n'+(_english?'Atomic mass: ':'Massa atómica: ')+e.atomicMass.toString()+' u'+
                        '\n'+(_english?'Family: ':'Família: ')+_category(e.category),
                      ),
                      actions:[
                        TextButton(onPressed:()=>Navigator.pop(context),child:Text(_english?'Close':'Fechar')),
                      ],
                    ),
                  ),
                  child:Padding(
                    padding:const EdgeInsets.all(5),
                    child:Column(
                      mainAxisAlignment:MainAxisAlignment.center,
                      children:[
                        Text(e.number.toString(),style:const TextStyle(fontSize:10)),
                        Text(e.symbol,style:const TextStyle(fontSize:23,fontWeight:FontWeight.bold,color:cyan)),
                        Text(_name(e),textAlign:TextAlign.center,style:const TextStyle(fontSize:9),maxLines:2,overflow:TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ]),
    );
  }
}
class ReactionScreen extends StatelessWidget {
  const ReactionScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final english = isEnglish(context);
    final rows = english
      ?[
        ('Synthesis','A + B → AB','2H₂ + O₂ → 2H₂O','Two or more reactants combine to form one product.'),
        ('Decomposition','AB → A + B','2H₂O₂ → 2H₂O + O₂','One compound breaks into simpler substances.'),
        ('Single displacement','A + BC → AC + B','Zn + 2HCl → ZnCl₂ + H₂','A more reactive element replaces another in a compound.'),
        ('Double displacement','AB + CD → AD + CB','AgNO₃ + NaCl → AgCl + NaNO₃','Ions exchange partners; a precipitate may form.'),
        ('Neutralization','Acid + Base → Salt + Water','HCl + KOH → KCl + H₂O','An acid and a base react to form water and a salt.'),
      ]
      :[
        ('Síntese','A + B → AB','2H₂ + O₂ → 2H₂O','Duas ou mais substâncias combinam-se para formar um produto.'),
        ('Decomposição','AB → A + B','2H₂O₂ → 2H₂O + O₂','Um composto divide-se em substâncias mais simples.'),
        ('Deslocamento simples','A + BC → AC + B','Zn + 2HCl → ZnCl₂ + H₂','Um elemento mais reactivo substitui outro num composto.'),
        ('Dupla troca','AB + CD → AD + CB','AgNO₃ + NaCl → AgCl + NaNO₃','Os iões trocam parceiros; pode formar-se um precipitado.'),
        ('Neutralização','Ácido + Base → Sal + Água','HCl + KOH → KCl + H₂O','Um ácido e uma base reagem e formam água e um sal.'),
      ];
    return Scaffold(
      appBar:AppBar(title:Text(english?'Reaction types':'Tipos de reacções')),
      body:ListView(
        padding:const EdgeInsets.all(16),
        children:rows.map((r)=>Card(
          child:ExpansionTile(
            title:Text(r.$1),
            subtitle:Text(r.$2),
            leading:const Icon(Icons.science,color:cyan),
            children:[
              Padding(
                padding:const EdgeInsets.fromLTRB(16,0,16,8),
                child:Text((english?'Example: ':'Exemplo: ')+r.$3,style:const TextStyle(fontWeight:FontWeight.w800)),
              ),
              Padding(
                padding:const EdgeInsets.fromLTRB(16,0,16,16),
                child:Text(r.$4,style:const TextStyle(height:1.4)),
              ),
            ],
          ),
        )).toList(),
      ),
    );
  }
}
class NomenclatureScreen extends StatelessWidget {
  const NomenclatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final english = isEnglish(context);
    return Scaffold(
      appBar:AppBar(title:Text(english?'Chemical nomenclature':'Nomenclatura química')),
      body:ListView(padding:const EdgeInsets.all(16),children:[
        _NameCard(
          english?'Oxides':'Óxidos',
          english?'Binary compounds of oxygen with another element.':'Compostos binários do oxigénio com outro elemento.',
          english
            ?['CO₂ — carbon dioxide','SO₃ — sulfur trioxide','Fe₂O₃ — iron(III) oxide']
            :['CO2 — dióxido de carbono','SO3 — trióxido de enxofre','Fe2O3 — óxido de ferro (III)'],
        ),
        _NameCard(
          english?'Acids':'Ácidos',
          english?'In aqueous solution, acids increase the concentration of H₃O⁺ ions.':'Em solução aquosa, aumentam a concentração de H3O+.',
          english
            ?['HCl — hydrochloric acid','H₂SO₄ — sulfuric acid','HNO₃ — nitric acid']
            :['HCl — ácido clorídrico','H2SO4 — ácido sulfúrico','HNO3 — ácido nítrico'],
        ),
        _NameCard(
          english?'Bases':'Bases',
          english?'Bases include hydroxides that can release OH⁻ ions in water.':'Incluem hidróxidos que podem fornecer OH− em água.',
          english
            ?['NaOH — sodium hydroxide','KOH — potassium hydroxide','Ca(OH)₂ — calcium hydroxide']
            :['NaOH — hidróxido de sódio','KOH — hidróxido de potássio','Ca(OH)2 — hidróxido de cálcio'],
        ),
        _NameCard(
          english?'Salts':'Sais',
          english?'Ionic compounds made of positive and negative ions.':'Compostos iónicos constituídos por catiões e aniões.',
          english
            ?['NaCl — sodium chloride','KCl — potassium chloride','CaCO₃ — calcium carbonate']
            :['NaCl — cloreto de sódio','KCl — cloreto de potássio','CaCO3 — carbonato de cálcio'],
        ),
      ]),
    );
  }
}
class _NameCard extends StatelessWidget {
  final String title,description;final List<String> examples;
  const _NameCard(this.title,this.description,this.examples);
  @override Widget build(BuildContext context)=>Card(child:ExpansionTile(title:Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(description),children:examples.map((e)=>ListTile(title:Text(e))).toList()));
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  String topic = 'Todos os tópicos';
  bool examMode = false;
  bool active = false;
  bool finished = false;
  bool checked = false;
  int index = 0;
  int? selected;
  List<QuizQuestion> session = [];
  List<int?> answers = [];

  bool get _english => isEnglish(context);
  int get _score => List.generate(session.length, (i) {
    return answers[i] == session[i].answer ? 1 : 0;
  }).fold(0, (a, b) => a + b);

  List<QuizQuestion> get _pool => quizBank.where((q) {
    return topic == 'Todos os tópicos' || q.unit == topic;
  }).toList();

  List<String> get _topics {
    final values = quizBank
        .map((q) => q.unit)
        .toSet()
        .toList()
      ..sort();
    return ['Todos os tópicos', ...values];
  }

  List<QuizQuestion> get _localizedSession =>
      session.map((q) => localizedQuizQuestion(q, _english)).toList();

  void _startRound() {
    final pool = _pool..shuffle();
    if (pool.isEmpty) return;
    final count = examMode ? 20 : 10;
    setState(() {
      session = pool.take(count < pool.length ? count : pool.length).toList();
      answers = List<int?>.filled(session.length, null);
      index = 0;
      selected = null;
      checked = false;
      active = true;
      finished = false;
    });
  }

  void _finishRound() {
    setState(() {
      active = false;
      finished = true;
    });
    ProgressStore.saveQuiz(
      'quiz-$topic-${examMode ? 'exam' : 'practice'}',
      _score,
      session.length,
    );
  }

  void _advance() {
    if (index + 1 >= session.length) {
      _finishRound();
      return;
    }
    setState(() {
      index++;
      selected = null;
      checked = false;
    });
  }

  void _submit() {
    if (examMode) {
      answers[index] = selected;
      if (index + 1 >= session.length) {
        _finishRound();
      } else {
        _advance();
      }
      return;
    }
    if (!checked) {
      if (selected == null) return;
      setState(() {
        answers[index] = selected;
        checked = true;
      });
      return;
    }
    _advance();
  }

  void _startMissedRound(List<int> missedIndexes) {
    final missedQuestions = missedIndexes.map((i) => session[i]).toList();
    if (missedQuestions.isEmpty) return;
    setState(() {
      session = missedQuestions;
      answers = List<int?>.filled(session.length, null);
      index = 0;
      selected = null;
      checked = false;
      examMode = false;
      active = true;
      finished = false;
    });
  }

  void _resetToSetup() {
    setState(() {
      active = false;
      finished = false;
      session = [];
      answers = [];
      index = 0;
      selected = null;
      checked = false;
    });
  }

  Widget _modeCard({
    required String title,
    required String description,
    required IconData icon,
    required bool selectedMode,
    required VoidCallback onTap,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: selectedMode
                ? scheme.primary.withValues(alpha: .13)
                : scheme.surfaceContainerHighest.withValues(alpha: .55),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selectedMode ? scheme.primary : scheme.outlineVariant,
              width: selectedMode ? 1.7 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: selectedMode ? scheme.primary : scheme.onSurfaceVariant, size: 26),
              const SizedBox(height: 9),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
              const SizedBox(height: 5),
              Text(description, style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant, height: 1.35)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _setupView(BuildContext context) {
    final english = _english;
    final scheme = Theme.of(context).colorScheme;
    final count = _pool.length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 30),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF087BFF), Color(0xFF3B197C), Color(0xFF071A3A)],
            ),
            boxShadow: [BoxShadow(color: scheme.primary.withValues(alpha: .22), blurRadius: 22, offset: const Offset(0, 8))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const Icon(Icons.bolt, color: Colors.amber, size: 27),
                const SizedBox(width: 8),
                Text(english ? 'CHEMISTRY CHALLENGE' : 'DESAFIO DE QUÍMICA',
                  style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.4)),
              ]),
              const SizedBox(height: 14),
              Text(english ? 'Think. Choose. Understand.' : 'Pensa. Escolhe. Compreende.',
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, height: 1.1)),
              const SizedBox(height: 8),
              Text(english
                ? 'Practice with feedback or test yourself under exam conditions. Every answer teaches you something.'
                : 'Treina com explicações ou testa os teus conhecimentos em modo de prova. Cada resposta serve para aprender.',
                style: const TextStyle(color: Colors.white70, height: 1.4)),
              const SizedBox(height: 14),
              Wrap(spacing: 8, runSpacing: 8, children: [
                _QuizStat(label: english ? 'QUESTIONS' : 'QUESTÕES', value: quizBank.length.toString()),
                _QuizStat(label: english ? 'TOPICS' : 'TEMAS', value: (quizBank.map((q) => q.unit).toSet().length).toString()),
                _QuizStat(label: english ? 'MODES' : 'MODOS', value: '2'),
              ]),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(english ? 'Build your challenge' : 'Configura o teu desafio',
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(children: [
              DropdownButtonFormField<String>(
                initialValue: topic,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: english ? 'Topic' : 'Tema',
                  prefixIcon: const Icon(Icons.category_outlined),
                ),
                items: _topics.map((value) => DropdownMenuItem(
                  value: value,
                  child: Text(value == 'Todos os tópicos' ? (english ? 'All topics' : 'Todos os tópicos') : localizedQuizUnit(value, english)),
                )).toList(),
                onChanged: (value) => setState(() => topic = value ?? 'Todos os tópicos'),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 15),
        Text(english ? 'Choose a mode' : 'Escolhe o modo',
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900)),
        const SizedBox(height: 9),
        Row(children: [
          _modeCard(
            title: english ? 'Guided training' : 'Treino orientado',
            description: english ? 'Instant feedback, explanations and 10 questions.' : 'Correcção imediata, explicações e 10 questões.',
            icon: Icons.psychology_alt_outlined,
            selectedMode: !examMode,
            onTap: () => setState(() => examMode = false),
          ),
          const SizedBox(width: 9),
          _modeCard(
            title: english ? 'Exam mode' : 'Modo prova',
            description: english ? '20 questions, no hints until the end.' : '20 questões, sem dicas até ao resultado.',
            icon: Icons.timer_outlined,
            selectedMode: examMode,
            onTap: () => setState(() => examMode = true),
          ),
        ]),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(children: [
              Icon(Icons.filter_alt_outlined, color: scheme.primary),
              const SizedBox(width: 10),
              Expanded(child: Text(
                english
                  ? '$count questions match your selection. The round will use up to ${examMode ? 20 : 10} questions.'
                  : '$count questões correspondem à selecção. A ronda terá até ${examMode ? 20 : 10} questões.',
                style: const TextStyle(height: 1.4),
              )),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: count == 0 ? null : _startRound,
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(english ? 'Start challenge' : 'Começar desafio'),
        ),
        const SizedBox(height: 9),
        Text(english
          ? 'Questions are shuffled for every round. In guided training, you receive an explanation after each answer. In exam mode, review comes at the end.'
          : 'As perguntas são baralhadas em cada ronda. No treino orientado, recebes uma explicação após cada resposta. No modo prova, a revisão aparece no final.',
          style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant, height: 1.4)),
      ],
    );
  }

  Widget _questionView(BuildContext context) {
    final english = _english;
    final scheme = Theme.of(context).colorScheme;
    final questions = _localizedSession;
    final question = questions[index];
    final currentAnswer = answers[index];
    final progress = (index + 1) / session.length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
      children: [
        Row(children: [
          IconButton(onPressed: _resetToSetup, icon: const Icon(Icons.close)),
          Expanded(child: Text(english ? 'CHEMISTRY CHALLENGE' : 'DESAFIO DE QUÍMICA',
            style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w900, letterSpacing: 1.2, fontSize: 10))),
          Text('${index + 1} / ${session.length}', style: const TextStyle(fontWeight: FontWeight.w900)),
        ]),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(value: progress, minHeight: 8),
        ),
        const SizedBox(height: 17),
        Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: scheme.primary.withValues(alpha: .08),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(children: [
            Icon(examMode ? Icons.fact_check_outlined : Icons.category_outlined, color: scheme.primary),
            const SizedBox(width: 9),
            Expanded(child: Text(localizedQuizUnit(question.unit, english),
              style: TextStyle(fontWeight: FontWeight.w800, color: scheme.primary, fontSize: 12))),
            if (!examMode)
              Text(english ? 'Score: ' + _score.toString() : 'Pontos: ' + _score.toString(),
                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 11)),
          ]),
        ),
        const SizedBox(height: 15),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(english ? 'QUESTION ${index + 1}' : 'QUESTÃO ${index + 1}',
                style: TextStyle(fontSize: 10, color: scheme.primary, letterSpacing: 1.3, fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),
              Text(question.prompt, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900, height: 1.3)),
            ]),
          ),
        ),
        const SizedBox(height: 8),
        ...List.generate(question.options.length, (i) {
          final isSelected = selected == i;
          final isCorrect = checked && i == question.answer;
          final isWrong = checked && isSelected && i != question.answer;
          final border = isCorrect ? Colors.green : isWrong ? Colors.red : isSelected ? scheme.primary : scheme.outlineVariant;
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 5),
            child: InkWell(
              onTap: checked || examMode && currentAnswer != null
                  ? null
                  : () => setState(() => selected = i),
              borderRadius: BorderRadius.circular(15),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 14),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), border: Border.all(color: border, width: isSelected || isCorrect ? 1.6 : 1)),
                child: Row(children: [
                  Container(
                    width: 30, height: 30, alignment: Alignment.center,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: border.withValues(alpha: .12)),
                    child: Text(String.fromCharCode(65 + i), style: TextStyle(fontWeight: FontWeight.w900, color: border)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(question.options[i], style: const TextStyle(fontWeight: FontWeight.w700, height: 1.3))),
                  if (isCorrect) const Icon(Icons.check_circle, color: Colors.green)
                  else if (isWrong) const Icon(Icons.cancel, color: Colors.red)
                  else if (isSelected) Icon(Icons.radio_button_checked, color: scheme.primary),
                ]),
              ),
            ),
          );
        }),
        if (checked && !examMode)
          Card(
            color: (selected == question.answer ? Colors.green : Colors.red).withValues(alpha: .08),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(selected == question.answer ? Icons.check_circle : Icons.lightbulb_outline,
                    color: selected == question.answer ? Colors.green : Colors.orange),
                  const SizedBox(width: 8),
                  Text(selected == question.answer
                    ? (english ? 'Correct answer' : 'Resposta correcta')
                    : (english ? 'Learn from this one' : 'Aprende com esta resposta'),
                    style: const TextStyle(fontWeight: FontWeight.w900)),
                ]),
                const SizedBox(height: 7),
                Text(question.explanation, style: const TextStyle(height: 1.5)),
              ]),
            ),
          ),
        if (examMode)
          Text(english
            ? 'Exam mode: the explanations and correct answers appear only after you finish.'
            : 'Modo prova: as explicações e as respostas certas só aparecem no final.',
            style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant)),
        const SizedBox(height: 13),
        FilledButton.icon(
          onPressed: examMode ? _submit : (selected == null ? null : _submit),
          icon: Icon(checked || examMode ? Icons.arrow_forward : Icons.check),
          label: Text(examMode
            ? (index + 1 == session.length
              ? (english ? 'Finish exam' : 'Terminar prova')
              : (english ? 'Save and continue' : 'Guardar e continuar'))
            : (!checked
              ? (english ? 'Check answer' : 'Confirmar resposta')
              : (index + 1 == session.length
                ? (english ? 'See results' : 'Ver resultado')
                : (english ? 'Next question' : 'Próxima questão')))),
        ),
      ],
    );
  }

  Widget _resultView(BuildContext context) {
    final english = _english;
    final score = _score;
    final percent = session.isEmpty ? 0 : (score * 100 / session.length).round();
    final missed = List.generate(session.length, (i) => i)
        .where((i) => answers[i] != session[i].answer)
        .toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 30),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(colors: [Color(0xFF087BFF), Color(0xFF30206F), Color(0xFF091A3A)]),
          ),
          child: Column(children: [
            Icon(percent >= 70 ? Icons.emoji_events : Icons.auto_awesome, size: 50, color: Colors.amber),
            const SizedBox(height: 8),
            Text(english ? 'Challenge complete' : 'Desafio concluído',
              style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w800)),
            Text('$score / ${session.length}',
              style: const TextStyle(fontSize: 38, color: Colors.white, fontWeight: FontWeight.w900)),
            Text('$percent%',
              style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.w900)),
            const SizedBox(height: 7),
            Text(
              percent >= 90
                ? (english ? 'Excellent command of this round.' : 'Excelente domínio desta ronda.')
                : percent >= 70
                  ? (english ? 'Good work. Review the missed questions.' : 'Bom trabalho. Revê as questões falhadas.')
                  : (english ? 'Keep practising. Understanding grows with feedback.' : 'Continua a treinar. A compreensão cresce com a revisão.'),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, height: 1.4),
            ),
          ]),
        ),
        const SizedBox(height: 16),
        Text(english ? 'Review and learn' : 'Rever e aprender',
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        if (missed.isEmpty)
          Card(child: ListTile(
            leading: const Icon(Icons.verified, color: Colors.green),
            title: Text(english ? 'Perfect round' : 'Ronda perfeita'),
            subtitle: Text(english ? 'You answered every question correctly.' : 'Respondeste correctamente a todas as questões.'),
          ))
        else
          ...missed.map((i) {
            final q = localizedQuizQuestion(session[i], english);
            final answer = answers[i];
            return Card(
              child: ExpansionTile(
                leading: const Icon(Icons.menu_book_outlined, color: Colors.orange),
                title: Text(q.prompt, style: const TextStyle(fontWeight: FontWeight.w800)),
                subtitle: Text(english
                  ? 'Your answer: ' + (answer == null ? 'Skipped' : q.options[answer]) + ' • Correct: ' + q.options[q.answer]
                  : 'A tua resposta: ' + (answer == null ? 'Sem resposta' : q.options[answer]) + ' • Correcta: ' + q.options[q.answer]),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 0, 15, 15),
                    child: Align(alignment: Alignment.centerLeft, child: Text(q.explanation, style: const TextStyle(height: 1.5))),
                  ),
                ],
              ),
            );
          }),
        const SizedBox(height: 12),
        if (missed.isNotEmpty)
          OutlinedButton.icon(
            onPressed: () => _startMissedRound(missed),
            icon: const Icon(Icons.replay_circle_filled_outlined),
            label: Text(english ? 'Practise missed questions only' : 'Treinar apenas as questões falhadas'),
          ),
        FilledButton.icon(
          onPressed: _startRound,
          icon: const Icon(Icons.refresh),
          label: Text(english ? 'Try another round' : 'Fazer outra ronda'),
        ),
        OutlinedButton(
          onPressed: _resetToSetup,
          child: Text(english ? 'Change topic or mode' : 'Mudar tema ou modo'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final english = _english;
    return Scaffold(
      appBar: AppBar(title: Text(english ? 'Quiz arena' : 'Arena de desafios')),
      body: finished
        ? _resultView(context)
        : active
          ? _questionView(context)
          : _setupView(context),
    );
  }
}

class _QuizStat extends StatelessWidget {
  final String label;
  final String value;
  const _QuizStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: .12),
      borderRadius: BorderRadius.circular(13),
      border: Border.all(color: Colors.white.withValues(alpha: .16)),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(value, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w900)),
      Text(label, style: const TextStyle(color: Colors.white60, fontSize: 8, fontWeight: FontWeight.w900)),
    ]),
  );
}
String quizProgressDisplayLabel(String rawKey, bool english) {
  if (!rawKey.startsWith('quiz-')) return rawKey;

  var topic = rawKey.substring('quiz-'.length);
  topic = topic.replaceFirst(RegExp(r'^(?:\d+\.ª classe|Todas)-'), '');

  var examMode = false;
  if (topic.endsWith('-exam')) {
    topic = topic.substring(0, topic.length - '-exam'.length);
    examMode = true;
  } else if (topic.endsWith('-practice')) {
    topic = topic.substring(0, topic.length - '-practice'.length);
  }

  final translatedTopic = topic == 'Todos os tópicos'
      ? (english ? 'All topics' : topic)
      : localizedQuizUnit(topic, english);
  final mode = examMode
      ? (english ? 'Exam' : 'Prova')
      : (english ? 'Practice' : 'Treino');
  return '$translatedTopic • $mode';
}

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});
  @override State<ProgressScreen> createState()=>_ProgressScreenState();
}
class _ProgressScreenState extends State<ProgressScreen>{
  late Future<Map<String,dynamic>> data;
  @override void initState(){super.initState();data=ProgressStore.read();}
  @override
  Widget build(BuildContext context) {
    final english = isEnglish(context);
    return FutureBuilder<Map<String,dynamic>>(
      future:data,
      builder:(context,s){
        final d=s.data??{};
        final lessons=List<String>.from(d['lessons']??[]);
        final scores=Map<String,dynamic>.from(d['bestScores']??{});
        return ListView(padding:const EdgeInsets.all(18),children:[
          Row(children:[
            Expanded(child:Text(english?'Your progress':'O teu progresso',style:const TextStyle(fontSize:27,fontWeight:FontWeight.w900))),
            IconButton(onPressed:()=>setState(()=>data=ProgressStore.read()),icon:const Icon(Icons.refresh)),
          ]),
          Card(child:ListTile(
            leading:const Icon(Icons.menu_book,color:cyan),
            title:Text(english?'Completed topics':'Temas concluídos'),
            trailing:Text(lessons.length.toString()),
          )),
          Card(child:ListTile(
            leading:const Icon(Icons.quiz,color:cyan),
            title:Text(english?'Assessments completed':'Avaliações realizadas'),
            trailing:Text(scores.length.toString()),
          )),
          Text(english?'Best results':'Melhores resultados',style:const TextStyle(fontSize:18,fontWeight:FontWeight.bold)),
          ...scores.entries.map((entry)=>ListTile(
            title:Text(quizProgressDisplayLabel(entry.key, english)),
            trailing:Text(entry.value.toString()+(english?' points':' pontos')),
          )),
          if(lessons.isEmpty&&scores.isEmpty)
            Text(english
              ?'No progress has been saved yet. Explore a topic or take a quiz.'
              :'Ainda não há progresso guardado. Explora um tema ou faz uma avaliação.'),
        ]);
      },
    );
  }
}
class SettingsScreen extends StatelessWidget {
  final bool dark;
  final String language;
  final VoidCallback onTheme;
  final ValueChanged<String> onLanguage;

  const SettingsScreen({
    super.key,
    required this.dark,
    required this.language,
    required this.onTheme,
    required this.onLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final english = isEnglish(context);
    return ListView(padding:const EdgeInsets.all(18),children:[
      Text(english?'Settings':'Definições',style:const TextStyle(fontSize:28,fontWeight:FontWeight.w900)),
      Text(english
          ?'Make ChemMaster work the way you study.'
          :'Personaliza a tua experiência de aprendizagem.'),
      const SizedBox(height:16),
      _SettingsSection(title:english?'APPEARANCE':'APARÊNCIA',children:[
        SwitchListTile(
          value:dark,
          onChanged:(_)=>onTheme(),
          secondary:const Icon(Icons.dark_mode_outlined,color:cyan),
          title:Text(english?'Dark mode':'Modo escuro'),
          subtitle:Text(dark
              ?(english?'Neon blue theme active':'Tema azul neon activo')
              :(english?'Light theme active':'Tema claro activo')),
        ),
        ListTile(
          leading:const Icon(Icons.palette_outlined,color:violet),
          title:Text(english?'Visual identity':'Identidade visual'),
          subtitle:const Text('Electric blue • Cyan • Violet'),
        ),
      ]),
      _SettingsSection(title:english?'LANGUAGE':'IDIOMA',children:[
        ListTile(
          leading:const Icon(Icons.translate,color:cyan),
          title:Text(english?'App language':'Idioma do aplicativo'),
          subtitle:Text(english
              ?'Choose the language for menus and tools.'
              :'Escolhe o idioma dos menus e das ferramentas.'),
          trailing:DropdownButtonHideUnderline(
            child:DropdownButton<String>(
              value:language,
              onChanged:(value){if(value!=null)onLanguage(value);},
              items:const [
                DropdownMenuItem(value:'pt',child:Text('Português')),
                DropdownMenuItem(value:'en',child:Text('English')),
              ],
            ),
          ),
        ),
      ]),
      _SettingsSection(title:english?'PREFERENCES':'PREFERÊNCIAS',children:[
        ListTile(
          leading:const Icon(Icons.offline_pin_outlined,color:cyan),
          title:Text(english?'Offline access':'Acesso offline'),
          subtitle:Text(english
              ?'The catalog, periodic table and core tools are available without internet.'
              :'O catálogo, a tabela periódica e as ferramentas essenciais funcionam sem Internet.'),
        ),
      ]),
      _SettingsSection(title:english?'DATA & PRIVACY':'DADOS E PRIVACIDADE',children:[
        ListTile(
          leading:const Icon(Icons.phone_android,color:cyan),
          title:Text(english?'Local storage':'Armazenamento local'),
          subtitle:Text(english
              ?'Your progress is stored on this device.'
              :'O teu progresso é guardado neste dispositivo.'),
        ),
        ListTile(
          leading:const Icon(Icons.delete_outline,color:Colors.orange),
          title:Text(english?'Clear progress':'Limpar progresso'),
          subtitle:Text(english
              ?'Delete completed topics and saved results.'
              :'Apagar temas concluídos e resultados guardados.'),
          onTap:()async{
            final confirmed=await showDialog<bool>(
              context:context,
              builder:(dialogContext)=>AlertDialog(
                title:Text(english?'Clear progress?':'Limpar progresso?'),
                content:Text(english
                    ?'This deletes completed topics and saved results on this device.'
                    :'Esta acção apaga os temas concluídos e os resultados guardados neste dispositivo.'),
                actions:[
                  TextButton(
                    onPressed:()=>Navigator.pop(dialogContext,false),
                    child:Text(english?'Cancel':'Cancelar'),
                  ),
                  FilledButton(
                    onPressed:()=>Navigator.pop(dialogContext,true),
                    child:Text(english?'Clear':'Limpar'),
                  ),
                ],
              ),
            );
            if(confirmed==true){
              await ProgressStore.clear();
              if(context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content:Text(english?'Progress cleared.':'Progresso apagado.')),
                );
              }
            }
          },
        ),
      ]),
      _SettingsSection(title:english?'ABOUT':'SOBRE',children:[
        ListTile(
          leading:const Icon(Icons.science_outlined,color:cyan),
          title:const Text('ChemMaster'),
          subtitle:Text(english?'Learn • Explore • Understand':'Aprender • Explorar • Compreender'),
        ),
        ListTile(
          leading:const Icon(Icons.public,color:cyan),
          title:Text(english?'For learners and teachers worldwide':'Para estudantes e professores de todo o mundo'),
          subtitle:Text(english
              ?'A topic-based chemistry toolkit. Its starter library includes examples from Mozambique and is not a complete national curriculum.'
              :'Ferramentas de Química organizadas por temas. A biblioteca inicial inclui exemplos de Moçambique e não representa um currículo nacional completo.'),
        ),
        ListTile(
          leading:const Icon(Icons.cast_for_education,color:cyan),
          title:Text(english?'Teacher toolkit':'Ferramentas para professores'),
          subtitle:Text(english?'Flexible lesson structure and classroom demonstrations':'Estrutura flexível de aulas e demonstrações em sala'),
          trailing:const Icon(Icons.chevron_right),
          onTap:()=>Navigator.push(context,neonRoute(const TeacherToolkitScreen())),
        ),
        ListTile(
          leading:const Icon(Icons.menu_book_outlined,color:cyan),
          title:Text(english?'Sources and scientific review':'Fontes e revisão científica'),
          subtitle:Text(english?'School textbooks and scientific references':'Manuais escolares e referências científicas'),
          trailing:const Icon(Icons.chevron_right),
          onTap:()=>Navigator.push(context,neonRoute(const SourcesScreen())),
        ),
        ListTile(
          leading:const Icon(Icons.info_outline,color:cyan),
          title:Text(english?'Beta 0.2.0 • Release candidate':'Beta 0.2.0 • Candidata a lançamento'),
          subtitle:Text(english?'In active testing; not yet a public release':'Em testes; ainda não é uma versão pública'),
        ),
      ]),
    ]);
  }
}
class _SettingsSection extends StatelessWidget {
  final String title;final List<Widget> children;
  const _SettingsSection({required this.title,required this.children});
  @override Widget build(BuildContext context)=>Padding(
    padding:const EdgeInsets.only(bottom:14),
    child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Padding(padding:const EdgeInsets.only(left:5,bottom:6),child:Text(title,style:const TextStyle(fontSize:11,letterSpacing:1.4,fontWeight:FontWeight.w900,color:cyan))),
      Card(child:Column(children:children)),
    ]),
  );
}
