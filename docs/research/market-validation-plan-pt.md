# Plano de validação de mercado — ChemMaster

**Estado:** plano de investigação; ainda não é prova de procura nem autorização para lançar a aplicação.  
**Data da revisão:** 2 de Dezembro de 2026.  
**Primeiro mercado a testar:** estudantes do ensino secundário em Moçambique.  
**Segmento inicial proposto:** alunos da 9.ª classe que estudam Química, com professores de Química como validadores. A 8.ª classe pode ser incluída numa segunda ronda.  
**Regra principal:** não desenvolver novas funcionalidades, não definir preço final e não anunciar lançamento comercial antes de validar necessidade, utilidade, precisão e intenção real de compra.

---

## 1. Decisão estratégica

O ChemMaster não deve tentar ser uma cópia de uma aplicação de resumos ou de simulados de exames. O posicionamento a testar é:

> **Uma ferramenta de aprendizagem de Química que ajuda o estudante a compreender fórmulas, reacções, cálculos e equações, com explicações passo a passo e funcionamento offline.**

Esta posição é uma hipótese. Deve ser confirmada ou rejeitada com estudantes, encarregados de educação e professores.

### Por que começar em Moçambique?

1. O projecto já nasceu com conteúdo em Português e Inglês e tem como referência os programas moçambicanos.
2. É possível testar a utilidade com estudantes e professores que conhecem o contexto local, antes de gastar recursos a internacionalizar o produto.
3. A edição do programa de Química do INDE/MINEDH de Setembro de 2024 afirma que o 1.º ciclo do Ensino Secundário abrange a 7.ª–9.ª classes e o 2.º ciclo a 10.ª–12.ª. O mesmo documento indica que a Química começa na 8.ª classe; na 9.ª classe aparecem, entre outros conteúdos, óxidos, ácidos, bases, sais e nomenclatura.
4. A DataReportal estimou 7,12 milhões de utilizadores de internet em Moçambique em Outubro de 2025, equivalentes a 19,8% da população. É uma estimativa de utilização nacional, não uma medição de acesso dos estudantes. Reforça a necessidade de testar instalação, utilização offline e consumo de dados, sem concluir que todos os alunos estejam desconectados.

## 2. O que existe e o que ainda não sabemos

### Base técnica verificada no ramo \`main\`

A leitura do README e da árvore do repositório indica que o projecto já inclui:

- Flutter e Dart;
- Português e Inglês;
- dados locais para 118 elementos;
- catálogo visual de substâncias;
- leitura de fórmulas e contagem de átomos;
- balanceador de equações;
- biblioteca seleccionada de reacções;
- calculadoras e ferramentas de estrutura atómica;
- lições, perguntas de escolha múltipla e glossário;
- progresso local com SharedPreferences;
- testes automatizados e workflow de construção Android.

**Importante:** a existência de uma funcionalidade no código não prova que ela esteja correcta, fácil de utilizar ou pedagogicamente adequada. É necessário testar o APK em dispositivos reais e pedir revisão de professores.

### Perguntas ainda sem resposta

- Que temas de Química causam mais dificuldades aos alunos?
- Os estudantes têm acesso regular a um Android que possam usar para estudar?
- Conseguem instalar uma aplicação fora da Play Store?
- Que parte do ChemMaster resolve um problema que os recursos existentes não resolvem?
- Os alunos voltariam a usar a aplicação sem serem lembrados?
- Quem pagaria: estudante, encarregado de educação, explicador ou escola?
- Que preço, método de pagamento e modelo seriam aceitáveis?
- O conteúdo está correcto e alinhado com o programa que os professores realmente seguem?

## 3. Concorrência observada

Esta é uma amostra de concorrentes visíveis, não uma lista completa do mercado.

| Produto | Evidência pública observada | Implicação para ChemMaster |
|---|---|---|
| Passei (Moçambique) | A página da aplicação anuncia resumos de várias disciplinas, incluindo Química, testes por tema, simulador de exames, uso offline depois de descarregar conteúdos e planos de exames a partir de 27 MT. A página mostrava a versão 1.9.41, actualizada em 25/11/2026. | Existe uma solução local para estudo e exames. Não competir apenas com resumos, PDFs ou simulados. Testar aprendizagem de conceitos e ferramentas químicas como diferença real. |
| Química, por diniska | Google Play mostrava 10 milhões ou mais de downloads, cerca de 34,2 mil avaliações, tabela periódica, solubilidade, massa molar, reacções e balanceamento; contém anúncios e compras na aplicação. | Há procura global por ferramentas de Química. O ChemMaster precisa de uma razão clara para ser escolhido e não pode assumir que ferramentas químicas por si só sejam únicas. |

### Diferenciação a testar — não tratar como facto

- Explicações simples, em Português, com Inglês como opção.
- Passos de raciocínio visíveis, em vez de apenas apresentar a resposta.
- Conteúdo relacionado com temas relevantes do programa moçambicano.
- Operação offline, incluindo actividades e progresso.
- Ferramentas químicas ligadas a lições e exercícios, em vez de isoladas numa lista.

O teste deve perguntar aos utilizadores se estas diferenças são realmente importantes para eles.

## 4. Validação em quatro fases

### Fase A — entrevistas sobre comportamento real

**Amostra direccional:** 30 estudantes, 5–8 professores de Química e, quando for apropriado, alguns encarregados de educação. Não é uma amostra estatisticamente representativa; serve para descobrir problemas recorrentes e orientar um piloto.

Não começar por perguntar «Gostarias de uma aplicação de Química?». Perguntar sobre experiências recentes:

- Qual foi o último exercício de Química que te custou resolver?
- O que fizeste para tentar resolvê-lo?
- Em que passo ficaste bloqueado?
- Que materiais ou aplicações usaste?
- Quando estudas, tens internet? Quanto te custa usar dados?
- Já instalaste aplicações por APK? Tiveste dificuldades?
- O que te faz abandonar uma aplicação de estudo?

Pedir exemplos de exercícios ou cadernos, com autorização, é mais útil do que aceitar apenas opiniões gerais.

### Fase B — teste de utilização do produto existente

Usar uma versão de teste do ChemMaster sem acrescentar funcionalidades durante esta fase. Testar quatro tarefas:

1. Encontrar um elemento na tabela periódica e explicar o que significa o seu número atómico.
2. Encontrar uma lição de um tema que o estudante esteja a estudar.
3. Construir ou balancear uma equação simples, como neutralização entre KOH e HCl.
4. Responder a uma pergunta e explicar por que escolheu aquela resposta.

Observar sem ensinar imediatamente. Registar:

- se concluiu a tarefa;
- tempo aproximado;
- em que ecrã hesitou;
- erros ou mensagens confusas;
- se pediu ajuda;
- se conseguiu repetir a tarefa sem internet.

Uma demonstração guiada não conta como prova de que a interface é intuitiva.

### Fase C — teste de retenção e recomendação

Convidar os participantes que, com autorização adequada, queiram experimentar novamente a versão de teste. Ao fim de 7 dias, perguntar:

- Voltaste a abrir a aplicação?
- Para que assunto a usaste?
- Que resultado obtiveste?
- O que te fez voltar ou não voltar?
- Recomendarias a um colega? Porquê?

Um pedido espontâneo para voltar a usar ou mostrar a um colega é um sinal mais forte do que um simples «gostei».

### Fase D — testar quem paga e quanto

Só depois de demonstrar utilidade, testar opções de monetização com adultos responsáveis pela compra. Não pedir a menores que façam pagamentos nem recolher dados financeiros.

Hipóteses a comparar, sem escolher já uma:

- versão gratuita com ferramentas essenciais;
- desbloqueio único de um pacote avançado;
- pacote de conteúdos ou exercícios pago uma única vez;
- licença para explicadores ou escolas, se os professores demonstrarem interesse.

Para um primeiro teste de preço, podem ser apresentados valores experimentais como **20 MT, 40 MT e 60 MT** por um pacote claramente descrito. São valores de pesquisa, não preços recomendados nem preços já aprovados. Comparar com alternativas locais, mas não assumir que os preços do Passei são directamente comparáveis.

Pedir um sinal concreto e consentido de intenção de compra, por exemplo um encarregado de educação dizer que aceitaria avaliar a compra após um teste. «Eu compraria» sem contexto não é suficiente.

## 5. Critérios internos de decisão

Os números abaixo são **limiares experimentais definidos para este projecto**, não referências estatísticas da indústria.

### Avançar para um piloto limitado quando

- Pelo menos 20 dos 30 estudantes descrevem uma dificuldade recorrente e específica de Química;
- Pelo menos 70% dos estudantes testados conseguem concluir 3 das 4 tarefas depois de uma explicação inicial curta;
- há pedidos concretos de acesso continuado ou de recomendação, não apenas elogios;
- pelo menos 3 professores consideram o enfoque pedagógico útil e identificam o que precisa de correcção;
- existe um sinal verificável de interesse de compra por parte de adultos responsáveis, ou uma instituição/explicador disposto a testar.

### Corrigir antes de avançar quando

- estudantes gostam da ideia, mas não conseguem utilizar o produto;
- os temas mais procurados não estão suficientemente cobertos;
- os professores encontram erros de conteúdo ou de alinhamento;
- instalação, tamanho, compatibilidade ou acesso offline impedem o uso.

### Parar ou mudar o foco quando

- os alunos resolvem o problema satisfatoriamente com ferramentas já existentes;
- não existe uso repetido depois do primeiro teste;
- ninguém identifica uma vantagem suficientemente importante;
- não há um pagador plausível nem interesse institucional, mesmo após ajustar o produto.

A amostra inicial não permite afirmar que o mercado inteiro quer ou não quer o produto. Serve para decidir se vale a pena investir num teste maior.

## 6. Google Trends e procura online

Ainda **não temos uma leitura quantitativa confirmada de Google Trends para Moçambique**. Não apresentar estimativas de terceiros como se fossem números oficiais de pesquisas no Google.

Comparar, no mesmo país e intervalo temporal, termos como:

- \`química 9ª classe\`
- \`exercícios de química 9ª classe\`
- \`resolução de exercícios de química\`
- \`balancear equações químicas\`
- \`tabela periódica\`
- \`nomenclatura de compostos inorgânicos\`
- \`reacções de neutralização\`

Repetir a comparação no Brasil e, numa pesquisa em Inglês, noutros mercados seleccionados. Guardar país, intervalo, categoria, tipo de pesquisa e data da consulta.

O Google explica que os dados do Trends são normalizados e apresentados numa escala relativa de 0 a 100; não são contagens absolutas de pesquisas. Termos com baixo volume podem aparecer como zero. Usar Trends para comparar interesse relativo, não para calcular directamente o número de potenciais clientes.

## 7. Página de apresentação e comunicação

Texto inicial para testar:

> **Aprende Química compreendendo cada passo.**  
> Explora elementos, entende fórmulas, pratica reacções e resolve equações com explicações. O ChemMaster foi pensado para estudar mesmo quando não tens internet.

Chamada para acção do teste:

> **Queres experimentar a versão de teste e dizer-nos o que precisa de melhorar?**

Não anunciar «cobre todo o programa», «é cientificamente perfeito», «é a melhor aplicação» ou «funciona para todos os currículos». Não anunciar funcionalidades que ainda não tenham sido verificadas num dispositivo real.

A página de apresentação ainda não foi publicada. Este texto é apenas um rascunho para um teste de interesse.

## 8. Regras de segurança, privacidade e confiança

- Como a investigação envolve estudantes menores de idade, obter autorização da escola e consentimento do encarregado de educação quando necessário.
- Não recolher nomes completos, números de telefone, moradas, escola específica, fotografias ou outros dados que identifiquem alunos, se não forem indispensáveis e devidamente autorizados.
- Não publicar respostas individuais nem fotografias de estudantes.
- Não pedir que os alunos paguem ou partilhem dados financeiros.
- Não fazer experiências químicas. O teste é digital e educativo.
- Professores devem rever fórmulas, equações, condições de reacção, explicações, exercícios e segurança antes de qualquer divulgação escolar.
- Indicar claramente que a biblioteca de reacções é seleccionada e não prevê universalmente todos os produtos químicos.

## 9. Plano de trabalho imediato

1. Confirmar que a versão actual instala e funciona num Android real, mesmo sem internet.
2. Pedir a 1–2 professores uma revisão inicial do conteúdo de Química da 9.ª classe.
3. Preparar entrevistas e obter autorização adequada antes de falar com estudantes.
4. Fazer as entrevistas e testar as quatro tarefas sem alterar o código.
5. Registar resultados anonimizados e decidir: piloto, correcção ou pausa.
6. Só depois decidir funcionalidades, preço e plano de lançamento.

## 10. Fontes consultadas

- INDE/MINEDH, *Programa de Ensino da Disciplina de Química — Ensino Secundário, 1.º Ciclo*, Setembro de 2024: https://ieda.gov.mz/site/wp-content/uploads/2020/10/Programa-de-Quimica-1o-Ciclo-ES.pdf
- Repositório Digital de Materiais Didácticos do IEDA, programas do 1.º e 2.º ciclos: https://ieda.gov.mz/site/?page_id=2529
- Passei, página da aplicação Android e planos apresentados: https://asigufe.co.mz/aplicacao.php?de=resolucao&pdf=2192
- Passei, catálogo de exames e proposta de estudo offline: https://asigufe.co.mz/
- Google Play, Química por diniska: https://play.google.com/store/apps/details?hl=pt&id=com.chemistry
- DataReportal, *Digital 2026: Mozambique* (dados disponíveis até Outubro de 2025): https://datareportal.com/reports/digital-2026-mozambique
- Google Trends Help, metodologia dos dados: https://support.google.com/trends/answer/4365533

---

**Conclusão provisória:** existe procura por ferramentas de Química e por recursos de estudo em Moçambique, mas ainda não está provado que estudantes ou encarregados de educação escolham e paguem pelo ChemMaster. O próximo investimento deve ser em evidência, não em mais código.
