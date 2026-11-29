class Lesson {
  final String id,title,summary,body,example;
  const Lesson(this.id,this.title,this.summary,this.body,this.example);
}
class CurriculumUnit {
  final String title; final List<Lesson> lessons;
  const CurriculumUnit(this.title,this.lessons);
}
class CurriculumClass {
  final String grade; final List<CurriculumUnit> units;
  const CurriculumClass(this.grade,this.units);
}
const mozambiqueCurriculum=<CurriculumClass>[
CurriculumClass('7.ª classe',[
CurriculumUnit('I — Introdução ao estudo da Química',[
Lesson('7-i-1','O que é a Química?','Conceito e objecto de estudo.','A Química é a ciência que estuda as substâncias, a sua composição, propriedades e transformações. Está presente nos alimentos, medicamentos, vestuário, produtos de limpeza, construção e combustíveis.','A ferrugem é uma transformação química que envolve o ferro e o oxigénio.'),
Lesson('7-i-2','História da Química','Da Alquimia à Química moderna.','A Química desenvolveu-se gradualmente a partir de práticas antigas, da Alquimia e da investigação experimental. A ciência moderna exige observação, medição, experiências e comunicação de resultados.','Uma investigação deve registar materiais, procedimento, observações e conclusão.'),
Lesson('7-i-3','Segurança e relatório experimental','Higiene, segurança e comunicação.','Nunca provar reagentes, não cheirar directamente, usar protecção adequada e seguir instruções do professor. Um relatório inclui título, objectivo, materiais, procedimento, observações, resultados e conclusão.','Uma experiência escolar só deve ser realizada com orientação docente.')
]),
CurriculumUnit('II — Matéria e suas propriedades',[
Lesson('7-ii-1','Matéria, corpo e objecto','Conceitos e propriedades gerais.','Matéria é tudo o que tem massa e ocupa espaço. Corpo é uma porção limitada de matéria; objecto é um corpo com utilidade. Propriedades gerais incluem massa, volume, inércia, impenetrabilidade, divisibilidade, elasticidade e compressibilidade.','Uma pedra é um corpo; uma pedra talhada para servir de peso pode ser um objecto.'),
Lesson('7-ii-2','Estados físicos e mudanças','Sólido, líquido e gasoso.','A matéria pode apresentar-se nos estados sólido, líquido e gasoso. Fusão, solidificação, vaporização, condensação e sublimação são mudanças físicas de estado.','O gelo funde e transforma-se em água líquida.'),
Lesson('7-ii-3','Substâncias e misturas','Substâncias puras e misturas.','Substâncias têm composição característica. Misturas combinam duas ou mais substâncias e podem ser homogéneas ou heterogéneas.','Água com sal dissolvido é uma mistura homogénea; água e óleo formam mistura heterogénea.'),
Lesson('7-ii-4','Separação de misturas','Métodos e aplicações quotidianas.','Catação, peneiração, decantação, filtração e separação magnética são usadas em misturas heterogéneas. Evaporação, cristalização e destilação simples podem separar componentes de misturas homogéneas.','A filtração pode separar areia da água; a evaporação pode recuperar sal de uma solução.')
]),
CurriculumUnit('III — Estrutura da matéria e reacções químicas',[
Lesson('7-iii-1','Átomo, elemento e molécula','Constituição e símbolos.','O átomo é constituído por núcleo e electrões. O número atómico identifica o elemento. Moléculas são agrupamentos de átomos ligados.','H2O representa uma molécula com dois átomos de hidrogénio e um de oxigénio.'),
Lesson('7-iii-2','Fórmulas e valência','Leitura e escrita de fórmulas simples.','Uma fórmula química representa os elementos e a proporção dos seus átomos. A valência ajuda a estabelecer fórmulas de compostos binários.','NaCl representa proporção 1:1 entre sódio e cloro.'),
Lesson('7-iii-3','Reacções e conservação da massa','Equações químicas e acerto.','Numa reacção química, reagentes transformam-se em produtos. A equação deve respeitar a conservação dos átomos: ajustam-se coeficientes, nunca os índices das fórmulas.','2H2 + O2 → 2H2O.'),
Lesson('7-iii-4','Tipos de reacções','Combinação, decomposição, exotérmica, endotérmica e redox.','As reacções podem ser classificadas pelo padrão de transformação e pela energia envolvida. Oxidação-redução envolve transferência de electrões ou alteração dos números de oxidação.','2H2O2 → 2H2O + O2 é uma decomposição.')
]),
CurriculumUnit('IV — Água e V — Soluções',[
Lesson('7-iv-1','Água, hidrogénio e oxigénio','Propriedades e importância.','A água é essencial à vida e participa em numerosos processos. Hidrogénio e oxigénio são elementos que formam a molécula de água.','A fórmula da água é H2O.'),
Lesson('7-v-1','Soluções e concentração','Soluto, solvente e concentração.','Uma solução é uma mistura homogénea. O solvente dissolve o soluto. A concentração expressa a quantidade de soluto numa dada quantidade de solução.','Concentração percentual em massa = massa do soluto / massa da solução × 100.')
])]),
CurriculumClass('8.ª classe',[
CurriculumUnit('I — Química no quotidiano',[
Lesson('8-i-1','Química e sociedade','Desenvolvimento sustentável e ambiente.','A Química contribui para saúde, agricultura, indústria e tratamento de água. O uso inadequado de substâncias pode causar poluição. Compostagem transforma resíduos orgânicos em material útil.','Separar resíduos e compostar matéria orgânica reduz o lixo enviado para deposição.')
]),
CurriculumUnit('II — Misturas',[
Lesson('8-ii-1','Separação e destilação','Métodos de separação e impacto social.','A escolha do método depende das propriedades dos componentes. A destilação simples e fraccionada permitem separar líquidos com base nas diferenças de volatilidade e pontos de ebulição.','A destilação fraccionada é usada para separar componentes de misturas de líquidos com pontos de ebulição próximos.')
]),
CurriculumUnit('III — Reacções químicas e velocidade das reacções',[
Lesson('8-iii-1','Reacções químicas','Evidências e equações.','Uma reacção química produz novas substâncias. Evidências podem incluir formação de gás, precipitado, mudança de cor ou variação de temperatura.','A equação química representa reagentes e produtos.'),
Lesson('8-iii-2','Cálculos químicos','Massa, quantidade de matéria e proporções.','A quantidade de matéria é medida em mol. A relação entre massa, massa molar e quantidade de matéria é n = m/M.','Para 18 g de água, com M ≈ 18 g/mol, n ≈ 1 mol.'),
Lesson('8-iii-3','Velocidade das reacções','Factores que influenciam a velocidade.','Concentração, temperatura, superfície de contacto e catalisadores podem alterar a velocidade de uma reacção.','Um sólido pulverizado tende a reagir mais depressa que um bloco do mesmo material, em condições comparáveis.')
]),
CurriculumUnit('IV — Estrutura atómica e tabela periódica',[
Lesson('8-iv-1','Estrutura atómica','Protões, neutrões e electrões.','O núcleo contém protões e neutrões; os electrões ocupam regiões em torno do núcleo. O número atómico é o número de protões.','Um átomo neutro de sódio tem 11 protões e 11 electrões.'),
Lesson('8-iv-2','Tabela periódica','Períodos, grupos e propriedades.','Os elementos estão organizados por número atómico. Elementos do mesmo grupo apresentam semelhanças químicas importantes.','Na e K pertencem ao grupo dos metais alcalinos.')
]),
CurriculumUnit('V — Ligação química',[
Lesson('8-v-1','Lewis e regra do octeto','Representação e tipos de ligação.','A ligação iónica envolve atracção entre iões; a covalente envolve partilha de pares de electrões; a metálica envolve electrões deslocalizados.','NaCl é predominantemente iónico; H2 é covalente.')
]),
CurriculumUnit('VI — Introdução às reacções de oxidação-redução',[
Lesson('8-vi-1','Oxidação e redução','Número de oxidação e combustíveis.','Oxidação e redução ocorrem simultaneamente. A combustão é uma transformação química que liberta energia.','Na formação de MgO, o magnésio é oxidado e o oxigénio é reduzido.')
])
]),
CurriculumClass('9.ª classe',[
CurriculumUnit('I — Principais classes de compostos inorgânicos',[
Lesson('9-u1-1','Óxidos: conceito, classificação e nomenclatura','Compostos binários, óxidos básicos, ácidos, neutros e anfóteros.','Óxidos são compostos binários formados por oxigénio e outro elemento. Podem ser classificados pelo seu comportamento químico: óxidos básicos ou metálicos, óxidos ácidos ou ametálicos, neutros e anfóteros. A nomenclatura usa o nome do elemento e, quando necessário, prefixos ou o número de oxidação.','CO₂ é dióxido de carbono; Na₂O é óxido de sódio; Fe₂O₃ é óxido de ferro (III).'),
Lesson('9-u1-2','Ácidos e bases','Conceitos de Arrhenius, composição e nomenclatura.','No modelo de Arrhenius, ácidos em água aumentam a concentração de H⁺/H₃O⁺ e bases como os hidróxidos fornecem OH⁻. Os ácidos podem ser hidrácidos ou oxácidos; a nomenclatura depende da composição e do número de oxigénios.','HCl é ácido clorídrico; H₂SO₄ é ácido sulfúrico; NaOH é hidróxido de sódio.'),
Lesson('9-u1-3','Indicadores, sais e neutralização','Identificação ácido-base e reacções das funções inorgânicas.','Indicadores mudam de cor conforme o meio. Sais são compostos iónicos constituídos por catiões e aniões. A neutralização completa de um ácido por uma base pode formar sal e água; a proporção dos reagentes também pode originar sais ácidos.','H₂SO₄ + 2NaOH → Na₂SO₄ + 2H₂O; H₂SO₄ + NaOH → NaHSO₄ + H₂O.'),
Lesson('9-u1-4','Indicadores ácido-base','Tornassol, alaranjado de metilo, fenolftaleína e indicador universal.','Os indicadores ajudam a identificar o carácter ácido ou básico das soluções por mudança de cor. Um ácido avermelha o papel azul de tornassol; a fenolftaleína mantém-se incolor em meio ácido e neutro e adquire cor rosa em meio básico.','Uma solução que torna rosa a fenolftaleína apresenta carácter básico.'),
Lesson('9-u1-5','Relações entre óxidos, ácidos, bases e sais','Reacções características e escrita de equações químicas.','Óxidos básicos podem reagir com ácidos formando sal e água; óxidos ácidos podem reagir com bases formando sal e água. Alguns óxidos reagem com água e originam soluções ácidas ou básicas. A previsão deve considerar a classe do composto e as condições.','CaO + 2HCl → CaCl₂ + H₂O; CO₂ + 2NaOH → Na₂CO₃ + H₂O.')
]),
CurriculumUnit('II — Estrutura atómica e tabela periódica',[
Lesson('9-u2-1','Número atómico, número de massa e partículas','Protões, neutrões, electrões e representação nuclear.','O número atómico Z é o número de protões e identifica o elemento. O número de massa A é a soma dos protões e neutrões. Num átomo neutro, o número de electrões é igual a Z. A relação correcta é A = Z + N; por isso, N = A − Z e Z = A − N.','Um átomo de cloro-35 tem Z = 17, A = 35 e N = 35 − 17 = 18.'),
Lesson('9-u2-2','Isótopos: descoberta e cálculo','Átomos com o mesmo Z e diferentes números de massa.','Isótopos são átomos do mesmo elemento que têm o mesmo número de protões, mas números diferentes de neutrões. Assim, possuem o mesmo Z e diferentes A. Não confundas número de massa, que é inteiro para um nuclídeo, com a massa atómica relativa, que pode ser uma média ponderada.','Cloro-35 e cloro-37 são isótopos: ambos têm 17 protões, mas têm 18 e 20 neutrões, respectivamente.'),
Lesson('9-u2-3','Distribuição electrónica e propriedades periódicas','Camadas, grupos, períodos e tendências periódicas.','A distribuição electrónica por níveis ajuda a relacionar a posição do elemento com os electrões de valência. O número de níveis ocupados indica o período; os electrões de valência ajudam a explicar semelhanças dentro de um grupo. Ao longo de um período e ao descer um grupo, várias propriedades variam de modo regular.','O cloro tem Z = 17 e distribuição por camadas 2:8:7; pertence ao grupo 17 e ao período 3.'),
Lesson('9-u2-4','Tendências periódicas','Raio atómico, carácter metálico e electronegatividade.','A posição na tabela periódica ajuda a comparar propriedades. Em geral, o raio atómico aumenta ao descer um grupo e diminui da esquerda para a direita num período. O carácter metálico tende a aumentar para baixo e para a esquerda; a electronegatividade tende a aumentar para cima e para a direita. São tendências gerais, não regras sem excepções.','O flúor apresenta electronegatividade elevada; metais alcalinos estão no lado esquerdo da tabela.')
]),
CurriculumUnit('III — Ligação química',[
Lesson('9-u3-1','Electrões de valência e estruturas de Lewis','Regra do octeto e representação dos electrões externos.','Os electrões da camada mais externa são chamados electrões de valência. As estruturas de Lewis representam esses electrões e ajudam a interpretar como os átomos podem perder, ganhar ou partilhar electrões. A regra do octeto é um modelo introdutório, não uma regra universal sem excepções.','O oxigénio tem seis electrões de valência; o sódio tem um.'),
Lesson('9-u3-2','Iões e ligação iónica','Catiões, aniões, transferência de electrões e redes iónicas.','Um ião é uma partícula com carga eléctrica. Catiões formam-se quando há perda de electrões; aniões, quando há ganho. A ligação iónica resulta da atracção electrostática entre iões de cargas opostas, normalmente após transferência de electrões entre metal e ametal.','Na perde um electrão e forma Na⁺; Cl ganha um electrão e forma Cl⁻; os iões formam NaCl.'),
Lesson('9-u3-3','Ligações covalente e metálica','Partilha de electrões, polaridade e propriedades dos materiais.','Na ligação covalente, os átomos partilham pares de electrões; as ligações podem ser simples, duplas ou triplas. Na ligação metálica, electrões de valência deslocalizados contribuem para a coesão e a condução eléctrica.','H₂ apresenta ligação covalente simples; O₂, dupla; N₂, tripla. Metais como cobre conduzem corrente eléctrica.'),
Lesson('9-u3-4','Polaridade da ligação covalente','Electronegatividade e distribuição desigual dos electrões.','Quando dois átomos partilham electrões de forma aproximadamente igual, a ligação é apolar. Quando a diferença de electronegatividade provoca partilha desigual, a ligação é polar. A polaridade da molécula depende também da sua geometria.','H₂ é uma molécula apolar; HCl tem uma ligação covalente polar.')
]),
CurriculumUnit('IV — Cloro e elementos do grupo VII da tabela periódica',[
Lesson('9-u4-1','Halogéneos e propriedades do cloro','Grupo 17, moléculas diatómicas e halogenetos.','Os halogéneos pertencem ao grupo 17 e incluem flúor, cloro, bromo e iodo. As substâncias simples mais comuns apresentam moléculas X₂. O cloro reage com metais formando cloretos e com hidrogénio formando cloreto de hidrogénio.','H₂ + Cl₂ → 2HCl; 2Fe + 3Cl₂ → 2FeCl₃.'),
Lesson('9-u4-2','Cloro em água e soluções; identificação de halogenetos','Reacções características, precipitação e segurança conceptual.','O cloro pode reagir reversivelmente com água formando HClO e HCl, e com solução diluída de NaOH pode produzir hipoclorito e cloreto. Iões halogeneto podem ser identificados por reacção de precipitação com nitrato de prata, com cores características.','AgNO₃ + NaCl → AgCl↓ + NaNO₃; o AgCl é um precipitado branco.'),
Lesson('9-u4-3','Oxidação-redução, Nox e quantidade de matéria','Regras do número de oxidação, Avogadro e volume molar.','Numa reacção redox há alteração dos números de oxidação: oxidação corresponde a aumento de Nox e redução a diminuição. O número de Avogadro é aproximadamente 6,022 × 10²³ entidades por mol. O volume molar dos gases só deve ser usado com condições de temperatura e pressão declaradas.','Zn + Cu²⁺ → Zn²⁺ + Cu: o zinco oxida-se e o cobre(II) reduz-se.'),
Lesson('9-u4-4','Identificação de iões halogeneto','Reacções de precipitação com nitrato de prata.','Iões cloreto, brometo e iodeto podem formar precipitados de halogenetos de prata ao reagirem com Ag⁺. As cores ajudam a distinguir os produtos, mas a observação deve ser interpretada juntamente com outros dados.','Ag⁺ + Cl⁻ → AgCl(s), precipitado branco; AgBr é creme e AgI amarelo.'),
Lesson('9-u4-5','Mol, constante de Avogadro e volume molar','Relações entre número de partículas, quantidade de matéria e volume gasoso.','Um mol contém aproximadamente 6,022 × 10²³ entidades elementares. A relação n = N/NA converte número de partículas em quantidade de matéria. Para gases, o volume molar depende da temperatura e pressão: o valor 22,4 L/mol só se aplica às condições de referência indicadas no exercício.','3,011 × 10²³ moléculas correspondem a 0,5 mol; a CNTP escolar de 273 K e 1 atm, 1 mol de gás ideal ocupa cerca de 22,4 L.')
]),
CurriculumUnit('V — Enxofre e elementos do grupo VI da tabela periódica',[
Lesson('9-u5-1','Grupo 16 e enxofre','Calcogéneos, propriedades e reacções do enxofre.','O grupo 16 é conhecido como grupo dos calcogéneos e os seus elementos têm seis electrões de valência no modelo escolar. O enxofre forma substâncias simples e reage com oxigénio e metais, originando compostos como SO₂ e sulfuretos.','S + O₂ → SO₂; Zn + S → ZnS.'),
Lesson('9-u5-2','Óxidos, ácido sulfúrico e sulfatos','SO₂, SO₃, H₂SO₄ e reacções características.','O dióxido de enxofre pode originar ácido sulfuroso em água; o trióxido de enxofre é o anidrido do ácido sulfúrico. O H₂SO₄ reage com bases e óxidos básicos formando sulfatos; com carbonatos pode libertar CO₂.','Ba(OH)₂ + H₂SO₄ → BaSO₄↓ + 2H₂O.'),
Lesson('9-u5-3','Sulfuretos, sulfitos e sulfatos','Compostos de enxofre, nomenclatura e aplicações.','Os compostos de enxofre distinguem-se pelo anião: sulfureto contém S²⁻, sulfito contém SO₃²⁻ e sulfato contém SO₄²⁻. O dióxido de enxofre pode originar ácido sulfuroso em água; o trióxido de enxofre está associado ao ácido sulfúrico.','Na₂S é sulfureto de sódio; Na₂SO₃ é sulfito de sódio; Na₂SO₄ é sulfato de sódio.')
]),
CurriculumUnit('VI — Nitrogénio e elementos do grupo V da tabela periódica',[
Lesson('9-u6-1','Grupo 15 e nitrogénio','Elementos do grupo, N₂ e formação de amoníaco.','O grupo 15 inclui N, P, As, Sb e Bi. O nitrogénio molecular N₂ é relativamente pouco reactivo à temperatura ambiente; em condições industriais adequadas reage reversivelmente com hidrogénio para formar amoníaco.','N₂ + 3H₂ ⇌ 2NH₃.'),
Lesson('9-u6-2','Amoníaco, óxidos de nitrogénio e nitratos','Propriedades, reacções e nomenclatura de compostos de nitrogénio.','O amoníaco NH₃ reage com ácidos formando sais de amónio. Óxidos como NO e NO₂ participam em transformações atmosféricas e reacções com água. Os sais do ácido nítrico são nitratos; a nomenclatura e o Nox ajudam a interpretar as suas fórmulas.','NH₃ + HCl → NH₄Cl; 2NO + O₂ → 2NO₂.'),
Lesson('9-u6-3','Ácido nítrico, nitratos e aplicações do nitrogénio','Óxidos, nomenclatura e sais de nitrato.','O ácido nítrico HNO₃ é um oxácido importante; os seus sais contêm o anião nitrato NO₃⁻. Óxidos de nitrogénio participam em reacções atmosféricas e podem contribuir para a formação de ácidos. Os nitratos são usados em fertilizantes, mas o seu uso excessivo pode contaminar águas.','HNO₃ + KOH → KNO₃ + H₂O; KNO₃ é nitrato de potássio.')
]),
    ]),
CurriculumClass('10.ª classe',[
CurriculumUnit('I — Carbono e elementos do grupo IVA',[
Lesson('10-u1-1','Grupo 14 e propriedades do carbono','Distribuição electrónica, tendências periódicas e valência.','O grupo 14 inclui carbono, silício, germânio, estanho e chumbo. O carbono tem quatro electrões de valência e pode formar quatro ligações covalentes, incluindo ligações consigo próprio, originando grande diversidade estrutural.','O carbono tem Z = 6 e distribuição por camadas 2:4.'),
Lesson('10-u1-2','Alotropia do carbono','Diamante, grafite e materiais carbonosos.','Alótropos são formas diferentes de um mesmo elemento no estado simples. No diamante, cada carbono liga-se a quatro vizinhos numa rede tridimensional; na grafite, os átomos formam camadas com electrões deslocalizados, explicando propriedades distintas.','O diamante é muito duro e isolador; a grafite é macia e conduz electricidade ao longo das camadas.'),
Lesson('10-u1-3','Óxidos de carbono, carbonatos e silício','CO, CO₂, ácido carbónico, carbonatos e materiais de silício.','O carbono forma CO e CO₂ em condições diferentes de oxidação. O dióxido de carbono pode dissolver-se em água e relacionar-se com o sistema ácido carbónico/hidrogenocarbonato/carbonato. Compostos de silício são importantes no vidro, cimento e cerâmica.','CO₂ + H₂O ⇌ H₂CO₃; CaO + CO₂ → CaCO₃.'),
Lesson('10-u1-4','Monóxido e dióxido de carbono','Formação, propriedades e impacto ambiental.','O monóxido de carbono CO pode formar-se em combustão incompleta e é tóxico porque interfere com o transporte de oxigénio no sangue. O dióxido de carbono CO₂ forma-se na combustão completa e participa no ciclo do carbono e no efeito de estufa.','2C + O₂ → 2CO representa uma combustão incompleta; C + O₂ → CO₂ representa a combustão completa.'),
Lesson('10-u1-5','Silício, vidro, cimento e cerâmica','Ocorrência, propriedades e aplicações dos compostos de silício.','O silício é abundante na crosta terrestre sobretudo em silicatos e sílica. O dióxido de silício e outros materiais minerais são matérias-primas importantes na produção de vidro, cimento e cerâmica.','A sílica é representada por SiO₂ e está presente em areia e quartzo.')
]),
CurriculumUnit('II — Introdução ao estudo da Química Orgânica',[
Lesson('10-u2-1','O que estuda a Química Orgânica?','História, importância e compostos de carbono.','A Química Orgânica estuda a estrutura, propriedades e reacções de muitos compostos de carbono. Existem excepções classificadas como inorgânicas, como CO, CO₂, carbonatos e alguns compostos simples de carbono. A área é importante na saúde, agricultura, alimentos e materiais.','Ureia pode ser sintetizada em laboratório a partir de cianato de amónio; CO₂ é um composto de carbono classificado como inorgânico.'),
Lesson('10-u2-2','Tipos de fórmulas químicas','Fórmulas molecular, estrutural e racional.','A fórmula molecular indica o número de átomos de cada elemento; a estrutural mostra como os átomos se ligam; a fórmula racional ou semidesenvolvida agrupa partes da estrutura para simplificar a representação.','Butano: fórmula molecular C₄H₁₀; fórmula racional CH₃–CH₂–CH₂–CH₃.'),
Lesson('10-u2-3','Cadeias carbónicas e funções orgânicas','Classificação das cadeias, tipos de carbono e grupos funcionais.','As cadeias carbónicas podem ser abertas ou fechadas, normais ou ramificadas, saturadas ou insaturadas, homogéneas ou heterogéneas. As propriedades de muitas moléculas dependem dos grupos funcionais presentes.','Uma cadeia com ligação C=C é insaturada; o grupo –OH é característico dos álcoois quando ligado a carbono saturado.'),
Lesson('10-u2-4','Classificação das cadeias carbónicas','Cadeias abertas, fechadas, saturadas, insaturadas e ramificadas.','As cadeias podem ser abertas ou cíclicas, normais ou ramificadas. São saturadas quando não possuem ligações múltiplas entre carbonos e insaturadas quando contêm pelo menos uma ligação dupla ou tripla. Podem ainda ser homogéneas ou heterogéneas, consoante a presença de heteroátomos na cadeia.','Propano tem cadeia aberta e saturada; propeno tem cadeia aberta e insaturada; ciclo-hexano tem cadeia fechada.')
]),
CurriculumUnit('III — Hidrocarbonetos',[
Lesson('10-u3-1','Alcanos, alcenos e alcinos','Classificação, fórmulas gerais e séries homólogas.','Hidrocarbonetos contêm apenas carbono e hidrogénio. Alcanos acíclicos saturados seguem CₙH₂ₙ₊₂; alcenos acíclicos com uma dupla ligação seguem CₙH₂ₙ; alcinos acíclicos com uma tripla ligação seguem CₙH₂ₙ₋₂.','Metano CH₄, eteno C₂H₄ e etino C₂H₂ são exemplos das três famílias.'),
Lesson('10-u3-2','Nomenclatura e isomeria dos hidrocarbonetos','Regras IUPAC, cadeias ramificadas e estruturas isómeras.','Na nomenclatura, escolhe-se a cadeia principal adequada, numera-se para dar os menores localizadores e identifica-se a posição das ligações múltiplas e ramificações. Isómeros têm a mesma fórmula molecular, mas estruturas diferentes.','Butano e 2-metilpropano têm fórmula molecular C₄H₁₀, mas estruturas distintas.'),
Lesson('10-u3-3','Reacções e fontes dos hidrocarbonetos','Combustão, adição, substituição, petróleo, gás e aromáticos.','Alcanos podem sofrer combustão e substituição; alcenos e alcinos podem sofrer reacções de adição. Petróleo bruto e gás natural são fontes de hidrocarbonetos. O benzeno é aromático e exige cuidados especiais devido à toxicidade.','Na combustão completa do metano: CH₄ + 2O₂ → CO₂ + 2H₂O.'),
Lesson('10-u3-4','Metano, eteno e etino: propriedades e aplicações','Exemplos representativos de alcanos, alcenos e alcinos.','O metano é o alcano mais simples e o principal componente do gás natural. O eteno é um alceno importante na indústria de polímeros; o etino ou acetileno é um alcino usado em processos industriais específicos. As propriedades dependem do tipo de ligação e da estrutura.','CH₄ é metano; C₂H₄ é eteno; C₂H₂ é etino.'),
Lesson('10-u3-5','Petróleo, gás natural e CFCs','Fontes naturais de hidrocarbonetos e consequências ambientais.','O petróleo bruto é uma mistura complexa de hidrocarbonetos separada em fracções por destilação fraccionada. O gás natural contém sobretudo metano. Alguns clorofluorocarbonetos (CFCs) contribuem para a destruição catalítica do ozono estratosférico.','Gasolina, querosene e gasóleo são fracções do petróleo com intervalos de ebulição diferentes.'),
Lesson('10-u3-6','Hidrocarbonetos aromáticos e benzeno','Estrutura do anel aromático e nomenclatura dos derivados.','O benzeno C₆H₆ é um hidrocarboneto aromático com estrutura cíclica conjugada. Os seus derivados são nomeados considerando os substituintes e as suas posições no anel. O benzeno é tóxico e exige controlo rigoroso de exposição.','Metilbenzeno (tolueno) é um derivado do benzeno com um grupo metilo.')
]),
CurriculumUnit('IV — Álcoois e fenóis',[
Lesson('10-u4-1','Álcoois: grupo funcional e classificação','Grupo hidroxilo, álcool primário, secundário e terciário.','Álcoois possuem um ou mais grupos hidroxilo –OH ligados a carbonos saturados. Podem ser classificados pelo tipo de carbono ligado ao –OH e pelo número de grupos hidroxilo.','Etanol CH₃CH₂OH é um álcool primário; propan-2-ol é secundário; glicerol é um triálcool.'),
Lesson('10-u4-2','Nomenclatura e propriedades dos álcoois','Sufixo -ol, pontes de hidrogénio, oxidação e aplicações.','Na nomenclatura IUPAC usa-se o sufixo -ol e indica-se a posição do grupo hidroxilo. As pontes de hidrogénio influenciam propriedades físicas. Álcoois primários podem oxidar-se a aldeídos e depois a ácidos; secundários podem oxidar-se a cetonas.','Etanol pode ser oxidado a etanal e, em condições apropriadas, a ácido etanoico.'),
Lesson('10-u4-3','Fenóis e diferença entre álcoois','Hidroxilo ligado a anel aromático e aplicações.','Fenóis têm um ou mais grupos hidroxilo directamente ligados a um anel aromático; não são classificados como álcoois. A posição dos substituintes influencia a nomenclatura e as propriedades.','Fenol é C₆H₅OH; no etanol, o grupo –OH está ligado a carbono saturado e não a um anel aromático.'),
Lesson('10-u4-4','Metanol e etanol: obtenção, propriedades e riscos','Álcoois simples e aplicações quotidianas e industriais.','O metanol e o etanol são álcoois de baixa massa molecular, mas têm riscos e aplicações diferentes. O metanol é altamente tóxico; o etanol é usado como solvente e combustível, além de estar presente em bebidas alcoólicas. A ingestão de metanol pode causar lesões graves e cegueira.','Metanol CH₃OH; etanol CH₃CH₂OH.'),
Lesson('10-u4-5','Poliálcoois e glicerol','Mais de um grupo hidroxilo e propriedades físicas.','Poliálcoois possuem dois ou mais grupos hidroxilo. O etilenoglicol é um diálcool e o glicerol é um triálcool. Vários grupos –OH favorecem ligações de hidrogénio e influenciam a viscosidade e a solubilidade.','Glicerol ou propano-1,2,3-triol tem três grupos –OH.')
]),
CurriculumUnit('V — Aldeídos e cetonas',[
Lesson('10-u5-1','Grupos carbonilo: aldeídos e cetonas','Identificação estrutural e nomenclatura.','Aldeídos possuem o grupo terminal –CHO; cetonas têm um grupo carbonilo C=O ligado a dois átomos de carbono. Na nomenclatura escolar, aldeídos usam o sufixo -al e cetonas usam -ona.','Metanal HCHO e etanal CH₃CHO são aldeídos; propanona CH₃COCH₃ é uma cetona.'),
Lesson('10-u5-2','Propriedades, obtenção e aplicações','Oxidação de álcoois e exemplos quotidianos.','A oxidação moderada de álcoois primários pode originar aldeídos; a oxidação de álcoois secundários pode originar cetonas. Estes compostos são usados como matérias-primas e solventes, mas alguns exigem controlo rigoroso devido à toxicidade.','A oxidação do etanol pode formar etanal; a do propan-2-ol pode formar propanona.'),
Lesson('10-u5-3','Isomeria e comparação entre aldeídos e cetonas','Isomeria de função, nomenclatura e propriedades.','Aldeídos e cetonas podem apresentar isomeria de função: compostos com a mesma fórmula molecular pertencem a funções diferentes. A posição do grupo carbonilo distingue as duas famílias e influencia as suas propriedades.','Propanal e propanona têm a fórmula molecular C₃H₆O, mas são aldeído e cetona, respectivamente.')
]),
CurriculumUnit('VI — Ácidos carboxílicos e ésteres',[
Lesson('10-u6-1','Ácidos carboxílicos','Grupo carboxilo, nomenclatura e propriedades.','Ácidos carboxílicos possuem o grupo funcional –COOH e podem ser nomeados com o sufixo -oico. A acidez e as propriedades físicas dependem da estrutura e das interacções intermoleculares.','Ácido etanoico CH₃COOH é o principal ácido do vinagre.'),
Lesson('10-u6-2','Ésteres, gorduras, sabões e detergentes','Esterificação, glicéridos e saponificação conceptual.','Ésteres podem formar-se a partir de ácidos carboxílicos e álcoois. Glicéridos são ésteres derivados do glicerol e de ácidos gordos. Na saponificação, triglicéridos reagem com uma base e originam sais de ácidos gordos e glicerol.','A reacção geral com NaOH pode ser representada por triglicérido + 3NaOH → 3RCOONa + glicerol; R representa cadeias variáveis.'),
Lesson('10-u6-3','Esterificação e propriedades dos ésteres','Formação, nomenclatura, propriedades e aplicações.','Uma esterificação típica ocorre entre um ácido carboxílico e um álcool, formando éster e água, frequentemente com catalisador ácido. Muitos ésteres têm odores característicos e são usados em aromas, fragrâncias e como solventes.','Ácido etanoico + etanol ⇌ etanoato de etilo + água.'),
Lesson('10-u6-4','Glicéridos, sabões e detergentes','Gorduras, óleos, saponificação e acção de limpeza.','Triglicéridos são ésteres formados a partir do glicerol e de três ácidos gordos. A hidrólise alcalina (saponificação) produz glicerol e sais de ácidos gordos, que são sabões. Detergentes sintéticos podem funcionar em águas duras de forma diferente dos sabões.','Triglicérido + 3NaOH → glicerol + 3RCOONa; R representa cadeias de ácidos gordos.')
]),
    ]),
CurriculumClass('11.ª classe',[
CurriculumUnit('I — Estrutura atómica',[
Lesson('11-i-1','Modelos atómicos e mecânica quântica','Partículas fundamentais e modelos.','O estudo da estrutura atómica aborda protões, neutrões e electrões, radioactividade, experiência de Rutherford, postulados de Bohr e introdução à mecânica quântica.','O número atómico corresponde ao número de protões do núcleo.')
]),
CurriculumUnit('II — Tabela periódica',[
Lesson('11-ii-1','Lei periódica e propriedades','Organização e tendências periódicas.','A tabela periódica moderna organiza os elementos por número atómico. As propriedades periódicas variam ao longo dos períodos e grupos e ajudam a explicar o comportamento químico.','Elementos do mesmo grupo tendem a apresentar semelhanças químicas.')
]),
CurriculumUnit('III — Ligação química',[
Lesson('11-iii-1','Ligações e estrutura de Lewis','Ligação iónica, covalente e metálica.','A ligação química pode ser iónica, covalente ou metálica. As estruturas de Lewis representam electrões de valência e ajudam a interpretar ligações.','NaCl é um exemplo de composto predominantemente iónico; H2 apresenta ligação covalente.')
]),
CurriculumUnit('IV — Classes principais dos compostos inorgânicos',[
Lesson('11-iv-1','Óxidos, ácidos, bases e sais','Nomenclatura e propriedades.','As funções inorgânicas incluem óxidos, ácidos, bases e sais. A classificação, nomenclatura e reacções típicas permitem prever produtos em transformações químicas.','HCl + KOH → KCl + H2O é uma neutralização.')
]),
CurriculumUnit('V — Soluções',[
Lesson('11-v-1','Concentração e diluição','Tipos de solução e cálculos.','As soluções podem ser descritas por diferentes formas de concentração. Na diluição, a quantidade de soluto permanece constante: C1V1 = C2V2, para unidades compatíveis.','Uma solução de 2 mol/L diluída de 50 mL para 100 mL passa a 1 mol/L.')
]),
CurriculumUnit('VI — Termoquímica',[
Lesson('11-vi-1','Energia nas reacções','Entalpia e efeito energético.','As reacções podem ser exotérmicas ou endotérmicas. A variação de entalpia representa a energia transferida sob pressão constante.','Uma reacção exotérmica apresenta variação de entalpia negativa.')
])
]),
    ]),
CurriculumClass('12.ª classe',[
CurriculumUnit('I — Cinética química',[
Lesson('12-i-1','Velocidade e mecanismo de reacção','Lei da velocidade e factores.','A cinética estuda a velocidade das reacções, os mecanismos e as leis de velocidade. A concentração e a temperatura podem afectar a rapidez das transformações.','A velocidade média pode ser calculada pela variação de concentração dividida pelo intervalo de tempo.')
]),
CurriculumUnit('II — Equilíbrio químico',[
Lesson('12-ii-1','Equilíbrio e constante','Equilíbrio dinâmico e Kc/Kp.','No equilíbrio dinâmico, as velocidades directa e inversa são iguais. A constante de equilíbrio relaciona as concentrações ou pressões parciais dos participantes, conforme a expressão aplicável.','Para aA + bB ⇌ cC, Kc = [C]^c / ([A]^a[B]^b), omitindo sólidos e líquidos puros.')
]),
CurriculumUnit('III — Equilíbrio químico em solução aquosa',[
Lesson('12-iii-1','Ácidos, bases e pH','Brønsted-Lowry, Ka, Kb, Kw e tampões.','A teoria de Brønsted-Lowry define ácido como dador de protões e base como aceitador. O estudo inclui Ka, Kb, Kw, pH, pOH, soluções tampão, indicadores, solubilidade e titulação.','A 25 °C, pH = −log[H3O+] e pH + pOH = 14, em condições usuais.')
]),
CurriculumUnit('IV — Reacções redox e electroquímica',[
Lesson('12-iv-1','Oxidação-redução','Número de oxidação e semi-equações.','Reacções redox envolvem transferência de electrões e variação dos números de oxidação. O acerto pode usar semi-equações ou variação do número de oxidação.','Numa pilha galvânica, a oxidação ocorre no ânodo e a redução no cátodo.'),
Lesson('12-iv-2','Células electroquímicas','Pilha, força electromotriz e electrólise.','A electroquímica estuda células galvânicas e electrolíticas. A pilha converte energia química em eléctrica; a electrólise utiliza energia eléctrica para provocar uma reacção não espontânea.','A pilha de Daniell é um exemplo clássico de célula galvânica.')
]),
CurriculumUnit('V — Química orgânica',[
Lesson('12-v-1','Funções orgânicas e biomoléculas','Revisão e aprofundamento.','O estudo inclui hidrocarbonetos, álcoois, fenóis, éteres, aldeídos, cetonas, ácidos carboxílicos, ésteres, aminas, amidas, lípidos, aminoácidos, proteínas, carboidratos e polímeros sintéticos.','As proteínas são macromoléculas formadas por aminoácidos ligados por ligações peptídicas.')
])
])
];
