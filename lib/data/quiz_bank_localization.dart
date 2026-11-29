import 'quiz_bank.dart';
import 'curriculum_localization.dart';

class QuizTranslation {
  final String prompt;
  final List<String> options;
  final String explanation;
  const QuizTranslation(this.prompt, this.options, this.explanation);
}

const englishQuiz = <String, QuizTranslation>{
  'q1': QuizTranslation('What is the chemical formula for water?',['H₂O','CO₂','O₂','NaCl'],'A water molecule contains two hydrogen atoms and one oxygen atom.'),
  'q2': QuizTranslation('Which equation correctly balances the formation of water?',['H₂ + O₂ → H₂O','2H₂ + O₂ → 2H₂O','H₂ + 2O₂ → H₂O','2H₂ + 2O₂ → H₂O'],'There are four hydrogen atoms and two oxygen atoms on each side.'),
  'q3': QuizTranslation('Water and oil form which type of mixture?',['Homogeneous','Heterogeneous','Pure substance','Element'],'The two visible phases are distinct.'),
  'q4': QuizTranslation('The atomic number corresponds to the number of:',['Neutrons','Protons','Molecules','Shells'],'The number of protons identifies the chemical element.'),
  'q5': QuizTranslation('Which expression relates amount of substance, mass and molar mass?',['n = m/M','n = m × M','M = n/m','m = n/M'],'The amount of substance is mass divided by molar mass.'),
  'q6': QuizTranslation('Which type of bond predominates in sodium chloride?',['Covalent','Metallic','Ionic','Nuclear'],'NaCl is formed from Na⁺ and Cl⁻ ions.'),
  'q7': QuizTranslation('What products form from HCl + KOH?',['KCl + H₂O','KOH + Cl₂','H₂ + KCl','K₂O + HCl'],'Hydrochloric acid and potassium hydroxide form potassium chloride and water.'),
  'q8': QuizTranslation('What is the name of KOH?',['Potassium oxide','Potassium acid','Potassium hydroxide','Potassium chloride'],'KOH is potassium hydroxide.'),
  'q9': QuizTranslation('Which formula represents ethene?',['C₂H₆','C₂H₄','C₂H₂','CH₄'],'Ethene is an alkene with one C=C double bond.'),
  'q10': QuizTranslation('Fe₂O₃ is called:',['Iron(III) oxide','Iron acid','Iron hydroxide','Iron chloride'],'Oxygen has oxidation number −2; iron is +3 in this compound.'),
  'q11': QuizTranslation('In 2H₂ + O₂ → 2H₂O, what is the H₂:O₂ mole ratio?',['1:1','2:1','1:2','2:2'],'The coefficients show a ratio of 2 mol H₂ to 1 mol O₂.'),
  'q12': QuizTranslation('What is the formula for sulfur dioxide?',['SO','SO₂','SO₃','H₂S'],'The prefix di- indicates two oxygen atoms: SO₂.'),
  'q13': QuizTranslation('Which functional group characterises alcohols?',['Carboxyl','Hydroxyl','Aldehyde','Ester'],'Alcohols contain a hydroxyl group attached to a saturated carbon.'),
  'q14': QuizTranslation('The atomic number of an element indicates the number of:',['Neutrons','Protons','Energy levels','Isotopes'],'The number of protons defines the identity of the element.'),
  'q15': QuizTranslation('Which bond involves sharing pairs of electrons?',['Ionic','Covalent','Metallic','Nuclear'],'In a covalent bond, atoms share electron pairs.'),
  'q16': QuizTranslation('A 2 mol/L solution is diluted from 50 mL to 100 mL. What is the final concentration?',['0.5 mol/L','1 mol/L','2 mol/L','4 mol/L'],'C₂ = C₁ × V₁ / V₂ = 2 × 50 / 100 = 1 mol/L.'),
  'q17': QuizTranslation('An exothermic reaction generally has:',['Positive ΔH','Negative ΔH','ΔH equal to zero','No energy exchange'],'An exothermic reaction releases energy and has a negative ΔH.'),
  'q18': QuizTranslation('Which factor can increase the rate of many reactions?',['Lowering temperature','Increasing temperature','Removing a reactant','Reducing surface area'],'Increasing temperature tends to increase the frequency of effective collisions.'),
  'q19': QuizTranslation('At dynamic equilibrium, the forward and reverse reaction rates are:',['Zero','Equal','Always different','Unrelated'],'The reactions continue, but the forward and reverse rates are equal.'),
  'q20': QuizTranslation('At 25 °C, which relationship is usually valid in a dilute aqueous solution?',['pH + pOH = 7','pH + pOH = 14','pH = pOH always','pH × pOH = 14'],'At 25 °C, the ionic product of water gives pH + pOH = 14.'),
  'q21': QuizTranslation('In a galvanic cell, oxidation occurs at the:',['Cathode','Anode','Electrolyte only','Salt bridge'],'The anode is the electrode where oxidation occurs.'),
  'q22': QuizTranslation('Proteins are natural polymers made from:',['Monosaccharides','Amino acids','Fatty acids','Nucleotides'],'Proteins are chains of amino acids joined by peptide bonds.'),

  'q23': QuizTranslation('What is the correct relationship between mass number A, atomic number Z and neutron number N?',['A = Z − N','A = Z + N','N = A + Z','Z = A + N'],'Mass number counts nucleons: protons plus neutrons.'),
  'q24': QuizTranslation('Chlorine-37 has atomic number Z = 17. How many neutrons does it have?',['17','20','37','54'],'Subtract the atomic number from the mass number: N = 37 − 17 = 20 neutrons.'),
  'q25': QuizTranslation('Two atoms are isotopes when they have:',['The same A and different Z','The same Z and different A','Always the same number of neutrons','The same number of electrons and mass'],'Isotopes belong to the same element: they have the same number of protons and different mass numbers.'),
  'q26': QuizTranslation('Carbon-12 and carbon-14 both have:',['6 protons','12 protons','14 neutrons','The same mass'],'Carbon has Z = 6; the number of protons remains the same in its isotopes.'),
  'q27': QuizTranslation('What is the shell distribution of a neutral chlorine atom (Z = 17)?',['2:8:7','2:7:8','8:8:1','2:6:9'],'Its 17 electrons are distributed as 2 in the first shell, 8 in the second and 7 in the third.'),
  'q28': QuizTranslation('In the introductory shell model, the period number is related to:',['The number of neutrons','The number of occupied electron shells','Relative atomic mass','The number of isotopes'],'The period indicates the number of occupied energy levels in the simplified model.'),
  'q29': QuizTranslation('An anion forms when an atom:',['Loses protons','Gains electrons','Loses neutrons','Gains protons'],'When it gains electrons, the particle becomes negatively charged.'),
  'q30': QuizTranslation('In a covalent bond, atoms:',['Share pairs of electrons','Transfer protons','Share neutrons','Disappear and form ions'],'A covalent bond results from sharing electron pairs.'),
  'q31': QuizTranslation('Which molecule contains a triple bond between its atoms?',['H₂','O₂','N₂','Cl₂'],'In N₂, the two nitrogen atoms share three pairs of electrons.'),
  'q32': QuizTranslation('Halogens belong to which group?',['1','2','16','17'],'Fluorine, chlorine, bromine and iodine belong to Group 17.'),
  'q33': QuizTranslation('The reaction between AgNO₃(aq) and NaCl(aq) can form:',['Solid AgCl','Metallic Ag','Cl₂ gas','Metallic Na'],'Ag⁺ and Cl⁻ form silver chloride, a poorly soluble white precipitate.'),
  'q34': QuizTranslation('Oxidation corresponds to:',['A decrease in oxidation number','An increase in oxidation number','The necessary formation of water','A decrease in atomic number'],'Oxidation is associated with loss of electrons or an increase in oxidation number.'),
  'q35': QuizTranslation('One mole corresponds to approximately how many elementary entities?',['6.022 × 10²³','6.022 × 10⁻²³','3.14 × 10⁸','9.81 × 10²'],'The Avogadro constant is exactly 6.02214076 × 10²³ mol⁻¹.'),
  'q36': QuizTranslation('Which acid is represented by H₂SO₄?',['Sulfurous acid','Sulfuric acid','Hydrosulfuric acid','Sulfonic acid'],'H₂SO₄ is sulfuric acid; its salts are sulfates.'),
  'q37': QuizTranslation('What salt forms in the complete neutralisation H₂SO₄ + 2NaOH?',['NaHSO₄','Na₂SO₄','Na₂SO₃','Na₂S'],'Complete neutralisation produces sodium sulfate and water: H₂SO₄ + 2NaOH → Na₂SO₄ + 2H₂O.'),
  'q38': QuizTranslation('Salts derived from nitric acid are called:',['Sulfates','Chlorides','Nitrates','Carbonates'],'The characteristic anion in nitrates is NO₃⁻.'),
  'q39': QuizTranslation('Which salt can form from NH₃ and HCl?',['NH₄Cl','NaCl','NH₄NO₃','KCl'],'Ammonia accepts a proton from hydrochloric acid to form ammonium chloride.'),
  'q40': QuizTranslation('Carbon is tetravalent because, in the school covalent-bonding model, it can form:',['One bond','Two bonds','Three bonds','Four bonds'],'Carbon has four valence electrons and can form four covalent bonds.'),
  'q41': QuizTranslation('Which statement correctly distinguishes graphite from diamond?',['Both are liquids','Graphite conducts electricity and diamond is an insulator','Diamond is made of CO₂ molecules','Graphite contains no carbon'],'Graphite layers have delocalised electrons; diamond has a three-dimensional covalent network.'),
  'q42': QuizTranslation('Which substance contains carbon but is classified as inorganic?',['Ethane','Ethanol','Carbon dioxide','Glucose'],'CO₂ is a carbon compound classified as inorganic.'),
  'q43': QuizTranslation('A structural formula mainly shows:',['Only molar mass','How atoms are connected','The colour of the substance','Isotope abundance'],'A structural formula represents bonds and the arrangement of atoms in a molecule.'),
  'q44': QuizTranslation('What is the general formula for acyclic saturated alkanes?',['CₙH₂ₙ₊₂','CₙH₂ₙ','CₙH₂ₙ₋₂','CₙHₙ'],'For acyclic saturated alkanes, the general formula is CₙH₂ₙ₊₂.'),
  'q45': QuizTranslation('Which formula may represent an acyclic alkene with one double bond?',['C₃H₈','C₃H₆','C₃H₄O','C₃H₁₀'],'Acyclic alkenes with one double bond follow CₙH₂ₙ; for n = 3, C₃H₆.'),
  'q46': QuizTranslation('An alkyne is distinguished by having:',['Only ionic bonds','A C≡C triple bond','A carboxyl group','A compulsory benzene ring'],'A carbon-carbon triple bond is characteristic of alkynes.'),
  'q47': QuizTranslation('Structural isomers have:',['Different molecular formulas','The same molecular formula and different structures','Always the same physical properties','Different atomic numbers'],'Isomers have the same molecular formula but different connectivity or structural arrangement.'),
  'q48': QuizTranslation('What is the name of the alkane with three carbon atoms?',['Methane','Ethane','Propane','Butane'],'The prefix prop- indicates three carbon atoms and -ane indicates an alkane.'),
  'q49': QuizTranslation('In complete combustion of a hydrocarbon, with sufficient oxygen, the usual products are:',['Carbon and hydrogen','Only CO and soot','CO₂ and H₂O','Salt and water'],'In complete combustion, carbon forms CO₂ and hydrogen forms water.'),
  'q50': QuizTranslation('CFCs became associated mainly with damage to:',['The ozone layer','The Earth’s iron layer','The Earth’s core','Drinking water by salt formation'],'Radicals released from CFCs can participate in catalytic cycles that destroy stratospheric ozone.'),
  'q51': QuizTranslation('Which feature defines an alcohol?',['An –OH group attached to a saturated carbon','A terminal –CHO group','A –COOH group','A –NO₃ group'],'In alcohols, the hydroxyl group is bonded to a saturated carbon.'),
  'q52': QuizTranslation('Phenol differs from an alcohol because its –OH group is directly attached to:',['An aromatic ring','A metal ion','A carbon atom in CO₂','A nitrate group'],'In phenols, the hydroxyl group is directly attached to the aromatic ring.'),
  'q53': QuizTranslation('Moderate oxidation of a primary alcohol can first produce:',['A ketone','An aldehyde','An alkane','A chloride salt'],'Primary alcohols can oxidise to aldehydes and then, under suitable conditions, to carboxylic acids.'),
  'q54': QuizTranslation('Which functional group represents an aldehyde?',['–COOH','–CHO','–OH attached to an aromatic ring','–O– between two carbons'],'The terminal –CHO group characterises aldehydes.'),
  'q55': QuizTranslation('In a ketone, the carbonyl C=O group is bonded to:',['Two carbon atoms','Only two hydrogen atoms','A metal and a halogen','A phosphate group'],'In ketones, the carbonyl carbon is bonded to two carbon groups.'),
  'q56': QuizTranslation('What is the functional group of carboxylic acids?',['–OH','–CHO','–COOH','–COO–R only'],'The carboxyl group –COOH characterises carboxylic acids.'),
  'q57': QuizTranslation('A typical school-level esterification occurs between:',['A carboxylic acid and an alcohol','Two metals','A basic oxide and a salt','An alkane and water without conditions'],'Carboxylic acids react with alcohols to form esters and water under suitable conditions.'),
  'q58': QuizTranslation('In saponification of a triglyceride with NaOH, the main products are:',['Alkanes and oxygen','Fatty-acid salts and glycerol','Sulfuric acid and ammonia','Only carbon dioxide'],'Base hydrolysis of triglycerides produces soaps (fatty-acid salts) and glycerol.'),
  'q59': QuizTranslation('Each consecutive member of an alkane homologous series generally differs by:',['CH₂','H₂O','CO₂','NaCl'],'In a homologous series, consecutive members differ by one –CH₂– unit.'),
  'q60': QuizTranslation('Benzene is classified as a(n):',['Ionic hydrocarbon','Aromatic hydrocarbon','Saturated aliphatic hydrocarbon','Compound with a hydroxyl group'],'Benzene is the best-known introductory example of an aromatic hydrocarbon.'),
};


const englishQuizUnits = <String, String>{
  'Estrutura da matéria':'Structure of matter',
  'Reacções químicas':'Chemical reactions',
  'Matéria e misturas':'Matter and mixtures',
  'Estrutura atómica':'Atomic structure',
  'Cálculos químicos':'Chemical calculations',
  'Ligação química':'Chemical bonding',
  'Neutralização':'Neutralisation',
  'Nomenclatura':'Nomenclature',
  'Hidrocarbonetos':'Hydrocarbons',
  'Óxidos':'Oxides',
  'Estequiometria':'Stoichiometry',
  'Enxofre':'Sulfur',
  'Química orgânica':'Organic Chemistry',
  'Soluções':'Solutions',
  'Termoquímica':'Thermochemistry',
  'Cinética química':'Chemical kinetics',
  'Equilíbrio químico':'Chemical equilibrium',
  'Ácidos e bases':'Acids and bases',
  'Electroquímica':'Electrochemistry',
  'Estrutura atómica e isótopos':'Atomic structure and isotopes',
  'Tabela periódica':'The periodic table',
  'Cloro e halogéneos':'Chlorine and halogens',
  'Oxidação-redução':'Oxidation-reduction',
  'Quantidade de matéria':'Amount of substance',
  'Enxofre e compostos':'Sulfur and its compounds',
  'Nitrogénio e compostos':'Nitrogen and its compounds',
  'Carbono e grupo IVA':'Carbon and Group 14',
  'Fórmulas e cadeias carbónicas':'Formulas and carbon chains',
  'Álcoois e fenóis':'Alcohols and phenols',
  'Aldeídos e cetonas':'Aldehydes and ketones',
  'Ácidos carboxílicos e ésteres':'Carboxylic acids and esters',
};

String localizedQuizUnit(String unit, bool english) =>
    english ? (englishQuizUnits[unit] ?? unit) : unit;

QuizQuestion localizedQuizQuestion(QuizQuestion question, bool english) {
  if (!english) return question;
  final translation = englishQuiz[question.id];
  if (translation == null) return question;
  return QuizQuestion(
    question.id,
    localizedGrade(question.grade, true),
    question.unit,
    translation.prompt,
    translation.options,
    question.answer,
    translation.explanation,
  );
}
