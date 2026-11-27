## User

Considering the threads [@Class 4 Patch Areas and PLAND](zed:///agent/thread/6c3ca4df-0bac-4db3-9bae-54197b301156?name=Class+4+Patch+Areas+and+PLAND) and [@Landscape Results Analysis](zed:///agent/thread/2e9c9e5d-7453-44cb-a010-182d5caa7884?name=Landscape+Results+Analysis) , and that this workspace is a merge of both workspaces of the threads,keep working on the .typ files in [@chapters](file:///home/jpmr/Mestrado/9.%20Trabalho%20final/disserta%C3%A7%C3%A3o/chapters/) as a trained data scientist, biologist, master's student, that must deliver a Publication Level Paper as a finals in a master's discipline.

## Assistant

<thinking>
I'm picking up the work on the .typ files in the chapters folder, since the user is a master's student preparing a publication-level paper. First I want to see how the project is laid out, so I'm looking at the chapters directory.


</thinking>

Vou começar pela estrutura do projeto e pelos capítulos existentes.

**Tool Call: List the `Mestrado/9. Trabalho final/dissertação/chapters` directory's contents**
Status: Failed

Path Mestrado/9. Trabalho final/dissertação/chapters is not in the project

**Tool Call: Find paths matching “`**/*.typ`”**
Status: Completed

```json
{
  "offset": 0,
  "current_matches_page": [
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/1.intro.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/2.methods.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/3.results.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/4.discussion.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/material suplementar/Invest Análise.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/material suplementar/ML e LULC.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/pré-texto/0_abreviações.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/pré-texto/0_dedicatória.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/pré-texto/0_epigrafe.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/temp_conf.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/conf.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/confs/querys.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/confs/slide_conf.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/confs/temp_conf.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/confs/utils.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/etc/formulas.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/etc/metrics.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/etc/quotes.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/etc/tables.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/main.typ",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/main_comments.typ"
  ],
  "all_matches_len": 21
}
```

**Tool Call: Read file**
Status: Failed

```Mestrado/9. Trabalho final/dissertação/chapters/1.intro.typ
Path Mestrado/9. Trabalho final/dissertação/chapters/1.intro.typ is not in the project
```


**Tool Call: Read file**
Status: Failed

```Mestrado/9. Trabalho final/dissertação/chapters/2.methods.typ
Path Mestrado/9. Trabalho final/dissertação/chapters/2.methods.typ is not in the project
```


**Tool Call: Read file**
Status: Failed

```Mestrado/9. Trabalho final/dissertação/chapters/3.results.typ
Path Mestrado/9. Trabalho final/dissertação/chapters/3.results.typ is not in the project
```


**Tool Call: Read file**
Status: Failed

```Mestrado/9. Trabalho final/dissertação/chapters/4.discussion.typ
Path Mestrado/9. Trabalho final/dissertação/chapters/4.discussion.typ is not in the project
```


**Tool Call: Read file**
Status: Failed

```Mestrado/9. Trabalho final/dissertação/main.typ
Path Mestrado/9. Trabalho final/dissertação/main.typ is not in the project
```


## Assistant

<thinking>
I need to get the paths right: the root directory is "9. Trabalho final" itself, so every path has to begin with that name, like "9. Trabalho final/dissertação/...". I'll retry with that prefix.


</thinking>

The project root is `9. Trabalho final` itself, so the paths need that prefix. Retrying.

**Tool Call: Read file `dissertação/chapters/1.intro.typ`**
Status: Completed

```9. Trabalho final/dissertação/chapters/1.intro.typ
     1	#import "temp_conf.typ": *
     2	#import "../confs/utils.typ": *
     3	#import "../etc/tables.typ": *
     4	
     5	
     6	= Introdução
     7	// Precisa incluir algum SDGs, indicador, processo
     8	// Precisa incluir alguma convenção internacionalz2
     9	//  ODS 15: Vida na terra
    10	
    11	
    12	
    13	// Incluir coisa do IPBES
    14	
    15	
    16	// *Kunming-Montreal*
    17	//  TARGET 1: Plan and Manage all Areas to Reduce Biodiversity Loss
    18	//  TARGET 8: Minimize the Impacts of Climate Change on Biodiversity and Build Resilience
    19	//  TARGET 10: Enhance Biodiversity and Sustainability in Agriculture, Aquaculture, Fisheries and Forestry
    20	//  TARGET 11: Restore, Maintain, and Enhance Nature's Contributions to People
    21	
    22	// BIODIVERSA+ STAKEHOLDER ENGAGEMENT HANDBOOK
    23	
    24	
    25	*Antropoceno*
    26	As duas tendências que caracterizam o antropoceno são o aumento da qualidade de vida da população mundial, e o aumento dos impactos humanos na natureza.
    27	Traz a necessidade de sustentabilidade. Desenvolvimento é a tentativa de melhoria da nossa condição. Quem está desenvolvendo?
    28	(A falta de) Cenários, imediatismo (que impede o pensar no futuro) e o consumismo (que garante que não teremos um).
    29	//  - (Lena Borjeson, Scenario tupes and techiniques) - Guia prático e uma *justificativa* (mesmo com incerteza, com dados insuficientes e modelos imperfeitos, é melhor que nada).
    30	
    31	
    32	
    33	
    34	_Tendências problemáticas_:
    35	//  Coisas em massa
    36	//    - Extinção em massa de espécies
    37	//    - Resíduos(plásticos, gases, lixos e tóxicos) em todos os lugares
    38	
    39	
    40	
    41	
    42	_Desafios a serem superados_:
    43	O antropoceno chega com os maiores níveis de população e nível de consumo na história.Faz-se necessário pensar em maneiras de se atingir o consumo justo (_equitable_) para a manutenção dos sistemas terrestres. @costanza2017
    44	// @assis2023 fala sobre gestão de demanda (desenvolver governança e valoração não monetária para regular níveis susntetáveis de demanda)
    45	// #ideia("Co produçao humana - como infraestrutura e tecnologia altera o fluxo ecológico na paisagem (produtos do pequi)")
    46	
    47	Alguns desafios do antrpoceno incluem não apenas em garantir o cumprimento das necessidades humanas básicas para todos, mas em encontrar uma forma de consumo justo (_equitable_), não apenas para diferentes povos, mas também para as presente e futuras gerações, em fato à consequência do consumo na manuteção dos sistemas terrestres.
    48	
    49	
    50	*Sustentabilidade*
    51	
    52	  - Sustentabilidade, como descrita por #prose(<berkes2003>), é um "processo dinâmico que requer capacidade adaptativa para sociedade lidar com as mudanças", sendo necessário, portanto, a manutenção da "capacidade do sistema ecológico para suportar o sistema social e econômico.
    53	  - A necessidade de tornar o desenvolvimento sustentável é uma resposta as tensões implícitas em duas tendências globais: o rápido aumento do bem-estar humano e a degradação ambiental crescente @clark2020.
    54	  - Conhecimentos/comunidades tradicionais e suas práticas retornam, não apenas numa tentativa de redução de consumo, mas de equitabilidade de consumo, de direito à produtos nativos que reforçam a cultura local, e da não hegemonização advinda da globalização.
    55	
    56	
    57	
    58	
    59	
    60	
    61	== Ciência da Sustentabilidade
    62	  // Revisão essencial: @clark2020
    63	/*
    64	  - diferentes origens, logo, diferentes focos de pesquisa, questões, vocabulário, metodologias, epistemologias, etc.
    65	  - interdisciplinar
    66	*/
    67	
    68	
    69	A ciência da sustentabilidade é um termo emergente convenientemente utilizado para caracterizar as contribuições de diferentes comunidades científicas para alcançar os objetivos do desenvolvimento sustentável @clark2020. Consequentemente, o conhecimento abrangido pelo campo possui diversos pontos de partida, e consequentemente, diferentes focos de pesquisa, questões, vocabulários, metodologias, epistemologias, etc @haider2018 // (@devries2013 e)
    70	, mas ela chega como uma resposta às tensões entre o crescimento do nível de bem-estar humano e a rápida degração ambiental.
    71	
    72	_Desafios_: A visão de sustentabilidade como justiça
    73	
    74	
    75	=== Sistemas socioecológicos
    76	Sistemas Socioecologógicos é um framework conceitual para entender a ligação, conexão, e interdependência entre sistemas naturais e humanos. O sistema se baseia na noção que a separação entre sistemas sociais e naturais é arbitrária. SES são sistemas complexos e adaptativos. Padrões que abrangem todo o sistema influenciam o comportamento de suas partes, enquanto as propriedades das partes que o compõem não podem ser usados para prever tais padrões.
    77	=== *Serviços Ecossistêmicos*
    78	
    79	A ideia de se atribuir valor econômico (capital) aos serviços prestados pela natureza surge na literatura acadêmica no final da década de 70, com o termo "Serviços Ecossistêmicos" aparecendo pela primeira vez em 1981 @ehrlich1982 e se consolidando nos anos subsquentes.
    80	Na década de 1990, a literatura cresce e se consolida e, a 30 anos atrás, #cite(<costanza1997>,form:"prose") publica uma das primeiras classificações de serviços ecossistêmicos, bem como as estimativas para calcular o valor monetário desses serviços. Em 2008, #cite(<xie2008>, form:"prose")) avançou o estado da arte de valoração de serviços ecossistêmicos ao utilizar de questionários estruturados com especialistas. #highlight("para melhor adequar o método e preencher deficiências para adaptação local"). #highlight([Falta ainda incluir nessa história os métodos de transferência estatística e modelagem funcional]) Os métodos de agragação de valor de serviços ecossistêmicos em escala e exemplos estão na @table-ESA:
    81	#figtable(
    82	  caption: [Métodos de agregação de valor de Serviços Ecossistêmicos, adaptada de #prose(<costanza2017>)],
    83	  columns: (auto, auto, auto),
    84	  headers: ([Método],[Pressupostos/técnicas],[Exemplos]),
    85	  [Valor de transferência básico], [assume valores constantes sobre tipos de ecossistema],[#prose(<costanza1997>)],
    86	  [Valor de transferência modificado por especialista], [ajusta valores para ecossistemas locais utilizando pesquisas de opinião],[],
    87	  [Valor de transferência estatístico], [constroi em cima de modelos espaciais estatísticos e outras dependências],[],
    88	  [Modelagem funcional espacialmente explícita], [Constroi modelos espacialmente explícitos, sejam eles dinâmicos ou estáticos, incorporando a valoração.],[],
    89	) <table-ESA>
    90	
    91	
    92	*Compensação ecológica*
    93	  Mecanismo no qual beneficiários da conservação ecológica provêm compensação para aqueles que contribuem para os esforços de conservação.
    94	  Em geral é de 3 tipos:
    95	    - Avaliação de custo
    96	    - Disposição para pagar
    97	    - Avaliação de renda
    98	==== Análise de oferta, demanda, e fluxo de processos ecossistêmicos na paisagem
    99	/* Principais artigos de base
   100	@metzger2021
   101	@assis2023
   102	@syrbe2012
   103	*/
   104	#nota([Apesar das análises espacialmente explícitas serem o estado da arte na pesquisa de serviços ecossistêmicos, no entanto, a inclusão dos elementos da cadeia de suprimento (áreas de suprimento, demanda e o fluxo) ainda são muito pouco avaliadas @metzger2021. \
   105	Dessa maneira, tenho pensado em fazer algo na linha.
   106	])
   107	
   108	
   109	*De qual maneira a oferta e a demanda de serviços ecossistêmicos podem ser analisadas espacialmente?*
   110	
   111	A @table-syrbe apresenta os serviços ecossistêmicos cuja entrega é feita a nível de paisagem, bem como suas áreas de suprimento (Service Providing Area), demanda (Service Benefiting Area) e áreas de conexão (Service Connecting Area), que permitem o fluxo.
   112	
   113	// FORMATAR TABELA
   114	#figtable(
   115	  caption: [Serviços ecossistêmicos (da paisagem) dependentes de processos da paisagem e suas área de alocação, benefício e conexão. Fonte: @syrbe2012.],
   116	  columns: (35%, auto, auto, auto),
   117	  headers: ([*Serviço*], [*SPA*], [*SBA*], [*SCA*]),
   118	  [#highlight("P recarga de águas subterrâneas", fill: green)], [Áreas aráveis e úmidas em uma bacia de águas subterrâneas], [Área construída, terra irrigada na bacia], [Área de risco de poluição nessa bacia de captação],
   119	  [P forragem e fertilizante], [Pastagens], [Fazendas, estábulos], [Caminhos pastoris],
   120	  [R proteção contra acúmulo de neve, tempestades], [Bosques de beira de estrada, cercas vivas, arvoredos], [Área de tráfego], [(Bordas da estrada)],
   121	  [R prevenção de erosão pelo vento/água], [Bosques, cercas vivas, arvoredos ao redor e entre campos agrícolas], [Campos agrícolas], [(Bordas do campo)],
   122	  [R prevenção de enchentes], [Área de origem da enchente], [Área construída na planície de inundação], [Planície de inundação a montante da área construída],
   123	  [R regulação climática (ar frio/fresco)], [Espaços abertos elevados ao redor de uma cidade], [A cidade na parte baixa], [Curvas de nível e encostas ao redor de uma cidade],
   124	  [R redução de ruído], [Bosques de beira de estrada, cercas vivas, arvoredos], [Área residencial e de recreação], [(Ao longo da fonte de ruído)],
   125	  [R prevenção de avalanches e deslizamentos], [Bosques acima de uma área habitacional ou de recreação], [Área habitacional/recreativa próxima a encostas íngremes], [(Ao longo da encosta)],
   126	  [#highlight("R polinização", fill: green)], [Habitats de nidificação], [Plantações], [Área de forrageamento],
   127	  [#highlight("R controle de pragas", fill: green)], [Habitats de nidificação], [Plantações], [Área de forrageamento],
   128	  [R purificação da água de rios], [Corpos de água superficiais], [Área habitacional ou de recreação], [Captação de água],
   129	  [H valor de habitat], [Sub-habitats para forrageamento, caça, hibernação], [Habitats de nidificação], [Redes ecológicas],
   130	  [C paisagem apreciada], [Bacias visuais], [Infraestrutura turística], [(Dentro de unidades de paisagem)],
   131	  [C atividades de recreação], [Corpos de água superficiais, montanhas, bosques], [Unidades de hospedagem turística], [Rede de estradas e caminhos entre elas]
   132	) <table-syrbe>
   133	
   134	*Comos os processos à nível de paisagem influenciam na avaliação de serviços ecossistêmicos?*
   135	A @fig-landscape_process apresenta como processos da paisagem como _composição, proximidade configuração e permeabilidade da matriz_ possuem efeitos na entrega de serviços ecossistêmicos.
   136	#figure(
   137	  image("images/methods/landscape_process.jpg", width:50%), caption: [Como os processos da paisagem afetam os serviços ecossistêmicos. Fonte: #prose(<metzger2021>).]
   138	) <fig-landscape_process>
   139	
   140	
   141	== Modelagem como método
   142	=== Sensoriamento Remoto e mapas de uso e cobertura da terra
   143	- Datasets de series históricas de imagens de satélilite
   144	
   145	==== Aprendizado de Máquina
   146	Diferente da programação tradicional, onde tudo o que é feito pela máquina deve ser declarado em código, a aprendizagem de máquina faz com que o computador aprenda com uma experiência de forma à alterar a performance numa computação futura.
   147	
   148	===== Tipos de sistemas de Machine Learning
   149	Há vários modelos de aprendizagem de máquina, e eles costumam ser classificados pelas maneiras de treinamento
   150	*Supervised learning*: O set de treinamento fornecido ao algoritmo inclui as soluções, _labels_ ou _targets_. \
   151	*Unsupervised learning*: O set de treinamento não possui labels.\
   152	*Semi-supervised learning*:quando parte dos dados possuem labels e parte não \
   153	*Self-supervised learning*: Gera um dataset com labels a partir de um sem labels. Após ter label, qualquer algoritmo de supervisão pode ser utilizado. \
   154	*Reinforcement learning*: O sistema treinado, chamado de agente, agente observa o ambiente, seleciona e performa ações, escolhendo a melhor estratégia (_policy_).
   155	
   156	// ==== Classificação VS Segmentação
   157	
   158	= Justificativa
   159	1. Unidades de conservação, terras indígenas e de _comunidades tradicionais_ são particularmente efetivas em proteger vegetação nativa @dearaujofonseca2025, o que provavelmente refletirá em um maior provisionamento de serviços ecossistêmicos.
   160	2. Contribuir para a literatura sobre Serviços Ecossistêmicos no bioma do Cerrado, que, apesar de ser o segundo maior bioma em toda América Latina, não é bem representado em estudos de serviços ecossistêmicos @bezerra2025.
   161	3. IPCC alertou sobre a necessidade de cooperação e tomada de decisões inclusivas com territórios indígenas e comunidades locais. #highlight([(IPCC, pag. 47 )]).  O estudo sobre o território poderá ser uma ferramenta de empoderamento da comunidade.
   162	#post-it([4. Realizar uma avaliação de risco de habitat conjunta e a criação de cenários para enfretamento futuro de mudanças climáticas, ou apenas pensar em futuros possíveis com a titulação e demarcação do território.])
   163	
   164	= Objetivos
   165	== Objetivo geral
   166	- Avaliar o estado de fragmentação e provimento de serviços ecossistêmicos em cada ponto da série histórica.
   167	// [SE POSSIVEL]
   168	// modelar uma série histórica, fazer tipo o trabalho do Dani também, entrar com a parte socioambiental comparando a série histórica com o desenvolvimento de outras coisas na parte externa.
   169	//
   170	== Objetivos específicos
   171	+ Avaliar a mudança de Cobertura do Solo e Uso da Terra (LULC) para o Quilombo de Pontinha em uma série histórica utilizando a base cartográfica do Mapbiomas.
   172	
   173	=== Avaliação de Risco de Habitat
   174	+ Avaliar o risco de habitat das fitofisionomias florestais em função das mudanças no uso e cobertura da terra no Território Quilombola de Pontinha e seu entorno.
   175	
   176	
   177	=== Avaliação de Serviços Ecossistêmicos
   178	#nota([No começo dos meus estudos para o mestrado, originalmente pensei numa avaliação por meio de trasferência de valor básico, adquirir algum valor do município e propor alguma compensação ambiental.])
   179	
   180	==== *Avaliar a fragmentação da mudança do provisionamento de serviços ecossistêmicos* em cada ponto da série histórica:
   181	// @mitchell2015 principal ref
   182	+ para a área em geral;
   183	+ de forma comparativa entre áreas ocupadas por quilombolas e áreas ocupadas por externos.
   184	+ Olhar em uma escala municipal
   185	
   186	#nota([Mas lendo sobre o estado da arte, que é a avaliação espacialmente expílcita para serviços ecossistêmicos, essa abordagem me pareceu meia boca, sendo apenas espacialmente implícita. Então tenho pensado no seguinte:])
   187	==== Integrar oferta e demanda e fluxo na análise de serviços ecossistêmicos (InVEST)
   188	Alguns dos serviços ecossistêmicos que é posísvel incluir essa análise e acho interessante para a realidade de pontinha são:
   189	- Polinização, (\@polinização)
   190	 - #emph([no caso de pequi, ou então ver os fragmentos florestais dentro do quilombo auxiliam as pastagens em volta]).
   191	- Modelos relacionados à contribuição para bacia hidrográfica(\@modelos_bacias)
   192	
   193	=== Modelagem de conectividade funcional dos polinizadores do Pequi
   194	#nota([Acho que esse poderia ser o trabalho mais relevante para o sistema socioecológico que é pontinha. Essa ideia me ocorreu tardiamente no mestrado, muito em conta do fato de eu não encontrar nos modelos (do InVEST) uma ligação específica que poderia ser interessante para Pontinha. Com isso, não estou muito avançado na literatura de conectividade e na aplicação da teoria de circuitos (no caso de morcegos) para fazer essa mensuração.])
   195	- Modelagem espacial da capacidade dos fragmentos de vegetação nativa abrigarem os morcegos polinizadores, ajustando o valor bruto através da penalização por efeitos de borda e amplificação de área.
   196	- Classificação da permeabilidade matricial aos deslocamentos noturnos dos morcegos, configurando as feições nativas com baixa resistência fisiológica/comportamental e as paisagens antrópicas (como pastagens) com alta resistência ao voo .
   197	
   198	
   199	=== Criação de cenários
   200	#nota([Essa parte também está apenas engatinhando e pouco definida.])
   201	- Cenários preditivos com relação à mudanças climáticas
   202	- Criação de cenários participativos com a comunidade (seeds of change)
   203	
   204	#[
   205	  #bibliography("../refs.bib", style: "apa")
   206	] <skip>

```


**Tool Call: Read file `dissertação/chapters/2.methods.typ`**
Status: Completed

```9. Trabalho final/dissertação/chapters/2.methods.typ
SUCCESS: File outline retrieved. This file is too large to read all at once, so the outline below shows the file's structure with line numbers.

IMPORTANT: Do NOT retry this call without line numbers - you will get the same outline.
Instead, use the line numbers below to read specific sections by calling this tool again with start_line and end_line parameters.

# File outline for /home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/2.methods.typ

= Métodos [L12-206]
 == Área de estudo e escalas de análise [L13-23]
 == Aquisição de dados [L23-35]
 == Análise de Uso e Cobertura do Solo [L35-54]
  === Reclassificação [L44-54]
 == Análise da dinâmica florestal [L54-74]
 == Análise da estrutura funcional das manchas florestais [L74-206]
  === Shape Index [L82-206]
   == Reconstrução de mapas de uso e cobertura do solo em resolução 3x3 por meio das imagens do PlanetScope [L87-118]
    === Modelo de Random Forest [L96-110]
    === Modelo de Mistura Gaussiana com Inferêcia Bayesiana Variacional [L110-118]
     ==== Pós classificação [L116-118]
   === InVEST Suite [L120-179]
    ==== Avaliação de Qualidade de Habitat e modelo de Risco de Habitat [L129-153]
    ==== Scenario Generator: Proximity Based [L153-156]
    ==== Modelos de [L156-160]
    ==== Modelos relacionados a bacia hidrográfica: Annual Water Yield, Nutrient Delivery Ratio, Sediment Delivery Ratio e Seasonal Water Yield [L160-170]
    ==== Crop production percentile e regression [L170-173]
    ==== Modelo de polinização, qualidade cênica [L173-179]
   == Modelagem conectividade funcional para polinizadores do Pequi. [L179-192]
   == Cenários [L194-202]

Showing symbols 1-21 (total symbols: 21)


NEXT STEPS: To read a specific symbol's implementation, call read_file with the same path plus start_line and end_line from the outline above.
For example, to read a function shown as [L100-150], use start_line: 100 and end_line: 150.
```


**Tool Call: Read file `dissertação/chapters/3.results.typ`**
Status: Completed

```9. Trabalho final/dissertação/chapters/3.results.typ
     1	#import "temp_conf.typ": *
     2	#import "../confs/utils.typ": *
     3	
     4	// acurácia não é tão bom, melhor intersection reunion, f1 score, precision
     5	
     6	= Resultados
     7	== Análise da Mudança de uso e Cobertura do Solo
     8	A estrutura da paisagem sofreu mudanças significativas de 1985 para 2025 (@LULC-analysis). A porcentagem de cobertura florestal na área declinou de 22,79% (33.746,22 ha) em 1985 para 13,72% (20.317,61 ha) em 2025, enquanto a silvicultura aumentou em 16 vezes, passando de 0,54% da área total (807,65 ha) em 1985 para 8,66% da área total (12.821,78 ha) em 2025.
     9	#figure(image("images/results/LULC_analysis.png")) <LULC-analysis>
    10	
    11	== Análise da dinâmica florestal
    12	
    13	
    14	#figure(image("images/results/forest_dynamics.png")) <forest-dinamics>
    15	
    16	#figure(image("images/results/forest_transitions_analysis.png")) <forest-transitions>
    17	- Em todos os anos, a maior parte da floresta perdida é convertida pastagem.
    18	
    19	
    20	== Análise das manchas
    21	#figure(image("images/results/patches.png")) <patches>
    22	- O número de fragmentos acima de 400 ha caiu de 11 para 4, e a porcentagem de área que estes fragmentos representam caiu de 41,6% para 11,2%, representando uma significativa redução na área florestal não fragmentada.
    23	
    24	
    25	
    26	
    27	#[
    28	  #bibliography("../refs.bib", style: "apa")
    29	] <skip>

```


**Tool Call: Read file `dissertação/chapters/4.discussion.typ`**
Status: Completed

```9. Trabalho final/dissertação/chapters/4.discussion.typ
     1	= Discussão
     2	
     3	Compensação ecológica:
     4	
     5	Uma limitação da metodologia de @hijmans2020 é a incapacidade de mensurar qual o estágio de sucessão efetivo dos remanescentes, e dessa maneira
     6	
     7	
     8	#[
     9	  #bibliography("../refs.bib", style: "apa")
    10	] <skip>

```


**Tool Call: Read file `dissertação/main.typ`**
Status: Completed

```9. Trabalho final/dissertação/main.typ
     1	#import "@local/diretrizes-UFMG:0.0.0": *
     2	#import "etc/tables.typ"
     3	// numbering para formulas (permite citar)
     4	#set math.equation(numbering: "(1)")
     5	
     6	// Change "Figure" to your desired text (e.g., "Fig." or "Figura")
     7	#set figure(supplement: [Fig.])
     8	
     9	// Change "Equation" to your desired text (e.g., "Eq." or "Equação")
    10	#set math.equation(supplement: [Eq.])
    11	
    12	// text
    13	#set text(lang: "pt", region:"br")
    14	#set page(
    15	    paper: "a4",
    16	    margin: (top: 2cm, left: 2cm, right: 2cm, bottom: 2cm),
    17	  )
    18	// main.typ document metadata
    19	#let orientadores = ("Maria Auxiliadora Drumond", "Sónia Carvalho Ribeiro")
    20	#set document(
    21	  title: [Paisagem passadas e cenários futuros:  uma avaliação histórica da mudança do uso e cobertura do solo na Paisagem de Pontinha e seus impactos em serviços ecossistêmicos.],
    22	  author: ("João Pedro Machado Rodrigues"),
    23	  )
    24	// // Capa de rosto
    25	// #show: ufmg-capa-rosto.with(
    26	  // unidade: "Instituto de Ciências Biológicas",
    27	  // programa: "Progama de Pós-graduação em Ecologia, Conservação e Manejo da Vida Silvestre",
    28	  // autor: [#context document.author.join(", ")],
    29	  // titulo: "Projeto de Pesquisa",
    30	  // subtitulo: none,
    31	  // local: "Belo Horizonte",
    32	  // ano: "2026",
    33	  // natureza: "",
    34	  // orientador: "Maria Auxiliadora Drumond",
    35	  // coorientador: "Sónia Carvalho Ribeiro",
    36	  // )
    37	
    38	
    39	// Configurações
    40	#import "confs/temp_conf.typ": *
    41	#set page(numbering: "1")
    42	#show: conf
    43	#set par(justify: true)
    44	// Legendas
    45	// Tabelas acima
    46	#show figure.where(kind: table): set figure.caption(
    47	  position: top,
    48	)
    49	// Figuras abaixo
    50	#show figure.where(kind: figure): set figure.caption(
    51	  position: top,
    52	)
    53	
    54	// Início do meu rolê de diário
    55	//#include "confs/querys.typ"
    56	//#pagebreak()
    57	
    58	// Início do Texto
    59	
    60	// Título, disciplina e autores
    61	#text(size:10pt, title())
    62	*Discente*: \
    63	#context document.author.join(", ")\
    64	*Orientadoras*: \
    65	#context orientadores.join("
    66	")
    67	
    68	= Resumo
    69	Rasters de uso e cobertura do solo da coleção histórica (1985-2025) na resolução 30m para a região de Pontinha (Caetanópolis e Paraopeba) foram obtidos, e script no R para calcular métricas da paisagem já operacional.
    70	Imagens de satélite em resolução 3m estão disponíveis e Modelos de Classificação de Uso e Cobertura de solo para classifica-las já estão operacionais, mas sendo necessário ajustes para melhorar o resultado.
    71	Minha pergunta inicial era como as diferentes governanças na área de estudo influenciaram na LUCC, fragmentação e entrega de serviços ecossistêmicos (comparando território efetivamente ocupado e território total do quilombo, bem como outras áreas do município).
    72	Ainda não sei muito bem como avaliar a LUCC. Para a avaliação de serviços ecossistêmicos, analisei a suite de modelos InVEST, mas não senti que os modelos não apresentam muita relevância para a comunidade (exceto modelos de avaliação de risco e geração de cenário, que não estão ligados a serviços ecossistêmicos).
    73	Dessa maneira, recentemente tenho pensado em modelar a conectividade funcional da paisagem para morcegos nectarívoros, o que acredito ser mais relevante para pontinha, com foco em avaliar a resiliência da cadeia produtiva e manutenção das práticas tradicionais, e realizar a co-criação de cenários com a comunidade.
    74	
    75	#set heading(numbering: "1.1.") // ta aqui para não contar como página
    76	
    77	#line(length: 100%, stroke: 0.3pt)
    78	
    79	
    80	#outline(depth: 2)
    81	#pagebreak()
    82	
    83	// Hide anything tagged with <skip>
    84	// Desativar isso para poder juntar numa bibliografia única no final
    85	#show <skip>: none
    86	#show <nota>: none
    87	#show <post-it>: none
    88	#show <projetos-paralelos>: none
    89	#show <citation-needed>: none
    90	
    91	
    92	// CAPÍTULOS
    93	// #include "chapters/1.intro.typ"
    94	#include "chapters/2.methods.typ"
    95	#include "chapters/3.results.typ"
    96	// #include "chapters/4.discussion.typ"
    97	
    98	#pagebreak()
    99	TIRAR DEPOIS PRA JUNTAR NUM DOC SÓ SEM BIBLIOGRAFIA NO MEIO
   100	// Não vai funcionar por enquanto por conta de bibliografias duplicadas
   101	= Referências Bibliográficas
   102	#bibliography(
   103	  (
   104	    "refs.bib",
   105	    // "chapters/refs/1_intro.bib",
   106	    // "chapters/refs/2_methods.bib",
   107	    // "chapters/refs/3_results.bib",
   108	    // "chapters/refs/4_discussion.bib"
   109	   ),
   110	  style: "apa",
   111	  title: none,
   112	  full: false
   113	)

```


## Assistant

<thinking>
I'm reading through the full methods file, lines 1 to 206, and checking the short results file for context. The user wants the chapters turned into a publication-quality paper with the standard manuscript sections, so I'm planning how to structure that work.

I'm going to look up where the analysis folder lives, since the notes point to "ai food/analysis/" and I haven't located it yet. Once I find it I can check the outputs against what the chapters claim.


</thinking>

Methods is the longest chapter, so I'll read it in full. I also need the analysis outputs from the earlier threads to ground the Results section.

**Tool Call: Read file `dissertação/chapters/2.methods.typ` (lines 1-206)**
Status: Completed

```9. Trabalho final/dissertação/chapters/2.methods.typ
     1	#import "temp_conf.typ": *
     2	#import "../confs/utils.typ": *
     3	#import "../etc/tables.typ" :*
     4	#import "../etc/formulas.typ" :*
     5	// Change "Figure" to your desired text (e.g., "Fig." or "Figura")
     6	#set figure(supplement: [Fig.])
     7	
     8	// Change "Equation" to your desired text (e.g., "Eq." or "Equação")
     9	#set math.equation(supplement: [Eq.])
    10	#set heading(numbering: "1.1.") // ta aqui para não contar como página
    11	
    12	= Métodos
    13	== Área de estudo e escalas de análise
    14	  #post-it(
    15	    [#text(size:8pt,[Incluir texto\
    16	    CAR: MG-3147402-031B373B36064777A4B3CA5E1F8B5D79 \
    17	    Processo INCRA reguãlarizaço: 54170.002490/2004-98])]
    18	  ) // Números dos processos do CAR e INCRA
    19	  A área de estudo compreende os municípios de Paraopeba e Caetanópolis, nos quais estão inseridos o Território Quilombola de Pontinha. A comunidade ocupa uma área de 1.182 hectares, parcela aqui denominada Área ocupada de pontinha, sendo o território total, #highlight([como registrado no CAR]), de 12,4 mil hectares @fig-area.
    20	
    21	  #figure(image("images/methods/mapa.png", width:50%), caption: [Área de estudo.]) <fig-area>
    22	
    23	== Aquisição de dados
    24	  Para análise da série histórica foi utilizada a base cartográfica da Coleção 11 do Mapbiomas @souza2020 com resolução de 30m.
    25	
    26	  #[
    27	    _PlanetScope_:
    28	    A empresa de imagem de satélites Planet possui mais de 200 satélites que fornecem imagens diárias de todo o planet em altas resoluções (3\~4m). Apesar de as imagens serem comercializadas a alto custo, a Planet disponibiliza o acesso à essas imagens de graça para fins acadêmicos por meio do seu #abrev([Programa de Educação e Pesquisa (_Education and Research Program_)]).
    29	    O programa dá acesso a até 3,000km² por mês de imagens obtidas dos satélites das missões RapidEye e PlanetScope. As imagens utilizadas para esse trabalho foram obtidas da frota de satélite _Dove_ e o instrumento _SuperDove_.
    30	  ] <projetos-paralelos> // Parágrafo de sobre aquisição de imagens no Planet
    31	  #post-it(
    32	    [Acabei usando landsat 9 para pegar a banda SWIR e compor o índice de NDBI pro RF, mas não acho que ele seja estritamente necessário.]
    33	  ) <projetos-paralelos> // Bandas utilizadas
    34	
    35	== Análise de Uso e Cobertura do Solo
    36	    Os dados de LULC foram analisados em intervalos de cinco anos, de 1985 até 2025, resultando na análise de 9 anos (1985, 1990, 1995, 2000, 2005, 2010, 2015, 2020, 2025). Esse intervalo de resolução temporal permite a análise de mudanças estruturais na paisagem em escalas de tempo maiores sem perder a capacidade de diferenciação estrutural, e reduz a demanda computacional necessária para análise das métricas da paisagem @morales2026.
    37	    #[// Apud
    38	      - Alta autocorrelação temporal e diferenciação estrutural limitada à nível de paisagem (#ref([\@kennedy2018]))
    39	      - Esse intervalo espacial permite a análise em análises de fragmentação e conectividade, onde mudanças estruturais na paisagem ocorrem geralmente em maiores escalas de tempo. (#ref([\@song2018 \@vogelmann2012 \@winkler2021]))] <nota>
    40	
    41	    As análises de uso e cobertura do solo foram realizadas utilizando a métrica de proporção da paisagem (PLAND), que calcula a porcentagem de área que cada classe de uso e cobertura ocupa na paisagem, por meio da biblioteca _landscapemetrics_ @landscapemetrics, versão 2.2.1, em ambiente virtual R, versão 4.5.2.
    42	
    43	
    44	  === Reclassificação
    45	    Para simplificar a análise em classes representativas de cada uso e cobertura, as classes presentes na área do estudo da Coleção 11 do MapBiomas foram reclassificadas. A @id-reassign apresenta as reclassificações realizadas.
    46	
    47	    As classes de campo alagado e área pantanosa; formação campestre e afloramento rochoso foram classificadas em uma única classe de formação campestre.
    48	    O único cultivo que possuia uma classe própria foi a Soja, que foi agrupada com as outras Lavouras Perenes. // Talvez reagrupar tudo em uma única lavoura.
    49	
    50	    #id_reassign <id-reassign> // Tabela de reclassificação (vide table.ytp)
    51	
    52	
    53	
    54	== Análise da dinâmica florestal
    55	  A análise da dinâmica florestal foi feita com base na metodologia utilizada por #prose(<morales2026>).
    56	  Considerando que a cobertura florestal nunca é homogênea, e diferentes manchas de floresta podem se encontrar em diferentes estágios de sucessão, em cada ano da série histórica foram observados os eventos que ocorreram em cada remanescente de floresta, dado o ano ($t_n$) e o ano imediatamente anterior ($t_{n-1}$). Considerou-se floresta estável quando há presença de floresta em $t_n$ e $t_{n-1}$; Ganho florestal foi definido como a presença de floresta em $t_n$ e a ausência de floresta em $t_{n-1}$; e Perda Florestal como a ausência de floresta em $t_n$ e a presença de floresta em $t_{n-1}$.
    57	
    58	  Dessa maneira, primeiramente foram gerados mapas binários de cobertura florestal ($1="floresta", 0="não floresta"$), e subsequentemente, cada píxel de cada raster da série histórica foi categorizado conforme as fórmulas _abaixo_. #nota([Ver como citar equações concatenadas (Eq.1-3)])), utilizando a biblioteca virtual _terra_, versão 1.9-50, em linguagem R, versão 4.5.2. O pacote _terra_ fornece métodos para análise e manipulação de dados espaciais em vetor e raster @hijmans2020. #[Incluir versão do R e terra]<citation-needed>
    59	
    60	
    61	  #event_stable <estavel>
    62	  #event_gain <ganho>
    63	  #event_loss <perda>
    64	
    65	  A cobertura florestal em 1995 foi definida como 100% floresta _estável_, devido à impossibilidade de aplicar a metodologia em anos anteriores, dado que é o primeiro ano disponível. Como não é possível afirmar que todos os fragmentos florestais consistem em floresta primária ou avançada, considerou-se _Floresta Persistente_ a cobertura florestal em todo ano subsequente a 1985, e adotou-se o termo _Floresta em Regeneração_ para remanescentes de floresta que resultam do _ganho_ florestal.
    66	
    67	  Além disso, para analisar o padrão de desmatamento florestal na região analisada, foi identificado se o desmatamento ocorreu em floresta persistente ou regenerativa, permitindo identificar a proporção dessas duas classes de cobertura florestal anualmente. Para tal cálculo, utilizou-se as seguintes fórmulas, também com o pacote _terra_:
    68	
    69	  #persistent_loss <perda-persistente>
    70	  #regenerating_loss <perda-regeneração>
    71	
    72	  Então em cada ponto da série foi analizada a proporção entre floresta _estável, perdida_ e _ganha_, a proporção de desmatamento florestal em floresta _persistente_ e em _regeneração_, e a proporção de floresta _persistente_ e _em regeneração_ na área total.
    73	
    74	== Análise da estrutura funcional das manchas florestais
    75	  Para a análise das manchas florestais, para cada classe de Uso e Cobertura do Solo foi analisada o número de fragmentos (NP), a área em hectares #[conferir se é isso mesmo] <citation-needed>(Area), a proporção da classse na paisagem (PLAND), a complexidade do formato de mancha, por meio do índice de forma (Shape Index), e a distância Euclidiana para o vizinho mais próximo (ENN). As métricas da paisagem foram analisadas utilizando o pacote _landscapemetrics_ @landscapemetrics, versão 2.2.1, em ambiente virtual R, versão 4.5.2.
    76	
    77	  Essas métricas de paisagem permitem inferir a mudança espaço temporal da paisagem florestal no contexto de ecologia da paisagem. Ao analisar a quantidade e área de fragmentos ao longo do tempo, podemos inferir possíveis mudanças na riqueza, fragmentação e capacidade de suporte dos fragmentos de abrigar espécies @lausch2015.
    78	
    79	  As manchas florestais foram classificadas em cinco grupos (< 10ha, 10-60ha, 60-180ha, 180-400ha, >400ha) com base na área, de acordo com sua possível capacidade de suporte funcional para morcegos. #nota("Tem que melhorar esse texto").
    80	
    81	
    82	  === Shape Index
    83	  O índice de forma da mancha (shape index) é calculada como a razão entre o perímetro da mancha e o mínimo perímetro possível para uma mancha de mesma área, mas formato diferente #nota("como um quadrado ou um círculo, necessário ver qual é utilizado pelo R"). Como ambos são medidos em unidades de área, o shape index é uma medida de forma relativa, adimensional, e permite inferir a complexidade do formato da mancha e o efeito de borda que ocorre sobre o fragmento.
    84	
    85	
    86	
    87	#[== Reconstrução de mapas de uso e cobertura do solo em resolução 3x3 por meio das imagens do PlanetScope
    88	#nota([
    89	Acredito que essa parte está bem adiantada. Já tenho o código para alguns modelos, e só seria necessário roda-los nas imagens de satélite finais, que pretendo produzir por meio de composição de mosaico, utilizando várias imagens mensais, assim que definir como será a análise de serviços ecossistêmicos.
    90	])
    91	
    92	Para a classificação do Uso e Cobertura de Terra na resolução de 3 metros, foram testados dois modelos de classificação: um supervisionado e um não supervisionado. Ambos foram utilizados na mesma imagem ortoretificada, com reflectância da superfície.
    93	
    94	Ambas as análises foram realizadas utilizando a biblioteca do Python de aprendizagem de máquina _scikit-learn_, versão 1.9.0 @scikit-learn.
    95	
    96	=== Modelo de Random Forest
    97	// Tal análise foi realizada utilizando a biblioteca do Python _scikit-learn_, versão 1.9.0 @scikit-learn
    98	#nota([
    99	n_estimators=100,
   100	criterion="gini",
   101	max_depth=None,
   102	min_samples_leaf=1,
   103	min_samples_split=2,
   104	])
   105	Foi empregado o algoritmo de aprendizado de máquina Random Forest para a classificação por meio das bandas vermelha, verde, azul, próxima ao infravermelho (NIR), nova borda vermeda, verde I, azul costal e amarelo do instrumento _SuperDove_, além dos índices NDVI (_Normalized Difference Vegetation  Index_), NDBI (_Normalized Difference Built-up Index_) e NDWI (_Normalized Difference Water Index_), em um raster multibandas. #highlight([Para construção do NDBI, a foi utilizado o Landsat 9.])
   106	
   107	
   108	/* Talvez seja necessário ground Truth. */
   109	
   110	=== Modelo de Mistura Gaussiana com Inferêcia Bayesiana Variacional
   111	#nota([Esse é um modelo mais complicado que a IA criou uma pipeline de análise. Foi uma coisa que eu explorei mais de curiosidade após ler o aritgo de #cite(<le2025>, form: "prose"), e não sei onde e como encaixaria na tese ou no artigo da disciplina. Mas de qualquer jeito deixo aqui.])
   112	
   113	// Tal análise foi realizada pelo biblioteca do Python _scikit-learn_, versão 1.9.0 @scikit-learn
   114	Foi utilizado um modelo de classificação não supervisionado, foi utilizado um Modelo de Mistura Gaussiana com Inferência Bayesiana Variacional #abrev([_Variational Bayesian Gaussian Mixture_ - VBGMM]), que já apresentou sucesso na classificação de paisagens heterogênenas com distintos cultivos e usos e cobertura de terra, em diferentes partes do mundo @le2025.
   115	
   116	==== Pós classificação
   117	#nota([Considerando os resultados dos modelos, acredito que pode ser necessário fazer alguns ajustes manuais aos rasters de LULC finais, mas acho necessário decidir o a pergunta/foco de serviços ecossistêmicos para o fazer o ajuste fino em acordo.])
   118	] <projetos-paralelos> // Parágrafos sobre classificação das imagens 3m via RF, VBGMM e pós classificação
   119	
   120	#[ === InVEST Suite
   121	  #nota([
   122	    Originalmente pensei em avaliar serviços ecossistêmicos utilizando cada célula como proxy. Mas o pensamento evoluiu a medida que lí sobre o tema, e o que vem a seguir é o que eu tenho pensado em fazer para a avaliação de serviços ecossistêmicos, no entanto, nada está feito:
   123	  ])
   124	
   125	  A suite de modelos do InVEST (_Integrated Valuation of Ecosystem Services and Tradeoffs_) é um conjunto de modelos para mapeamento e avaliação de serviços ecossistêmicos. A suite consiste de 26 modelos. Iniciando no projeto de pesquisa fiz uma análise preliminar dos 23 modelos, restando 13 que julguei interessantes para pontinha. A @fig-exclusion mostra os modelos, critérios de julgamento para exclusão, e modelos restantes.
   126	  #figure(image("images/methods/InVEST_exclusion.png", width: 80%), caption: [Modelos do Invest e avaliação preliminar.]) <fig-exclusion>
   127	  Dos 13 modelos restantes, dei uma debruçada no manual da suite, coletei o que de dado é necessário para rodar cada modelo, o que pode ser encontrado em anexo no material suplementar desse relatório.
   128	
   129	  ==== Avaliação de Qualidade de Habitat e modelo de Risco de Habitat
   130	  O modelo de qualidade modela a ualidade e raridade de habitats na paisagem como proxy para biodiversidade. Já o modelo de risco modela os riscos cumulativos à habitats e espécies por atividades humanas, e explora suas consequências.
   131	  Em comparação ao de qualidade de habitat, o modelo HRA é melhor para ver o risco atual e futuro que as atividades humanas representam para priorizar decisões de manejo.
   132	
   133	  #nota([Enquanto não exatamente relacionado à serviços ecossistêmicos, esse é um modelo que está prensente na suite do InVEST que eu acho que pode ser interessante para embasar algumas escolhas e estudos futuros pra área. Já rodei os dados de teste para garantir que consigo rodar o modelo na minha máquina.])
   134	
   135	  O modelo de avaliação de risco de habitat do inVEST possibiita a avaliação do risco cumulativo que atividades humanas representam para habitats, e permite explorar as consequências para a entrega de serviços ecossistêmicos e biodiversidade.
   136	  O modelo incorpora duas dimensões de informação para calcular risco ou impacto sobre componentes do ecossistema. Essas dimensões são exposiçao e consequência @fig-1.
   137	  #figure(image("images/risk_plot.jpg")) <fig-1>
   138	
   139	  *Exposição* é o grau no qual um habitat experiênica um estressor, dado a efetividade das práticas de manejo. \
   140	  *Consequência* é a resposta específica daquele habitat a determinada exposição. Consequência incorpora a sensibilidade de cada habitat aos efeitos de um estressor, e a resiliência, ou habilidade do habitat de resistir ou recuperar de um extressor à qual está sendo exposto.
   141	
   142	  #nota([
   143	    Para embasar os pesos, além de um processo participativo com a comunidade, pensei em utilizar da análise de fragmentação/mudança do uso e cobertura do solo.])
   144	
   145	  Para basear as escolhas dos pesos de exposição e consequência, a série histórica foi analisada visualmente, e foram feitas as análises das seguintes métricas da paisagem #highlight([Edge Density, Mean Patch Area, Core Area Index, Euclidian Nearest-Neighbor]).
   146	  As análises foram realizadas em ambiente virtual no R (versão 4.5.2) utilizando a biblioteca landscapemetrics @landscapemetrics, versão 2.2.1.
   147	
   148	  - Densidade da Borda (_Edge Density_): Padroniza a borda para uma unidade em área que facilita a comparação entre paisagens de diferetentes tamanhos;
   149	  - Tamanho médio da mancha (_Mean Patch Area_): representa a função do número de manchas na classe, e a área total da classe;
   150	  - Índice de Área do Núcleo (_Core Area Index_): quantifica o quanto da mancha é composto da área de núcleo, definida pelo #highlight([TEM QUE DE DEFINIR O BUFFER]) buffer que desigina a área de borda;
   151	  - Vizinho mais próximo euclidiano (Euclidian nearest-neighbor): é a distância (m) de uma mancha para a mancha de mesmo tipo mais próxima.
   152	
   153	  ==== Scenario Generator: Proximity Based
   154	  Da mesma forma como os modelos de avaliação de qualidade e risco, o modelo de gerador de cenários não está relacionado com serviços ecossistêmicos, mas pode ser uma ferramenta interessante para o trabalho na parte de formação de formação de cenários (@cenarios).
   155	
   156	  ==== Modelos de _Carbon Sequestration and Storage_ e _Forest Carbon Edge Effect_
   157	  São dois modelos que medem o estoque e sequestro de carbono, o segundo levando o efeito de borda em florestas tropicais, segundo o método descrito em #prose(<chaplin-kramer2015a>).
   158	  Acredito que dados de radar podem ser utilizados para estimar a quantidade de biomassa acima do solo, e acredito já ter visto dados sobre a biomassa abaixo do solo (raizes) para o cerrado sendo estimadas, que poderia ser utilizada como um proxy.
   159	
   160	  ==== Modelos relacionados a bacia hidrográfica: Annual Water Yield, Nutrient Delivery Ratio, Sediment Delivery Ratio e Seasonal Water Yield <modelos_bacias>
   161	  O quilombo de pontinha está inserido integralmente na Bacia do Rio São Francisco, e na Bacia do Rio Paraopeba, tocando marginalmente na sub bacia do Ribeirão Cipó (@bacias), segundo o #prose(<ibge2021>).
   162	  #figure(image("images/methods/bacias.png", width:50%), caption: [Pontinha num contexto de bacias.]) <bacias>
   163	
   164	  - O modelo de *Annual Water Yield* estima as relativas contribuições do rendimento de água por diferentes partes da paisagem para a bacia e sub bacias, fugindo um pouco do escopo que pretendia.
   165	  - O modelo *Seasonal Water Yield* estima os esforços com foco em temporadas (seca, chuva), e a acho que pode ser utilizado fora de um contexto de drenagem de bacias. #highlight([Parece o mais promissor]).
   166	  - *Nutrient Delivery Ratio e Sediment Delivery Ratio* mapeia o movimento de nutrientes e sedimentos em bacias e seus transportes a jusante nos cursos d'agua. Também são realizados a  nível de bacia, também fugindo um pouco da escala de Pontinha.
   167	
   168	
   169	
   170	  ==== Crop production percentile e regression
   171	  Estimam o rendimento e o valor de nutrientes de diferentes culturas de acorco com o raster de uso e cobertura do solo e não se encaixam com o propósito da pesquisa.
   172	
   173	  ==== Modelo de polinização, qualidade cênica <polinização>
   174	  - O modelo de polinização é calibrado apenas para abelhas, não podendo ser para o Pequi. No entando, poderia ser utilizado para medir a contribuição da área ocupada do quilombo para pastagem e cultivos no entorno.
   175	
   176	
   177	  e o de qualidade cênica não acho que é relevante.
   178	
   179	  == Modelagem conectividade funcional para polinizadores do Pequi.
   180	  Encontrei alguns artigos sobre polinização do pequi @dias2017  @amaral2018 @collevatti2010, e alguns artigos sobre a movimentação de morcegos na paisagem @aguiar2014 e efeitos de mudança de habitat sobre morcegos @deoliveira2017,
   181	  e mudanças climáticas sobre o pequi @silva2019 @vitorino2020.
   182	
   183	
   184	
   185	
   186	
   187	
   188	
   189	
   190	  // == Reconstrução dos processos (licitações da terra)
   191	  // opicional, caso alguem queira entrar.
   192	] <projetos-paralelos>
   193	
   194	#[== Cenários<cenarios>
   195	  // @borjeson2006
   196	  // #ideia(Como a visão de mundo afeta a exploração territorial dos cenários? Devemos nos permitir)
   197	  #nota([Essa parte do meu projeto ainda não está definida, mas acredito que seja possível encaixar algum elemento de sócio, criar cenários participativos por meio de entrevistas/questionários. De qualquer forma, abaixo está o que eu pensei a respeito:])
   198	
   199	  - Resiliência frente à mudanças climáticas;
   200	  - Como a regularização fundiária poderia mudar o cenário do Território Quilombola de Pontinha?
   201	  - Utilizar o mapa de 1985 como linha de base para medir algum processo.
   202	] <projetos-paralelos>
   203	
   204	
   205	#bibliography("../refs.bib", style: "apa")<skip>

```


**Tool Call: Find paths matching “`**/ai food/**`”**
Status: Completed

```json
{
  "offset": 0,
  "current_matches_page": [
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/ai food",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/ai food/analysis",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/ai food/analysis/analysis.R",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/ai food/analysis/f1_pland.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/ai food/analysis/f2_class_metrics.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/ai food/analysis/f3_forest_size.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/ai food/analysis/f4_savanna_size.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/ai food/analysis/relatorio.md",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/ai food/useful_objects.r"
  ],
  "all_matches_len": 9
}
```

**Tool Call: Find paths matching “`**/*resultado_brutos*`”**
Status: Completed

```json
{
  "offset": 0,
  "current_matches_page": [],
  "all_matches_len": 0
}
```

## Assistant

<thinking>
I'm going to read relatorio.md and check for the metrics script. The CSV didn't show up under the "*resultado_brutos*" glob, so it may be named differently or sit somewhere outside the indexed paths. I'll open the report and grep for the script.


</thinking>

The analysis report is the key source for the Results section. I'll read it, plus the R script and the bibliography file.

**Tool Call: Read file `dissertação/ai food/analysis/relatorio.md`**
Status: Completed

```9. Trabalho final/dissertação/ai food/analysis/relatorio.md
     1	# Analysis of `resultado_brutos.csv` (1985–2025)
     2	
     3	Method reference: Morales & Valente (2026), *J. Biogeography* 53:e70272. Code: `analysis.R` (same folder). Tables: `t*.csv`. Figures: `f*.png`.
     4	
     5	## 0. Data
     6	
     7	| Item | Value |
     8	|---|---|
     9	| Dates | 1985, 1990, …, 2025 (9 snapshots, 5-year step; the paper uses 1986–2021, 8 snapshots) |
    10	| Levels | class (8 metrics × 10 classes), landscape (`np`, `ai`), patch (`area`, `enn`, `shape`; 55,135 rows) |
    11	| Total area | 148,091 ha (1,481 km²). The paper's basin is 1,549.75 km², so this is a different extent or clip. |
    12	| Integrity | Σ`ca` is constant across years. Σ`pland` = 100. Σ patch area = `ca` (error 1e-11). Patch count = `np` in all class × year cells. |
    13	
    14	Units: area in ha, ENN in m, `pland`/`ai` in %.
    15	
    16	## 1. Land-cover composition (`pland`, % of landscape)
    17	
    18	| Class | 1985 | 1990 | 2000 | 2010 | 2020 | 2025 | Δ 1985→2025 (ha) |
    19	|---|---|---|---|---|---|---|---|
    20	| Forest formation | 22.8 | 16.6 | 14.1 | 13.0 | 13.7 | 13.7 | **−13,429 (−39.8%)** |
    21	| Savanna formation | 8.4 | 5.3 | 5.3 | 6.0 | 7.1 | 6.8 | −2,348 (−18.9%) |
    22	| Grassland formation | 9.0 | 9.8 | 9.2 | 9.4 | 8.4 | 7.6 | −1,940 (−14.6%) |
    23	| Silviculture | 0.5 | 1.7 | 3.2 | 5.9 | 8.7 | 8.7 | **+12,014 (×15.9)** |
    24	| Pasture | 55.8 | 63.1 | 64.2 | 61.2 | 56.4 | 56.5 | +958 (+1.2%) |
    25	| Perennial crop | 0.005 | – | 0.015 | 0.002 | 0.35 | 0.61 | +895 |
    26	| Annual crop | 0.12 | 0.08 | 0.48 | 1.25 | 1.98 | 2.45 | +3,453 (×21) |
    27	| Urban | 2.4 | 2.4 | 2.3 | 2.0 | 2.0 | 2.2 | −318 (−8.9%) |
    28	| Mining | 0.02 | 0.23 | 0.50 | 0.65 | 0.65 | 0.70 | +1,004 (×30) |
    29	| Water | 0.93 | 0.87 | 0.71 | 0.68 | 0.63 | 0.73 | −289 (−21%) |
    30	
    31	Main points:
    32	
    33	- **Pasture is the matrix, but it is not shrinking much overall.** It jumps +10,758 ha between 1985 and 1990 and peaks at 96,605 ha in 1995. It then declines to 83,649 ha in 2025, which is −13.4% from the peak but +1.2% over the whole series. The paper reports a 33.8% pasture decline. This dataset does not reproduce that figure, so the pasture class definition probably differs from the paper's (see §6).
    34	- **Silviculture is the main land-use change.** It grew ×16 (808 → 12,822 ha), with the fastest growth in 2005–2015 (+3,100 ha per 5 years) and a plateau after 2020 (−71 ha in 2020–2025). It is now larger than the savanna class.
    35	- **Annual crops, perennial crops and mining are small but accelerating.** Perennial crop went from 8 ha to 903 ha, mostly after 2015.
    36	- **The native-vegetation sum shows a strong 1985→1990 drop and then an apparent stability.**
    37	
    38	| Native vegetation | 1985 | 1990 | 1995 | 2000 | 2005 | 2010 | 2015 | 2020 | 2025 |
    39	|---|---|---|---|---|---|---|---|---|---|
    40	| Forest + savanna (ha) | 46,165 | 32,331 | 28,413 | 28,819 | 28,864 | 28,146 | 30,081 | 30,930 | 30,389 |
    41	| Forest + savanna (% of landscape) | 31.2 | 21.8 | 19.2 | 19.5 | 19.5 | 19.0 | 20.3 | 20.9 | 20.5 |
    42	
    43	From 1995 onward the forest + savanna share stays in a 19–21% band. This is the same "apparent stability at ≈20%" described in the paper, which suggests the paper's "forest" corresponds to classes 1 + 2 here (inference). The 1985–1995 collapse (−17,750 ha) is not in the paper's narrative.
    44	
    45	## 2. Forest formation: configuration (class-level)
    46	
    47	| Metric | 1985 | 1990 | 2000 | 2010 | 2020 | 2025 | Trend |
    48	|---|---|---|---|---|---|---|---|
    49	| `np` | 2,438 | 2,272 | 2,293 | 2,378 | 2,539 | 2,510 | ↓ then ↑ (+10.5% since 1990) |
    50	| `area_mn` (ha) | 13.8 | 10.8 | 9.1 | 8.1 | 8.0 | 8.1 | ↓ then flat |
    51	| `ai` (%) | 88.1 | 86.8 | 85.3 | 83.9 | 83.9 | 83.8 | monotonic ↓ |
    52	| `clumpy` | 0.846 | 0.841 | 0.828 | 0.816 | 0.813 | 0.813 | monotonic ↓ |
    53	| `contig_mn` | 0.566 | 0.570 | 0.563 | 0.563 | 0.554 | 0.561 | ≈ flat |
    54	| `cpland` (%) | 15.9 | 11.0 | 8.9 | 7.8 | 8.2 | 8.2 | ↓ then flat |
    55	
    56	- `ai` and `clumpy` fall in every interval (Spearman ρ = −0.98 and −1.00, n = 9, so descriptive only). **Forest has become less aggregated throughout the series, even after its area stabilised.**
    57	- Since 1990, `np` has risen (ρ = +0.98) while `area_mn` has fallen. This is the signature of subdivision and creation of small patches, not of consolidation.
    58	- 2010→2025 is the one period of recovery: forest area +1,080 ha (+5.6%). `np` also rose (+5.5%), and `ai` and `clumpy` did not recover. The gain is therefore in new small patches, not in infilling or connecting existing ones.
    59	- `cpland` (core-area-like share of the landscape) is a poor indicator here because it simply follows area.
    60	
    61	Other classes (see `f2_class_metrics.png`):
    62	
    63	- **Savanna.** `ai` fell to 78.3 in 1995 and has risen to 81.1 since. `np` fluctuates (1,079–1,502) and `area_mn` has recovered from 5.8 to 7.7 ha. Its trends are not significant (p > 0.3).
    64	- **Grassland.** `np` collapsed 1,631 → 518 (−68%), with `area_mn` rising 8 → 25 ha (2015). This looks like consolidation or conversion of small grassland patches, in contrast to forest.
    65	- **Silviculture.** `ai` rose 88.9 → 94.4 and `np` rose 55 → 296. These are large, compact stands.
    66	- **Urban.** `np` fell 431 → 182 while `area_mn` doubled (8.3 → 17.9 ha). This is coalescence of urban patches.
    67	- **Water.** `np` rose 413 → 608 and `area_mn` fell 3.3 → 1.8 ha (many small water bodies). `ca` hit a minimum in 2015 (814 ha).
    68	
    69	## 3. Forest formation: patch size classes (paper thresholds)
    70	
    71	Number of patches and share of forest area, by size class:
    72	
    73	| Class | n 1985 | n 2025 | % patches 1985 → 2025 | % forest area 1985 | 2000 | 2010 | 2025 |
    74	|---|---|---|---|---|---|---|---|
    75	| <10 ha | 2,119 | 2,170 | 86.9 → 86.5 | 12.6 | 18.7 | 22.2 | 21.5 |
    76	| 10–50 ha | 226 | 265 | 9.3 → 10.6 | 14.2 | 26.5 | 27.1 | 28.1 |
    77	| 50–100 ha | 46 | 40 | 1.9 → 1.6 | 9.3 | 11.7 | 15.7 | 13.7 |
    78	| 100–400 ha | 36 | 31 | 1.5 → 1.2 | 22.2 | 28.8 | 24.8 | 25.5 |
    79	| **>400 ha** | **11** | **4** | 0.45 → 0.16 | **41.6** | 14.2 | 10.2 | 11.2 |
    80	
    81	- **The very large patches were largely lost.** Between 1985 and 2010, >400 ha patches fell from 11 to 3, and the area they held from 14,040 to 1,967 ha (−86%). After 2010 they recovered slightly (4 patches, 2,269 ha).
    82	- The **largest forest patch shrank from 3,436 ha (LPI 2.32%) in 1985 to 785 ha (0.53%) in 2025**. The top-10 patches held 40.2% of forest area in 1985 and 18.5% in 2025.
    83	- Because the big patches fragmented, forest area moved into small and medium classes. The <10 ha class holds 21.5% of forest area (12.6% in 1985), and 10–50 ha holds 28.1% (14.2%).
    84	- Patch counts are stable. <10 ha patches make up 86–87% of all patches in every year, matching the paper's 84–88%.
    85	- **Shape (SHAPE_MN).** Within each size class it is almost constant, and it rises with patch size (<10 ha: 1.64; 10–50: 2.6; 50–100: 3.3; 100–400: 4.0–4.6; >400: 6.4–8.1). The paper's mean values for >400 ha patches are higher (10–13), probably because it merges forest and savanna into one class. Forest area-weighted shape fell 5.5 → 3.4, i.e. the large, complex patches were replaced by simpler ones.
    86	- **Isolation (ENN).**
    87	  - Mean ENN of <10 ha patches rose from 141 m (1985) to a peak of 173 m (2000) and then fell to 160 m (2025). It is still higher than in 1985.
    88	  - The share of forest patches within ≤200 m of a neighbour fell from 80.7% (1985) to 71.2% (2000) and recovered to 75.7% (2025). That is lower than in 1985.
    89	  - ≤100 m: 55.3% → 42.9% (2005) → 46.4%.
    90	  - The ENN of >400 ha patches is at the floor value (57.65 m, 2 pixels) in all years.
    91	  - The paper reports a "gradual decrease" of ENN in small classes. Here ENN decreases after ~2000 but has not returned to the 1985 level.
    92	
    93	Savanna (`t2_savanna_size_classes.csv`): there is only one >400 ha patch (1985, 409 ha). Since then the 100–400 ha class has grown from 9 to 13 patches and from 11.8% to 20.6% of savanna area. The 10–50 ha class holds ~35–43% of area. Savanna has been consolidating while forest has not.
    94	
    95	## 4. Landscape level
    96	
    97	`np` fell from 7,020 (1985) to 5,714 (1995). It then rose steadily to 6,434 (2025), +12.6% since 1995. `ai` rose from 89.8 to 92.0 (1995–2005) and has declined to 90.9 since. Landscape-wide, the matrix became more patchy again after 2005, with silviculture, annual crops and forest patches adding new patches.
    98	
    99	## 5. Synthesis
   100	
   101	1. **Phase 1 (1985–1995): large native-vegetation loss.** Forest −11,570 ha, savanna −6,180 ha. Pasture (+13,900 ha) and silviculture (+3,700 ha) expand. The biggest forest patches are subdivided.
   102	2. **Phase 2 (1995–2010): slow forest loss and fragmentation without large area change.** Forest −2,940 ha, `np` stable, `ai`/`clumpy` keep falling. Large patches keep shrinking.
   103	3. **Phase 3 (2010–2025): partial recovery.** Forest +1,080 ha, savanna +1,163 ha, grassland −2,567 ha. Silviculture takes +4,120 ha, pasture −6,950 ha. New forest is mainly small patches, so aggregation does not improve for forest (`ai` flat), while isolation improves slightly (ENN, % patches ≤200 m).
   104	
   105	The main message is the same as the paper's. A flat forest percentage (≈ 19–21% for forest + savanna since 1995) hides continued structural change. The pattern here differs in direction from the paper's in one respect: in this dataset forest aggregation (`ai`, `clumpy`) declines and the large-patch share of forest area shrinks, while the paper reports increasing aggregation and a recovery of the >400 ha class to 33.5%. Possible reasons are in §6.
   106	
   107	## 6. Caveats and recommended checks
   108	
   109	1. **Forest and savanna are separate classes.** The paper merges forest and cerradão into one "native forest" class before computing patches. Here, classes 1 and 2 are analysed separately, so touching forest and savanna patches are split. This inflates patch counts, lowers area and shape of the largest patches, and probably explains the different >400 ha and SHAPE results. **Recommendation:** merge 1 + 2 and recompute patch metrics for a like-for-like comparison with the paper.
   110	2. **The 1985→1990 step is very large** (forest −27%, savanna −37%, pasture +13%, mining ×10). The paper's series starts in 1986 and shows ~0.7% variation in forest cover until 2011. Check a 1985→1990 transition matrix, and annual maps 1985–1990, to see whether this is real change or a classification discontinuity in the first years of the MapBiomas series. It drives most of the 1985–2010 declines in forest area, `ai` and >400 ha patches. All trends computed over 1985–2025 inherit this.
   111	3. **Different data or reclassification from the paper.** Total area (1,481 vs 1,550 km²), pasture trajectory (+1.2% here vs −33.8% there) and silviculture share (8.7% vs 11.7%) all differ. Pasture, agriculture and mosaic classes may have been mapped differently. Document the reclassification used.
   112	4. **Very small classes give unreliable metrics.** Perennial crop has a single 7.8 ha patch in 1985 and is absent (NA) in 1990 and 1995. Its `ai`/`clumpy` values are degenerate (e.g., 97.6 in 1985, 67.2 in 2010). Mining and annual crop in 1985–1995 (≤ 15–39 patches) are also unstable. Do not interpret these trends.
   113	5. **Plausible classification noise.** Urban area decreases 3,580 → 2,840 ha (1985–2005) and then rises. Urban cover rarely shrinks, so mixed-pixel noise or mining/urban confusion is possible. The water minimum in 2015 coincides with the 2014–2016 drought in SE Brazil (hypothesis, not tested).
   114	6. **Resolution and ENN.** Minimum patch area is 0.0831 ha (≈ 28.8 m pixel), and the minimum ENN is 57.65 m (2 pixels). ENN medians therefore take a few discrete values (57.65, 64.46, 81.53, 115.3 m …). Prefer means and the share of patches below a threshold over medians.
   115	7. **No transition or connectivity results are in the CSV.** Persistent vs regenerating forest, forest gain/loss events, graph PC, subnetworks and hotspots cannot be derived from these data. They need the rasters (`rasters_proj`) and Graphab. The claim of "rejuvenation" or "turnover hidden behind stability" is therefore not tested here. It is only consistent with the observed np/area/ai pattern.
   116	8. **n = 9 time points.** Spearman values are descriptive. They are strongly shaped by the 1985 point (for forest `np`, ρ = +0.73 over 1985–2025 and +0.98 over 1990–2025).
   117	9. **Class-level `np` includes 8-neighbour merging only if configured in the landscapemetrics call.** Confirm the neighbourhood rule (4 vs 8) used when the metrics were computed, since it directly changes `np`, `ai`, ENN and size-class counts.
   118	
   119	## 7. Suggested next steps
   120	
   121	1. Merge classes 1 + 2 and rerun the patch analysis (§3) for direct comparison with the paper.
   122	2. Build the 1985→1990 (and each later) transition matrix, and test whether to start the series at 1990.
   123	3. Compute forest gain/loss/stable per interval (paper Eq. 1–3), then persistent vs regenerating forest.
   124	4. If a connectivity analysis is planned, use a 200 m threshold as in the paper (or a sensitivity range of 50–500 m) in Graphab.

```


**Tool Call: Find paths matching “`**/*.bib`”**
Status: Completed

```json
{
  "offset": 0,
  "current_matches_page": [
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/material suplementar/imagens_anotações/Itens exportados.bib",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/refs.bib"
  ],
  "all_matches_len": 2
}
```

**Tool Call: Find paths matching “`**/*metrics_morales*`”**
Status: Completed

```json
{
  "offset": 0,
  "current_matches_page": [
    "/home/jpmr/Mestrado/9. Trabalho final/R/main/scripts/metrics_morales.r"
  ],
  "all_matches_len": 1
}
```

## Assistant

<thinking>
I'm weighing whether the publication should be in Portuguese, matching the dissertation, or in English, which is more typical for a paper, so I'm considering which language fits the venue best.

I'm still deciding between Portuguese and English for the write-up: the chapters are in Portuguese, but a publication would usually be in English. I'm leaning toward keeping the Results chapter in Portuguese for now, and I'll note the choice so it can be revisited.


</thinking>

The report flags the neighbourhood-rule question as unresolved. Before writing Methods text that depends on it, I'll check the script and which figure files actually exist.

**Tool Call: Search files for regex `directions|calculate_lsm|metricas_selecionadas|reclass|merge|c\(1, *2`**
Status: Completed

Found 3 matches:

## Matches in 9. Trabalho final/R/main/scripts/metrics_morales.r

### arquivos › L1-11
```
library(terra)
library(landscapemetrics)
library(tidyverse)

# 1. Listar e carregar a série histórica do MapBiomas (1985-2025)
arquivos <- list.files("data/raw/5y_reclassify/", pattern = "\\.tif$", full.names = TRUE)
rasters_serie <- rast(arquivos)

# ATENÇÃO: O MapBiomas nativo usa WGS84 (graus). O landscapemetrics exige
# sistema projetado (metros) para calcular área e distância corretamente.
# Altere o EPSG para o fuso UTM da sua área de estudo (ex: 31983 = UTM 23S).
```

60 lines remaining in ancestor node. Read the file to see all.

### metricas_selecionadas › L19-29
```
metricas_selecionadas <- c(
  "lsm_c_np", # number of patches (class level)
  "lsm_l_np", # number of patches (landscape level)
  "lsm_p_area", # area (patch level)
  "lsm_c_area", # area (class level)
  "lsm_c_pland", # landscape proportion (class level)
  "lsm_c_cpland", # Core area percentage (class level)
  "lsm_c_ca", # Área total da classe. É uma medida de composição, representando a soma da área de todos as mancahs
  "lsm_c_area_mn", # Área média da mancha
  "lsm_p_shape", #shape index (patch level)
  # métricas de agregação
```

8 lines remaining in ancestor node. Read the file to see all.

### L44-49
```

# 4. Calcular as métricas para todos os anos da série
# calculate_lsm processa automaticamente todas as camadas do SpatRaster
resultados <- calculate_lsm(
                rasters_proj,  what = metricas_selecionadas, directions = 8) |>
              left_join(layer_dates, by = "layer") |>
```


**Tool Call: Find paths matching “`**/chapters/images/**`”**
Status: Completed

```json
{
  "offset": 0,
  "current_matches_page": [
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/methods",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/methods/GIS_part.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/methods/InVEST_exclusion.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/methods/bacias.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/methods/landscape_process.jpg",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/methods/mapa.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/methods/metzger_framework.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/LULC_analysis.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/RF_confusion_matrix.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/RF_predicted.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/VBGMM_cetto.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/forest_dynamics.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/forest_transitions_analysis.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/output.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/patches.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/planet.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/ridges.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/serie_histórica.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/teste.pgw",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/vbgmm_entropy.png",
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/risk_plot.jpg"
  ],
  "all_matches_len": 23
}
```

## Assistant

<thinking>
I've noticed the script sets directions to 8 in calculate_lsm, while the methods section only refers to rook contiguity. I also need to check whether 8 is the default in landscapemetrics for that function, since that determines whether the text and code actually match.

I'm going to check whether the default directions value in landscapemetrics is 8, though I can't confirm that without looking it up. Either way, the script explicitly passes 8, so I can state that from the file itself. The methods wording and the Portuguese text need to be aligned with that 8-neighbour setting, and the Results chapter should be rewritten as publication-ready prose using the existing figures and the Morales & Valente (2026) reference.

I'm planning to look at the four result figures, since I'd rather not write captions for content I haven't seen. I'll also confirm that the citation keys I need, such as morales2026 and landscapemetrics, are present in the bibliography.


</thinking>

The script explicitly passes `directions = 8`, which conflicts with the rook-rule description in the earlier thread. I'll keep that unresolved in the text rather than assert either. Next I'll check the figures I plan to cite and confirm which citation keys exist in `refs.bib`.

**Tool Call: Read file `dissertação/chapters/images/results/LULC_analysis.png`**
Status: Completed

`Image`

**Tool Call: Read file `dissertação/chapters/images/results/forest_dynamics.png`**
Status: Completed

`Image`

**Tool Call: Read file `dissertação/chapters/images/results/forest_transitions_analysis.png`**
Status: Completed

`Image`

**Tool Call: Read file `dissertação/chapters/images/results/patches.png`**
Status: Completed

`Image`

**Tool Call: Search files for regex `^@\w+\{(morales2026|landscapemetrics|souza2020|lausch2015|hijmans2020|kennedy2018|scikit-learn|le2025|chaplin-kramer2015a|berkes2003|clark2020|costanza2017)\b`**
Status: Completed

Found 11 matches:

## Matches in 9. Trabalho final/dissertação/refs.bib

### lausch2015 {Understanding and Quantifying Landscape Structure – {{A}} Review on Relevant Process Characteristics, Data Models and Landscape Metrics} › L1-11
```
@article{lausch2015,
  title = {Understanding and Quantifying Landscape Structure – {{A}} Review on Relevant Process Characteristics, Data Models and Landscape Metrics},
  author = {Lausch, Angela and Blaschke, Thomas and Haase, Dagmar and Herzog, Felix and Syrbe, Ralf-Uwe and Tischendorf, Lutz and Walz, Ulrich},
  date = {2015-01},
  journaltitle = {Ecological Modelling},
  shortjournal = {Ecol. Model.},
  volume = {295},
  pages = {31--41},
  issn = {03043800},
  doi = {10.1016/j.ecolmodel.2014.08.018},
  url = {https://linkinghub.elsevier.com/retrieve/pii/S0304380014003974},
```

5 lines remaining in ancestor node. Read the file to see all.

### hijmans2020 {Terra: {{Spatial Data Analysis}}} › L17-27
```
@dataset{hijmans2020,
  title = {Terra: {{Spatial Data Analysis}}},
  shorttitle = {Terra},
  author = {Hijmans, Robert J. and Brown, Andrew and Barbosa, A. Márcia and Cordano, Emanuele and Dyba, Krzysztof},
  date = {2020-03-20},
  pages = {1.9-50},
  publisher = {Comprehensive R Archive Network},
  doi = {10.32614/CRAN.package.terra},
  url = {https://CRAN.R-project.org/package=terra},
  urldate = {2026-11-16},
  abstract = {Methods for spatial data analysis with vector (points, lines, polygons) and raster (grid) data. Methods for vector data include geometric operations such as intersect and buffer. Raster methods include local, focal, global, zonal and geometric operations. The predict and interpolate methods facilitate the use of regression type (interpolation, machine learning) models for spatial prediction, including with satellite remote sensing data. Processing of very large files is supported. See the manual and tutorials on {$<$}https://rspatial.org/{$>$} to get started.},
```

3 lines remaining in ancestor node. Read the file to see all.

### morales2026 {Apparent {{Forest}}‐{{Cover Stability Conceals Structural}} and {{Functional Landscape Reorganization}} in a {{Human}}‐{{Modified Atlantic Forest}}–{{Cerrado Ecotone}}} › L31-41
```
@article{morales2026,
  title = {Apparent {{Forest}}‐{{Cover Stability Conceals Structural}} and {{Functional Landscape Reorganization}} in a {{Human}}‐{{Modified Atlantic Forest}}–{{Cerrado Ecotone}}},
  author = {Morales, Milton Vinícius and Valente, Roberta Averna},
  date = {2026-06},
  journaltitle = {Journal of Biogeography},
  shortjournal = {J. Biogeogr.},
  volume = {53},
  number = {6},
  pages = {e70272},
  issn = {0305-0270, 1365-2699},
  doi = {10.1111/jbi.70272},
```

6 lines remaining in ancestor node. Read the file to see all.

### clark2020 {Sustainability {{Science}}: {{Toward}} a {{Synthesis}}} › L48-58
```
@article{clark2020,
  title = {Sustainability {{Science}}: {{Toward}} a {{Synthesis}}},
  shorttitle = {Sustainability {{Science}}},
  author = {Clark, William C. and Harley, Alicia G.},
  date = {2020-10-17},
  journaltitle = {Annual Review of Environment and Resources},
  shortjournal = {Annu. Rev. Environ. Resour.},
  volume = {45},
  number = {1},
  pages = {331--386},
  issn = {1543-5938, 1545-2050},
```

8 lines remaining in ancestor node. Read the file to see all.

### berkes2003 {Navigating {{Social-Ecological Systems}}: {{Building Resilience}} for {{Complexity}} and {{Change}}} › L167-174
```
@book{berkes2003,
  title = {Navigating {{Social-Ecological Systems}}: {{Building Resilience}} for {{Complexity}} and {{Change}}},
  author = {Berkes, Fikret and Colding, Johan and Folke, Carl},
  date = {2003},
  isbn = {978-0-511-07355-7},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/9ZPGHXKI/Berkes et al. - NAVIGATING SOCIAL-ECOLOGICAL SYSTEMS Building Resilience for Complexity and Change.pdf}
}
```

### costanza2017 {Twenty Years of Ecosystem Services: {{How}} Far Have We Come and How Far Do We Still Need to Go?} › L209-219
```
@article{costanza2017,
  title = {Twenty Years of Ecosystem Services: {{How}} Far Have We Come and How Far Do We Still Need to Go?},
  shorttitle = {Twenty Years of Ecosystem Services},
  author = {Costanza, Robert and De Groot, Rudolf and Braat, Leon and Kubiszewski, Ida and Fioramonti, Lorenzo and Sutton, Paul and Farber, Steve and Grasso, Monica},
  date = {2017-12},
  journaltitle = {Ecosystem Services},
  shortjournal = {Ecosyst. Serv.},
  volume = {28},
  pages = {1--16},
  issn = {22120416},
  doi = {10.1016/j.ecoser.2017.09.008},
```

7 lines remaining in ancestor node. Read the file to see all.

### le2025 {High Spatial Resolution Crop Type and Land Use Land Cover Classification without Labels: {{A}} Framework Using Multi-Temporal {{PlanetScope}} Images and Variational {{Bayesian Gaussian}} Mixture Model} › L288-298
```
@article{le2025,
  title = {High Spatial Resolution Crop Type and Land Use Land Cover Classification without Labels: {{A}} Framework Using Multi-Temporal {{PlanetScope}} Images and Variational {{Bayesian Gaussian}} Mixture Model},
  shorttitle = {High Spatial Resolution Crop Type and Land Use Land Cover Classification without Labels},
  author = {Le, Minh Tri and Tran, Khuong H. and Dao, Phuong D. and El-Askary, Hesham and Ha, Tuyen V. and Park, Taejin},
  date = {2025-12},
  journaltitle = {Science of Remote Sensing},
  shortjournal = {Sci. Remote Sens.},
  volume = {12},
  pages = {100264},
  issn = {26660172},
  doi = {10.1016/j.srs.2025.100264},
```

6 lines remaining in ancestor node. Read the file to see all.

### scikit-learn {Scikit-learn: Machine Learning in {P}ython} › L305-315
```
@article{scikit-learn,
  title={Scikit-learn: Machine Learning in {P}ython},
  author={Pedregosa, F. and Varoquaux, G. and Gramfort, A. and Michel, V.
          and Thirion, B. and Grisel, O. and Blondel, M. and Prettenhofer, P.
          and Weiss, R. and Dubourg, V. and Vanderplas, J. and Passos, A. and
          Cournapeau, D. and Brucher, M. and Perrot, M. and Duchesnay, E.},
  journal={Journal of Machine Learning Research},
  volume={12},
  pages={2825--2830},
  year={2011}
}
```

### souza2020 {Reconstructing {{Three Decades}} of {{Land Use}} and {{Land Cover Changes}} in {{Brazilian Biomes}} with {{Landsat Archive}} and {{Earth Engine}}} › L316-326
```
@article{souza2020,
  title = {Reconstructing {{Three Decades}} of {{Land Use}} and {{Land Cover Changes}} in {{Brazilian Biomes}} with {{Landsat Archive}} and {{Earth Engine}}},
  author = {Souza, Carlos M. and Z. Shimbo, Julia and Rosa, Marcos R. and Parente, Leandro L. and A. Alencar, Ane and Rudorff, Bernardo F. T. and Hasenack, Heinrich and Matsumoto, Marcelo and G. Ferreira, Laerte and Souza-Filho, Pedro W. M. and De Oliveira, Sergio W. and Rocha, Washington F. and Fonseca, Antônio V. and Marques, Camila B. and Diniz, Cesar G. and Costa, Diego and Monteiro, Dyeden and Rosa, Eduardo R. and Vélez-Martin, Eduardo and Weber, Eliseu J. and Lenti, Felipe E. B. and Paternost, Fernando F. and Pareyn, Frans G. C. and Siqueira, João V. and Viera, José L. and Neto, Luiz C. Ferreira and Saraiva, Marciano M. and Sales, Marcio H. and Salgado, Moises P. G. and Vasconcelos, Rodrigo and Galano, Soltan and Mesquita, Vinicius V. and Azevedo, Tasso},
  date = {2020-08-25},
  journaltitle = {Remote Sensing},
  shortjournal = {Remote Sens.},
  volume = {12},
  number = {17},
  pages = {2735},
  issn = {2072-4292},
  doi = {10.3390/rs12172735},
```

6 lines remaining in ancestor node. Read the file to see all.

### landscapemetrics {landscapemetrics: an open-source R tool to calculate › L333-342
```
@Article{landscapemetrics,
    title = {landscapemetrics: an open-source R tool to calculate
      landscape metrics},
    author = {Maximilian H.K. Hesselbarth and Marco Sciaini and
      Kimberly A. With and Kerstin Wiegand and Jakub Nowosad},
    journal = {Ecography},
    volume = {42},
    year = {2019},
    pages = {1648-1657},
  }
```

### chaplin-kramer2015a {Degradation in Carbon Stocks near Tropical Forest Edges} › L343-353
```
@article{chaplin-kramer2015a,
  title = {Degradation in Carbon Stocks near Tropical Forest Edges},
  author = {Chaplin-Kramer, Rebecca and Ramler, Ivan and Sharp, Richard and Haddad, Nick M. and Gerber, James S. and West, Paul C. and Mandle, Lisa and Engstrom, Peder and Baccini, Alessandro and Sim, Sarah and Mueller, Carina and King, Henry},
  date = {2015-12-18},
  journaltitle = {Nature Communications},
  shortjournal = {Nat. Commun.},
  volume = {6},
  number = {1},
  pages = {10158},
  issn = {2041-1723},
  doi = {10.1038/ncomms10158},
```

6 lines remaining in ancestor node. Read the file to see all.


## Assistant

<thinking>
I'm checking the figure numbers against the report: the 1990 forest loss of 116.5 km² matches the report's figure, and the count of large patches falling from 11 to 4 with its percentages also lines up. I also notice the subcaption ranges on the figure, which I want to look at more closely.

I'm also seeing that the figure's subcaption bins ("10–60 ha", "60–180 ha", "180–400 ha") don't match the report's table, which uses 10–50, 50–100 and 100–400 ha. The figure agrees with the Methods text, so I'll treat that as the reference and flag the table for recomputation.

I'm now checking the forest dynamics figure, where the 2025 bar splits roughly 49.4% persistent and 50.6% regenerating, and a km² breakdown seems not to line up with the total forest area I'd expect for that year.

I'm comparing the 2025 forest figures on the left panel: 203.81 km² stable plus 12.5 km² of gain comes to about 216 km², which doesn't match the roughly 20,317 ha total I expected for that year, so I need to sort out which numbers belong together.

I'm working out why the 2025 forest figures don't reconcile: the stable and gain bars add up to about 216 km², while the land-cover total is closer to 203 km². Comparing the 2020 values shows the same gap, so I'm checking whether the stable bar really represents the full forest area.

I'm noticing that the stable and gain values don't reconcile with the land-cover totals: stable plus gain comes to about 216 km² for 2025, which exceeds the roughly 203 km² forest total. I'll flag that as a data-consistency issue, and I'm checking the 1990 figures next.

I'm now checking the forest figures against the land-cover totals, and the numbers don't reconcile: the 1985 and 1990 stable and loss values don't add up to the forest areas I'd expect for those years. The dynamics chart seems inconsistent with the land-cover data, so I'll flag it and check which raster it was built from before anything goes into the paper.

I'm checking the 1985–1990 forest change against the land-cover totals: the report's 22.8% to 16.6% drop works out to about 91.8 km², while gain minus loss gives roughly 98 km². That 6 km² gap means the dynamics figure needs reconciling before anything goes into the paper.

I'm now confirming the 2020–2025 interval: forest drops from about 203.6 to 203.2 km², and gain minus loss gives roughly −0.4 km², so that period reconciles. The 2025 stable value still doesn't add up with the gain once I add them back to the forest total.

I'm checking the 2020 forest figures against the stable and loss bars, and the stable value plus loss gives about 218.5 km², which doesn't match the roughly 205 km² I'd expect for the earlier year. The numbers don't reconcile in general, so I'm testing whether the stable bar really represents forest from the previous year that persisted.

I'm weighing whether the mismatch is roughly equal to the gain value, which would suggest the gain is being subtracted or double-counted somewhere, or whether the stable bar is defined differently than I've assumed. Either way, the stacked bars don't reconcile with the land-cover totals, so I'll flag that rather than try to resolve it.

I'm checking the 1990 event sums against the forest total and they come out about 3.5 km² apart, so the close-but-not-exact result doesn't settle the double-counting idea. The 2000 check is further off, roughly 11 km², which points to a broader inconsistency rather than one clean explanation.

I'm now planning the Results section: I'll use only the figures I've verified (land-cover totals and patch counts), and I'll mark the unreconciled dynamics numbers with a visible note in the chapter rather than presenting them as findings.

I'm planning a publication-level Results section in Portuguese, starting with the LULC change, forest dynamics (with a reconciliation note), patch structure, other classes, and the landscape level, and I'm checking whether the existing figure helper in the tables file fits a class-by-year table.

I'm now going to fix the Shape Index description in the Methods section, since the current wording doesn't match how the metric is computed. I'll state it as the perimeter scaled by the square root of the patch area, with the minimum taken as a square of the same area.

I'm checking the Shape Index wording in the Methods and noting that the square-based minimum makes its value 1 for a square, which looks plausible for the small size class. I'll also add a neighbourhood-rule sentence with a placeholder note, since the 8-direction setting is in the script but I can't confirm it matches the executed run.

Now I'm checking the size-class thresholds, since the Methods use <10, 10–60, 60–180, 180–400 and >400 ha while the report's table uses different cut-offs. I'll reconcile the Results with the figure's bins and flag the report's table for recalculation.

I'm checking the patch counts in the zoomed bar chart against the size-class percentages, and the 1985 counts look like they're only partly readable, so I'll need to confirm the 10–60 ha value before relying on it.

I'm pulling the patch counts for each size class from the zoomed bar chart, using the figure's own bins (under 10, 10–60, 60–180, 180–400 and over 400 ha), so the 1985 and 2025 values can be set side by side.

I'm checking whether the figure-based size-class counts can be used directly, and I'm weighing whether to recompute them from the analysis script, since no output tables are present in the workspace.

I'm sketching the rest of the work: a Results section in Portuguese built on the figure-based size-class counts and the verified land-cover totals, with the unreconciled dynamics numbers kept as a visible note, and a few Methods corrections to the Shape Index and neighbourhood wording.

I'm now weighing whether to write a full discussion, since the request sounds like a complete paper, but I'll focus on the Results and Methods first and note the Discussion as a follow-up. I'm also checking the table helper so the class-by-year table in Results follows the same pattern as the Introduction.

Now I'm drafting the Results section in Portuguese, starting with the change in land cover between 1985 and 2025 and the drop in forest cover.

I'm checking the pasture share across the period against the figure, which keeps it between roughly 56% and 65%, with its peak in 1995.

I'm checking the 1985–1990 change, where the figure's forest loss of about 116.5 km² doesn't fit the land-cover totals, which imply a net drop closer to 92 km².

I'm now working out the forest dynamics figures: the loss drops from about 116.5 km² in 1985–1990 to roughly 12.9 km² by 2020–2025, with most of it going to pasture and a growing share to silviculture.

I'm reading the 2020 and 2025 silviculture shares off the transition bars, but the labels there are hard to make out, so I'll leave those specific figures out until I can check them.

Now I'm checking how the pasture and silviculture shares move across the transition bars, and the silviculture share stays notable from 1990 to 2015 before dropping off in the later years.

I'm checking whether the regenerating share of the deforested area grows over the period, from none in 1990 to about half by 2025, and I'll describe that as a figure reading rather than a settled result.

Now I'm checking the regenerating share of forest loss across the period: it rises from none in 1990 to around 50–56% by 2020–2025, though the absolute loss is small by then.

Now I'm checking the persistent-forest shares from the same chart, which run 92.9% in 1990, dip to 83.9% in 2015, and come back to about 91% by 2025.

I'm checking the forest patch counts against the figure and the report, and I'm laying out the patch-size table with its 1985, 2010 and 2025 columns.

I'm pulling together the size-class shares for 1985, 2010 and 2025 from the figure's bins, checking that each year's percentages sum to 100.

I'm checking the patch counts per size class for 1985 and 2025 against the figure's totals, and both years sum to the forest patch totals, 2,438 and 2,510. I'm also verifying the 180–400 ha count of 22 in 1985 against its 17% share of forest area, since that implies a fairly large average patch size.

I'm pulling the largest-patch sizes from the report (3,436 ha in 1985, 785 ha in 2025) and noting that they don't rely on the figure's bins. I'm also deciding to present the patch-size table with its source note, since its values come from the figure labels.

I'm now looking at the mean shape index and how it grows with patch size, and I'll note that the report's bins don't match the figure's, so I'll recalculate those values rather than rely on them. I'm also checking the mean edge-to-nearest-neighbour distance for the smallest patches, which drops from 141 m in 1985 to 160 m in 2025, with the share under 200 m falling and then recovering.

I'm now comparing the landscape-level numbers: the number of patches across the landscape goes from 7,020 in 1985 down to 5,714 in 1995 and back up to 6,434 in 2025, while the landscape aggregation index moves from about 89.8 to 92.0 by 2005 and then to 90.9.

I'm reworking the Methods paragraph on forest patch structure, replacing the broken citation placeholder with a clean sentence and adding the neighbourhood rule and size thresholds.

I'm settling the list of metrics for the patch analysis and deciding to name the Shape Index and nearest-neighbour distance explicitly, while checking the script for the aggregation indices and the 8-direction neighbourhood setting before I write the Methods wording.

I'm settling the wording of the Methods, dropping the placeholder note about the size classes and keeping the thresholds, while stating that they are a priori choices not yet checked against bat ecology. I'm also starting the Shape Index paragraph, which defines SHAPE as the perimeter of the patch divided by the minimum perimeter for a patch of the same area.

I'm working out the shape index as the patch perimeter scaled by the square root of its area, using the 0.25 factor from the landscapemetrics formula, and I'll put it in the Methods as inline math rather than touching the formulas file. I'm also checking the Methods lines for a stray parenthesis in the nota call.

I'm settling the wording of the Methods paragraph on the Typst file, and I'll fix the stray closing parenthesis in the nota call while leaving the rest of the file alone.

I'm planning the Results section now, using the figure-table helper and the existing figure labels, and I'll add a short note wherever a value comes from the figure labels rather than the script output.

I'm working out the composition table for the Results, with the land-cover shares by year as columns, and I'm checking those percentages against the figure labels.

I'm reading the land-cover shares off the figure labels for each year, and the 1985 bars show forest at about 22.8%, savanna near 8.4%, grassland around 9%, pasture at roughly 55.8%, and urban at about 2.4%. I'm now checking the 1995 labels, where the forest figure is 14.98%, but I'm not sure yet which label belongs to savanna and which to grassland.

I'm matching the land-cover labels in the 1995 bar to their classes: the dark green top segment is forest at about 15%, and the next segments look like savanna, grassland and silviculture, though I'm still confirming which label goes where.

I'm comparing the 1995 and 2000 land-cover labels with the report's savanna values, and the figure's 2000 savanna share of 5.32% matches the report. I'm also reading the 2025 labels, which give savanna at 6.8%, grassland at 7.64% and silviculture at 8.66%.

I'm listing the forest share of each year from the figure labels, 22.79% in 1985 down to 13.72% in 2025, and starting the savanna values for the table.

I'm going through the savanna shares by year from the figure labels: 8.39% in 1985, 5.25% in 1990, and 5.32% in 2000, which matches the report's 5.3. I also want to check the 2005 label of 6, since it sits at a different level from its neighbours.

I'm going through the savanna and grassland shares by year from the figure labels, and the values match the report at most points, such as 6.01 for 2010 and 7.14 for 2020. Next I'll check the grassland labels against the report's figures for 1990, 2000, 2010 and 2020.

Now I'm going through the silviculture, pasture and urban shares for each year, checking the urban values for 2010 and 2015 against the labels.

I'm putting together a compact composition table for the Results, with the classes as rows and the years 1985, 1995, 2005, 2015 and 2025 as columns, and I'm reading the forest, savanna, grassland and silviculture shares straight from the figure labels.

I'm filling in the rest of the composition table, with the pasture row carried across the years and the urban share close to 2.4 percent in 1985. I'm deciding to leave out the agriculture rows because their values aren't labelled reliably on the figure, and I'll note in the caption that the other classes aren't shown.

I'm filling in the last rows of the composition table: urban area at 2.42 in 1985, 2.22 in 1995, and 1.92 in 2005, with the 2015 and 2025 values to follow. I'm also noting that the silviculture share in 1985 is about 0.54%, which agrees with the earlier text, and that the savanna value for 2005 is read as 6.00 from the figure label.

I'm checking the Typst file's imports and deciding whether the Results section needs the tables helper to build the figure table.

I'm now drafting the opening of the Results section, starting with the composition of the landscape and how land use and cover changed between 1985 and 2025, and I'll refer to the land-cover analysis and the composition table as I go.

I'm writing the forest-cover figures for each period: the share of the landscape in forest fell from about 22.8% in 1985 to 13.7% in 2025, and most of that drop happened before 1995.

I'm checking how the native-vegetation share changes over the period, adding forest and savanna together, and it looks like it stays in a narrow band after the early drop.

I'm checking the land-cover figures against the report, noting that the 2010 and 2020 native-vegetation shares line up with it. I also want to correct the description of the cerrado-type class as savanna rather than forest, and I'm noting that the 1985–1990 transition is the largest in the series, so it needs verifying against the annual maps before submission.

I'm checking the forest-loss and gain values against the figure labels: the annual loss drops from about 116.5 km² in 1985–1990 to roughly 12.9 km² in 2020–2025, and the gains move in a similar downward direction, peaking in the 1990–1995 interval.

I'm checking the forest-transition figures next: pasture took the largest share of the cleared forest in every interval, roughly 47 to 74 percent, with silviculture next at about 13 to 30 percent between 1990 and 2015.

Checking the regeneration shares next: persistent forest made up 83.9–92.9% of forest cover across the years, and the share of forest loss falling on regrowing forest rose from zero in 1990 to around half by 2015–2025. I'm not certain of the 2015 value, which I'd read as about 36.5%, so I'll verify it against the chart before using it.

I'm checking the bookkeeping for the forest-cover figures: the 1985 forest total plus the 1990 gain minus the 1990 loss should match the 1990 total, and I want to see whether the event numbers actually close against the land-cover totals before I write them up.

I'm checking the forest totals against the land-cover map: 1985 forest plus the 1990 gain minus the 1990 loss gives about 239.5 km², while the map shows about 245.5 km², a gap of roughly 6 km² that I'll need to flag.

I'm checking the forest totals against the land-cover map: 1985 forest plus the 1990 gain minus the 1990 loss comes to about 239.5 km², against roughly 245.5 km² on the map, a gap of about 6 km². The 2020–2025 interval does close, so the mismatch looks specific to the early transition.

Next I'm working out how the patch-size classes changed: the largest class, over 400 ha, fell from 11 patches to 4, and its area dropped from about 14,040 ha to around 2,269 ha, which I'll check against the report before writing it up.

I'm checking the patch-size figures against the report, pulling the 1985 and 2025 values for the largest class and the figure's size bins. I'm also looking at the largest patch's area and how the nearest-neighbour distance for the small patches comes out.

I'm now checking the neighbour-distance figures for the small patches against the report: the average nearest-neighbour distance rises from about 141 m in 1985 to 173 m in 2000 and eases to 160 m by 2025. I'm also noting the share of patches with a neighbour within 200 m, and then looking at the aggregation indices, which fall steadily over the series.

I'm now working out the shape figures: the average shape index of the largest patches, over 400 ha, runs about four to five times that of the smallest patches, under 10 ha, so the larger fragments are considerably more irregular.

I'm now going through the landscape-level metrics: the number of patches in the landscape rises from about 7,020 in 1985 to 6,434 in 2025 after dipping in 1995, and the aggregation index for the landscape edges up over the later years. I'm also checking the individual classes, where the campestre patch count falls by about two-thirds while its average size grows, and the silviculture patch count climbs sharply.

I'm checking the patch-size figures against the report, looking at the 1985 and 2025 values for the largest class and whether the figure's size bins line up with those numbers.

I'm now updating the Methods paragraph on the forest-patch analysis, starting with the sentence that lists the metrics used for each land-cover class.

I'm rewriting the Methods sentence that lists the metrics, so each land-cover class gets its patch count, total area, mean patch area, share of the landscape, aggregation, shape complexity and nearest-neighbour distance.

I'm continuing the Methods edit on the forest-patch analysis, adding a note to confirm the neighbourhood rule (4 or 8 directions) used to generate the results file and to state the final rule and package version.

I'm rewording the Methods paragraph on the forest-patch metrics, and I'm working on the size-class sentence next: the five area bins and the note that their limits were set a priori rather than calibrated against occurrence data.

I'm now reworking the shape-index sentence in the Methods, which currently explains how it is calculated against the minimum perimeter, and I'm looking at how to say that it gives a relative, dimensionless measure of how irregular each patch's outline is.

I'm rewriting the shape index sentence for the Methods: the shape index is the patch perimeter over the minimum perimeter for the same area, which in landscapemetrics is a square, so the value is 1 for a square and rises with outline complexity. I'm also noting that the index is dimensionless, so it can compare shapes of different sizes and speak to edge effects.

I'm checking the shape-index formula against the landscapemetrics documentation, since the Methods text depends on the exact definition, and I'll confirm it before finalising the sentence.

I'm going to fetch the landscapemetrics shape-index documentation to confirm the formula before I finalise that sentence, and I'll also grep for the figtable references.


</thinking>

I have what I need from the figures and the report. Before writing, I'll verify two things: how `figtable` is defined, and the shape-index formula in the `landscapemetrics` docs, since I want to state it in Methods.

**Tool Call: Search files for regex `#let (figtable|prose|nota|abrev)\b`**
Status: Completed

Found 5 matches:

## Matches in 9. Trabalho final/dissertação/chapters/temp_conf.typ

### L16-26
```
#let figtable(
  caption: none,
  columns: auto,
  headers: (),
  ..cells
) = {
  // Identifica o número de colunas para a lógica de alinhamento
  let num-cols = if type(columns) == array { columns.len() } else { columns }

  figure(
    caption: caption,
```

25 lines remaining in ancestor node. Read the file to see all.

## Matches in 9. Trabalho final/dissertação/confs/temp_conf.typ

### L29-39
```
#let figtable(
  caption: none,
  columns: auto,
  headers: (),
  ..cells
) = {
  // Identifica o número de colunas para a lógica de alinhamento
  let num-cols = if type(columns) == array { columns.len() } else { columns }

  figure(
    caption: caption,
```

25 lines remaining in ancestor node. Read the file to see all.

## Matches in 9. Trabalho final/dissertação/confs/utils.typ

### L1-11
```
// utils.typ
// Custom Functions

// Automaticamente faz a citação ficar em prosa
#let prose(body) = cite(body, form: "prose")




// Reminders e outras paradas
// reminders
```

61 lines remaining in ancestor node. Read the file to see all.

### L32-35
```
#let abrev(body) = [
  #text(fill: rgb("4eae00"), style: "oblique")[#body]
  #metadata(body) <abreviaturas>
]
```

### L37-43
```
#let nota(body) = [
  #block(
    fill: luma(230),
    inset: 8pt,
    radius: 4pt,
  )[#body] <nota>
]
```


**Tool Call: Fetch https://r\-spatial.github.io/landscapemetrics/reference/lsm\_p\_shape.html**
Status: Failed

status error 404, response: "<!DOCTYPE html>\n<html>\n  <head>\n    <meta http-equiv=\"Content-type\" content=\"text/html; charset=utf-8\">\n    <meta http-equiv=\"Content-Security-Policy\" content=\"default-src 'none'; style-src 'unsafe-inline'; img-src data:; connect-src 'self'\">\n    <title>Page not found &middot; GitHub Pages</title>\n    <style type=\"text/css\" media=\"screen\">\n      body {\n        background-color: #f1f1f1;\n        margin: 0;\n        font-family: \"Helvetica Neue\", Helvetica, Arial, sans-serif;\n      }\n\n      .container { margin: 50px auto 40px auto; width: 600px; text-align: center; }\n\n      a { color: #4183c4; text-decoration: none; }\n      a:hover { text-decoration: underline; }\n\n      h1 { width: 800px; position:relative; left: -100px; letter-spacing: -1px; line-height: 60px; font-size: 60px; font-weight: 100; margin: 0px 0 50px 0; text-shadow: 0 1px 0 #fff; }\n      p { color: rgba(0, 0, 0, 0.5); margin: 20px 0; line-height: 1.6; }\n\n      ul { list-style: none; margin: 25px 0; padding: 0; }\n      li { display: table-cell; font-weight: bold; width: 1%; }\n\n      .logo { display: inline-block; margin-top: 35px; }\n      .logo-img-2x { display: none; }\n      @media\n      only screen and (-webkit-min-device-pixel-ratio: 2),\n      only screen and (   min--moz-device-pixel-ratio: 2),\n      only screen and (     -o-min-device-pixel-ratio: 2/1),\n      only screen and (        min-device-pixel-ratio: 2),\n      only screen and (                min-resolution: 192dpi),\n      only screen and (                min-resolution: 2dppx) {\n        .logo-img-1x { display: none; }\n        .logo-img-2x { display: inline-block; }\n      }\n\n      #suggestions {\n        margin-top: 35px;\n        color: #ccc;\n      }\n      #suggestions a {\n        color: #666666;\n        font-weight: 200;\n        font-size: 14px;\n        margin: 0 10px;\n      }\n\n    </style>\n  </head>\n  <body>\n\n    <div class=\"container\">\n\n      <h1>404</h1>\n      <p><strong>File not found</strong></p>\n\n      <p>\n        The site configured at this address does not\n        contain the requested file.\n      </p>\n\n      <p>\n        If this is your site, make sure that the filename case matches the URL\n        as well as any file permissions.<br>\n        For root URLs (like <code>http://example.com/</code>) you must provide an\n        <code>index.html</code> file.\n      </p>\n\n      <p>\n        <a href=\"https://help.github.com/pages/\">Read the full documentation</a>\n        for more information about using <strong>GitHub Pages</strong>.\n      </p>\n\n      <div id=\"suggestions\">\n        <a href=\"https://githubstatus.com\">GitHub Status</a> &mdash;\n        <a href=\"https://twitter.com/githubstatus\">@githubstatus</a>\n      </div>\n\n      <a href=\"/\" class=\"logo logo-img-1x\">\n        <img width=\"32\" height=\"32\" title=\"\" alt=\"\" src=\"data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAYAAABzenr0AAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAAyRpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMy1jMDExIDY2LjE0NTY2MSwgMjAxMi8wMi8wNi0xNDo1NjoyNyAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvIiB4bWxuczp4bXBNTT0iaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wL21tLyIgeG1sbnM6c3RSZWY9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9zVHlwZS9SZXNvdXJjZVJlZiMiIHhtcDpDcmVhdG9yVG9vbD0iQWRvYmUgUGhvdG9zaG9wIENTNiAoTWFjaW50b3NoKSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDpFMTZCRDY3REIzRjAxMUUyQUQzREIxQzRENUFFNUM5NiIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDpFMTZCRDY3RUIzRjAxMUUyQUQzREIxQzRENUFFNUM5NiI+IDx4bXBNTTpEZXJpdmVkRnJvbSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOkUxNkJENjdCQjNGMDExRTJBRDNEQjFDNEQ1QUU1Qzk2IiBzdFJlZjpkb2N1bWVudElEPSJ4bXAuZGlkOkUxNkJENjdDQjNGMDExRTJBRDNEQjFDNEQ1QUU1Qzk2Ii8+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRhPiA8P3hwYWNrZXQgZW5kPSJyIj8+SM9MCAAAA+5JREFUeNrEV11Ik1EY3s4+ddOp29Q5b0opCgKFsoKoi5Kg6CIhuwi6zLJLoYLopq4qsKKgi4i6CYIoU/q5iDAKs6syoS76IRWtyJ+p7cdt7sf1PGOD+e0c3dygAx/67ZzzPM95/877GYdHRg3ZjMXFxepQKNS6sLCwJxqNNuFpiMfjVs4ZjUa/pmmjeD6VlJS8NpvNT4QQ7mxwjSsJiEQim/1+/9lgMHgIr5ohuxG1WCw9Vqv1clFR0dCqBODElV6v90ogEDjGdYbVjXhpaendioqK07CIR7ZAqE49PT09BPL2PMgTByQGsYiZlQD4uMXtdr+JxWINhgINYhGT2MsKgMrm2dnZXgRXhaHAg5jEJodUAHxux4LudHJE9RdEdA+i3Juz7bGHe4mhE9FNrgwBCLirMFV9Okh5eflFh8PR5nK5nDabrR2BNJlKO0T35+Li4n4+/J+/JQCxhmu5h3uJoXNHPbmWZAHMshWB8l5/ipqammaAf0zPDDx1ONV3vurdidqwAQL+pEc8sLcAe1CCvQ3YHxIW8Pl85xSWNC1hADDIv0rIE/o4J0k3kww4xSlwIhcq3EFFOm7KN/hUGOQkt0CFa5WpNJlMvxBEz/IVQAxg/ZRZl9wiHA63yDYieM7DnLP5CiAGsC7I5sgtYKJGWe2A8seFqgFJrJjEPY1Cn3pJ8/9W1e5VWsFDTEmFrBcoDhZJEQkXuhICMyKpjhahqN21hRYATKfUOlDmkygrR4o4C0VOLGJKrOITKB4jijzdXygBKixyC5TDQdnk/Pz8qRw6oOWGlsTKGOQW6OH6FBWsyePxdOXLTgxiyebILZCjz+GLgMIKnXNzc49YMlcRdHXcSwxFVgTInQhC9G33UhNoJLuqq6t345p9y3eUy8OTk5PjAHuI9uo4b07FBaOhsu0A4Unc+T1TU1Nj3KsSSE5yJ65jqF2DDd8QqWYmAZrIM2VlZTdnZmb6AbpdV9V6ec9znf5Q7HjYumdRE0JOp3MjitO4SFa+cZz8Umqe3TCbSLvdfkR/kWDdNQl5InuTcysOcpFT35ZrbBxx4p3JAHlZVVW1D/634VRt+FvLBgK/v5LV9WS+10xMTEwtRw7XvqOL+e2Q8V3AYIOIAXQ26/heWVnZCVfcyKHg2CBgTpmPmjYM8l24GyaUHyaIh7XwfR9ErE8qHoDfn2LTNAVC0HX6MFcBIP8Bi+6F6cdW/DICkANRfx99fEYFQ7Nph5i/uQiA214gno7K+guhaiKg9gC62+M8eR7XsBsYJ4ilam60Fb7r7uAj8wFyuwM1oIOWgfmDy6RXEEQzJMPe23DXrVS7rtyD3Df8z/FPgAEAzWU5Ku59ZAUAAAAASUVORK5CYII=\">\n      </a>\n\n      <a href=\"/\" class=\"logo logo-img-2x\">\n        <img width=\"32\" height=\"32\" title=\"\" alt=\"\" src=\"data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAAyRpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMy1jMDExIDY2LjE0NTY2MSwgMjAxMi8wMi8wNi0xNDo1NjoyNyAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvIiB4bWxuczp4bXBNTT0iaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wL21tLyIgeG1sbnM6c3RSZWY9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9zVHlwZS9SZXNvdXJjZVJlZiMiIHhtcDpDcmVhdG9yVG9vbD0iQWRvYmUgUGhvdG9zaG9wIENTNiAoTWFjaW50b3NoKSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDpEQUM1QkUxRUI0MUMxMUUyQUQzREIxQzRENUFFNUM5NiIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDpEQUM1QkUxRkI0MUMxMUUyQUQzREIxQzRENUFFNUM5NiI+IDx4bXBNTTpEZXJpdmVkRnJvbSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOkUxNkJENjdGQjNGMDExRTJBRDNEQjFDNEQ1QUU1Qzk2IiBzdFJlZjpkb2N1bWVudElEPSJ4bXAuZGlkOkUxNkJENjgwQjNGMDExRTJBRDNEQjFDNEQ1QUU1Qzk2Ii8+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRhPiA8P3hwYWNrZXQgZW5kPSJyIj8+hfPRaQAAB6lJREFUeNrsW2mME2UYbodtt+2222u35QheoCCYGBQligIJgkZJNPzgigoaTEj8AdFEMfADfyABkgWiiWcieK4S+QOiHAYUj2hMNKgYlEujpNttu9vttbvdw+chU1K6M535pt3ubHCSyezR+b73eb73+t7vrfXsufOW4bz6+vom9/b23ovnNNw34b5xYGAgODg46Mbt4mesVmsWd1qSpHhdXd2fuP/Afcput5/A88xwymcdBgLqenp6FuRyuWV4zu/v759QyWBjxoz5t76+/gun09mK5xFyakoCAPSaTCazNpvNPoYVbh6O1YKGRF0u13sNDQ27QMzfpiAAKj0lnU6/gBVfAZW2WWpwwVzy0IgP3G73FpjI6REhAGA9qVRqA1b9mVoBVyIC2tDi8Xg24+dUzQiAbS/s7Ox8G2o/3mKCC+Zw0efzPQEfcVjYrARX3dbV1bUtHo8fMgt42f+Mp0yUTVQbdWsAHVsikdiHkHaPxcQXQufXgUBgMRxme9U0AAxfH4vFvjM7eF6UkbJS5qoQwEQGA57Ac5JllFyUVZZ5ckUEgMVxsK2jlSYzI+QXJsiyjzNEAJyJAzb/KQa41jJKL8pODMQiTEAymXw5n8/P0IjD3bh7Rgog59aanxiIRTVvV/oj0tnHca/WMrVwODwB3raTGxzkBg/gnZVapFV62Wy2n5AO70HM/5wbJ0QnXyQSaVPDIuNZzY0V3ntHMwxiwHA0Gj2Np7ecIBDgaDAYXKCQJM1DhrgJ3nhulcPbl8j4NmHe46X/g60fwbz3aewjkqFQaAqebWU1AOqyQwt8Id6qEHMc97zu7u7FGGsn7HAiVuosVw7P35C1nccdgSCxop1dHeZswmfHMnxBo6ZTk+jN8dl/vF7vWofDsa+MLN9oEUBMxOb3+1eoEsBVw6Zmua49r8YmhAKDiEPcMwBsxMiqQ+ixzPFxZyqRpXARG/YOr1ObFJ0gUskXBbamcR1OKmMUvDxHRAu8/LmY3jFLMUpFqz9HxG65smYJdyKyECOxDiEAe/p1gjF2oonivZAsxVgl2daa4EQWCW6J55qFAFFZiJWYLxNQy2qOSUzGRsyXCUDIeliwAHEO4WSlWQBRFoZakXcKmCXmyXAKs0Ve9vl8q42WoIYpJU4hV3hKcNs8m9gl7p/xQ73eF5kB4j5mNrWmTJRNwAzqiV1CxjVTZCIkEq+Z1bZFZSN2CenmVAFVy4Plz8xKAGWjjAKFk6lCBMDR/MJjLLMSQNm43xAiQKTaA+9/wewhDjL+JVI1kkTSSOTcKbMTwPqESAot6dn6Fr1gHwVJju6IRuyiByPuUUBAg5DGkAgBmxlvdgIEK9gDkohdY/BJo4CAG0R8miRSsGABkgVQs4KXu098IgUXSSRsFAoKZiVAVDY2WUiiPTjYRi41KwGisrGsLtlsth8Fiwnz2fBkQvWfRtlE3iF2yW63/yCacXZ1dW02GwGyTFaRd4idJnCKHRaCxYRHoG5LTKT6SyiToP1fJHbmAYPYRR0UnZQtMnA6s0zg+GZBlt0Gdo7EPHgpE3Q6nZ8YyLhc8Xj8MJh/aKTAY+5FPAKHLE7RdwuYJZmNwzyCMkBCYyKROJBMJl9B/PXXCjjmCmDOVzH3fiPpObEWGqoKe4EBl8v1hlqsdLvd23mkxHM9pc9kMpmno9HoeTii7ewbHEZPPx1ztLS1tV3AnGuMjiNjvbQFuHw6zDo5By7dTPAQNBgMLrRarTkSls1mnwT7uwp9virx9QzbW/HuV/j5d/b+6jniKlllP8lkeONJDk+dq9GsQTnC4fB1heO0K47Hwe7WdDr9nAKgXwOBwHI+C45Htj1d6sd429TUNEcmUdc+PRaLHcvn87dXW4ugzdsaGxufL94NFv9zi1J7GVbhlvb2dnaJ3SVrxfc+n2+NTsZ7/H7/Mr3g5XdSIHyJSH1PZ+7fToyl2+ErqilgZ4NaLYB9goVGaHjR93Hv1ZrU4XDsFT20kH3PObzbWk0CgG1jacVIUnAQb9F+VexyLMzkpcLv0IJV7AHQIOCAUYHx7v5qgScmYHtTqSAyZLEJTK22Bie4iq3xsqpm4SAf9Hq9a2DnJ4uLK3SEULcdRvp3i3zHySqpficxEdsQc1NrlYXXvR+O7qASSezXB+h1SuUomgg9LL8BUoV4749EIolKh+EiqWmqVEZlDgHks2pxHw7xTqUQw9J5NcAXOK10AGIoZ6Zli6JY6Z1Q461KoZ4NiKLHarW+KDsxlDUPHZ5zPQZqUVDPJsTqb5n9malbpAh8C2XXDLl62+WZIDFRUlNVOiwencnNU3aQEkL+cDMSoLvZo2fQB7AJssNAuFuvorlDVVkkg2I87+jo2K2QAVphDrfyViK5VqtO34OkaxXCp+7drdDBCAdubm6eidX+2WwqT5komwh4YQLk+H4aE93h8Xg2gvHekQZOGSgLZTLyDTLJ4Lx9/KZWKBSainT4Iy3FqQBfnUZR42PKQFksBr9QKVXCPusD3OiA/RkQ5kP8qV/Jl1WywAp/6+dcmPM2zL1UrUahe4JqfnWWKXIul3uUbfP8njAFLW1OFr3gdFtZ72cNH+PtQT7/brW+NXqJAHh0y9V8/U/A1U7AfwIMAD7mS3pCbuWJAAAAAElFTkSuQmCC\">\n      </a>\n    </div>\n  </body>\n</html>\n"

## Assistant

<thinking>
The GitHub fetch came back 404, so I'll try the README or CRAN docs instead. I'll also run one web search on the landscapemetrics shape index formula, since that's a cheap check.


</thinking>

The docs URL returned a 404. I'll run one web search to confirm the shape-index formula before I rely on it.

**Tool Call: Searched the web: 5 results**
Status: Completed

https://r-spatialecology.github.io/landscapemetrics/reference/lsm_p_shape.html

https://rdrr.io/cran/landscapemetrics/src/R/lsm_p_shape.R

https://www.rdocumentation.org/packages/landscapemetrics/versions/2.2.1/topics/lsm_p_shape

https://r-spatialecology.github.io/landscapemetrics/reference/lsm_l_shape_mn.html

https://github.com/r-spatialecology/landscapemetrics/blob/main/R/lsm_l_shape_sd.R

## Assistant

<thinking>
I've confirmed the formula is 0.25 × perimeter / √area, with SHAPE at least 1 and exactly 1 for a square. The docs call the units m² and m, though in practice it's cell units. The package default for directions is also 8, the same as the script's explicit setting, which is worth pointing out to the user.

The package default for lsm_p_shape is also 8, so the rook claim would still need the actual run to check, and calculate_lsm passes directions through. I'll note it without overclaiming. Next I'll write the Results file, then edit Methods, and finish.


</thinking>

The formula is confirmed: `SHAPE = 0.25·p/√a`, which equals 1 for a square. The package default is also `directions = 8`, so the script's explicit setting matches the default. Now I'll rewrite the Results chapter with the verified numbers, and flag the inconsistencies I found as notes.

**Tool Call: dissertação/chapters/3.results.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/3.results.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ": *

// acurácia não é tão bom, melhor intersection reunion, f1 score, precision

= Resultados
== Composição da paisagem e mudança no uso e cobertura do solo
A paisagem de estudo, com 148.091 ha, passou por uma reorganização expressiva entre 1985 e 2025 (@LULC-analysis; @tab-composicao). A cobertura de formação florestal declinou de 22,79% (33.746,22 ha) para 13,72% (20.317,61 ha), uma redução de 39,8%. Quase toda a queda ocorreu no primeiro intervalo: a formação florestal passou a 16,58% em 1990 e a 14,98% em 1995, e a partir de 2000 variou entre 13,0% e 14,1% da paisagem.

A silvicultura foi a principal mudança de uso da terra. Sua área cresceu cerca de 16 vezes, de 0,54% (807,65 ha) em 1985 para 8,66% (12.821,78 ha) em 2025, com a maior parte da expansão entre 2005 e 2015. A pastagem, classe matricial da paisagem, variou entre 55,8% e 65,2% ao longo da série, com pico em 1995 e redução para 56,5% em 2025.

Somadas, as formações florestal e savânica, que representam a vegetação nativa arbórea, ocupavam 31,2% da paisagem em 1985, 21,8% em 1990 e 19,2% em 1995. Desde então a proporção se manteve entre 19,0% e 20,9%, valor que se mantém em 2025 (20,5%).

#figtable(
  caption: [Proporção (%) de cada classe de uso e cobertura do solo na paisagem de Pontinha em anos selecionados. Demais classes (água, mineração e lavouras) não são apresentadas.],
  columns: (auto, auto, auto, auto, auto, auto),
  headers: ([*Classe*], [*1985*], [*1995*], [*2005*], [*2015*], [*2025*]),
  [Formação florestal], [22,79], [14,98], [13,49], [13,85], [13,72],
  [Formação savânica], [8,39], [4,21], [6,00], [6,46], [6,80],
  [Formação campestre], [8,95], [8,93], [9,55], [8,82], [7,64],
  [Silvicultura], [0,54], [3,03], [3,76], [7,98], [8,66],
  [Pastagem], [55,84], [65,23], [62,96], [57,91], [56,48],
  [Área urbanizada], [2,42], [2,22], [1,92], [1,97], [2,20],
) <tab-composicao>

#figure(image("images/results/LULC_analysis.png"), caption: [Evolução da composição da paisagem de Pontinha (1985–2025), em proporção da área total (%).]) <LULC-analysis>

#nota([
  A transição 1985–1990 é a maior do período: formação florestal −27%, formação savânica −37%, pastagem +13%. Antes de submeter, verificar essa transição nos mapas anuais da Coleção 11 do MapBiomas, para descartar uma descontinuidade de classificação nos primeiros anos da série. Todas as tendências calculadas sobre 1985–2025 herdam esse intervalo.
])

== Dinâmica da floresta
A perda florestal foi maior no início da série. Ela diminuiu de 116,5 km² no intervalo 1985–1990 para 12,9 km² no intervalo 2020–2025, enquanto o ganho florestal, que corresponde a floresta regenerada, variou entre 12,5 e 30,3 km² por intervalo (@forest-dinamics). A floresta persistente (presente desde 1985) representou entre 83,9% e 92,9% da cobertura florestal em cada ano.

Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).

Nos últimos intervalos, a perda passou a atingir cada vez mais a floresta regenerada. A fração da perda que incidiu sobre floresta regenerada foi nula em 1990, quando toda a perda era de floresta persistente, e atingiu 56,3% em 2020 e 50,6% em 2025. Como as perdas absolutas são pequenas nesses intervalos (12 a 15 km²), essas proporções são sensíveis a poucos pixels.

#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>

#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>

#nota([
  Os eventos de dinâmica florestal não fecham com os totais de cobertura. Em 1985–1990, a área florestal de 1985 (337,5 km²) somada ao ganho (18,5 km²) e subtraída da perda (116,5 km²) resulta em 239,5 km², enquanto o mapa de 1990 indica 245,5 km² (diferença de 6 km²). Em 2020–2025 o balanço fecha (203,6 + 12,5 − 12,9 ≈ 203,2 km²). Verificar a categorização dos eventos (estável, ganho, perda) antes de usar as barras de estável e de ganho como resultado.
])

== Estrutura das manchas florestais
O número de manchas florestais aumentou levemente, de 2.438 em 1985 para 2.510 em 2025. Já a distribuição de tamanho mudou de forma marcante. As manchas com mais de 400 ha passaram de 11 para 4, e a sua participação na área florestal caiu de 41,6% para 11,2% (@patches; @tab-manchas). A maior mancha florestal reduziu-se de 3.436 ha (1985) para 785 ha (2025), e a área ocupada pelas manchas acima de 400 ha caiu de cerca de 14.040 ha para cerca de 2.270 ha.

Em paralelo, a área florestal se deslocou para classes de menor tamanho. As manchas menores que 10 ha, que correspondem a 86–87% de todas as manchas em todos os anos, passaram de 12,6% para 21,5% da área florestal, enquanto as classes de 10–60 ha e 60–180 ha ganharam participação. Essa redistribuição indica fragmentação das manchas grandes, e não apenas perda de área.

#figtable(
  caption: [Número de manchas e proporção da área florestal por classe de tamanho, em 1985, 2010 e 2025.],
  columns: (auto, auto, auto, auto, auto, auto),
  headers: ([*Classe de área*], [*Manchas 1985*], [*Manchas 2025*], [*Área 1985 (%)*], [*Área 2010 (%)*], [*Área 2025 (%)*]),
  [< 10 ha], [2.119], [2.170], [12,6], [22,2], [21,5],
  [10–60 ha], [243], [277], [17,0], [31,1], [31,4],
  [60–180 ha], [43], [47], [11,8], [25,0], [22,8],
  [180–400 ha], [22], [12], [17,0], [11,5], [13,2],
  [> 400 ha], [11], [4], [41,6], [10,2], [11,2],
) <tab-manchas>

#figure(image("images/results/patches.png"), caption: [Número de manchas florestais por classe de área (a, b) e proporção da área florestal ocupada por cada classe (c), 1985–2025. O painel b amplia as classes de maior área.]) <patches>

Quanto à forma, as manchas maiores são também mais recortadas. O índice de forma médio foi de cerca de 1,6 nas manchas menores que 10 ha, e de 6,4 a 8,1 nas manchas maiores que 400 ha. A forma ponderada pela área das manchas florestais caiu de 5,5 para 3,4, o que indica que os remanescentes grandes e complexos foram substituídos por manchas mais simples.

O isolamento das manchas menores (< 10 ha) aumentou entre 1985 e 2000. A distância média ao vizinho mais próximo passou de 141 m para 173 m em 2000 e recuou para 160 m em 2025. A proporção de manchas com vizinho a até 200 m caiu de 80,7% (1985) para 71,2% (2000) e recuperou-se parcialmente para 75,7% (2025), sem retornar ao nível inicial. Já a agregação da floresta diminuiu de forma contínua: o índice de agregação (AI) caiu de 88,1% para 83,8%, e o índice de aglutinação (CLUMPY) de 0,846 para 0,813. Com apenas nove datas, essas tendências são apenas descritivas (correlação de Spearman ρ = −0,98 e −1,00).

#nota([
  As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo. Além disso, os limites de classe de tamanho usados aqui (<10, 10–60, 60–180, 180–400 e >400 ha) diferem dos adotados no relatório de análise (10–50, 50–100 e 100–400 ha); os valores de forma e de ENN por classe devem ser recalculados com os limites finais.
])

== Padrões nas demais classes e na paisagem
Outras classes mostraram trajetórias próprias. A formação campestre perdeu manchas de forma acentuada (de 1.631 para 518 manchas entre 1990 e 2025), enquanto a área média de cada mancha aumentou de 8 para 25 ha em 2015, o que sugere consolidação, e não fragmentação. A silvicultura passou de 55 para 296 manchas, com formas cada vez mais compactas (AI de 88,9% para 94,4%). A formação savânica apresentou aumento de AI após 1995 (de 78,3% para 81,1%), mas sem tendência estatisticamente significativa (p > 0,3).

Na escala da paisagem, o número total de manchas caiu de 7.020 em 1985 para 5.714 em 1995 e voltou a subir para 6.434 em 2025 (+12,6% desde 1995). A agregação da paisagem aumentou entre 1995 e 2005 (AI de 89,8% para 92,0%) e voltou a cair para 90,9% em 2025, indicando que a matriz se tornou novamente mais fragmentada após 2005.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


## User

Continue

## Assistant

<thinking>
I need to double-check the numbers I put in the results, especially the size-class counts and area percentages I read off the figure, since the report's thresholds may not match the figure's.

I'm checking the figure values against the report's size-class numbers, going through the area percentages for each year and the stacked counts in panel b. The totals add up for both 1985 and 2025, so the counts look consistent.

I'm checking the area and patch-metric figures against the report, including whether the 1985–1990 forest-area change adds up, since one of the totals I'm working from doesn't seem to match the map.

The stable-plus-loss and stable-plus-gain totals both come out about 6.5% above the map's 1985 and 1990 forest areas, and the ratio is the same in each case. That points to the dynamics being computed in a different projection or area unit rather than a real change in the data.

I'm correcting my earlier note: the stable-plus-loss and stable-plus-gain totals both run about 6.5% above the map's forest areas, so the inflation is a consistent area-calculation issue rather than a data change. I'm not certain whether it comes from the pixel size or the projection, so I'll leave that cause open.

I'm going to look for the script that computes the dynamics, since the stable-plus-loss and stable-plus-gain totals are about 6.5% above the map's forest areas, and I want to see where the area is calculated.

Encontrei um erro na minha nota sobre o balanço da dinâmica florestal: recalculando a partir da figura, a discrepância é uma razão constante de cerca de 1,065 em todos os anos. Vou localizar o script de dinâmica para descobrir a causa.


</thinking>

**Tool Call: Search files for regex `cellSize|expanse|res\(|\* *900|/ *1e6|/ *10000|project\(`**
Status: Completed

Found 6 matches:

## Matches in 9. Trabalho final/R/main/code_sarapui_landscape.R

### L122-141
```

# values extracted from forest cover binary rasters
forest_cvr_srp$forest_total_m2 = round(forest_cvr_srp$forest_total*900,2) # m²
forest_cvr_srp$forest_total_ha = round(forest_cvr_srp$forest_total_m2/10000,2) # ha
forest_cvr_srp$forest_total_km2 = round(forest_cvr_srp$forest_total_m2/1000000,2) # Km²

forest_cvr_srp$forest_loss_m2 = round(forest_cvr_srp$forest_loss*900,2)
forest_cvr_srp$forest_loss_ha = round(forest_cvr_srp$forest_loss_m2/10000,2)
forest_cvr_srp$forest_loss_km2 = round(forest_cvr_srp$forest_loss_m2/1000000,2)
forest_cvr_srp$forest_loss_km2.neg = round(forest_cvr_srp$forest_loss_km2*(-1),2) # using -1 to represent forest loss

forest_cvr_srp$forest_stable_m2 = round(forest_cvr_srp$forest_stable*900,2)
forest_cvr_srp$forest_stable_ha = round(forest_cvr_srp$forest_stable_m2/10000,2)
forest_cvr_srp$forest_stable_km2 = round(forest_cvr_srp$forest_stable_m2/1000000,2)

forest_cvr_srp$forest_gain_m2 = round(forest_cvr_srp$forest_gain*900,2)
forest_cvr_srp$forest_gain_ha = round(forest_cvr_srp$forest_gain_m2/10000,2)
forest_cvr_srp$forest_gain_km2 = round(forest_cvr_srp$forest_gain_m2/1000000,2)

forest_cvr_srp$forest_stb_perc = round((forest_cvr_srp$forest_stable/forest_cvr_srp$forest_total)*100,2)
```

### L190-195
```

loss_analysis_srp = edit(loss_analysis_srp) # change collum name, (replace '.' by ' ')
loss_analysis_srp$"Area (m²)" = round(loss_analysis_srp$valor*900,2)
loss_analysis_srp$"Area (Km²)" = round(loss_analysis_srp$`Area (m²)`/1000000,2)

loss_analysis_srp$"Area (%)" = c(100,0,
```

### L239-244
```
veg_tipo_srp=edit(veg_tipo_srp)  # change collum name, (replace '.' by ' ')

veg_tipo_srp$"Area (m²)" = round(veg_tipo_srp$`Area`*900,2)
veg_tipo_srp$"Area (Km²)" = round(veg_tipo_srp$`Area (m²)`/1000000,2)

veg_tipo_srp$"Area (%)" = c(round((317200/(342194))*100,2),
```

## Matches in 9. Trabalho final/R/main/scripts/metrics_morales.r

### rasters_proj › L10-14
```
# sistema projetado (metros) para calcular área e distância corretamente.
# Altere o EPSG para o fuso UTM da sua área de estudo (ex: 31983 = UTM 23S).
rasters_proj <- project(rasters_serie, "EPSG:31983", method = "near")

# 2. Verificar o raster projetado (garante que está pronto para o pacote)
```

## Matches in 9. Trabalho final/R/main/scripts/pc_connectivity.r

### r_proj › L259-263
```

# Project to UTM for metric distance calculations
r_proj <- project(r_sens, "EPSG:31983", method = "near")

# Create binary forest raster
```

### for (yr_idx in seq_along(years)) › r_yr_proj › L345-355
```
for (yr_idx in seq_along(years)) {
  yr <- years[yr_idx]
  message(sprintf("  Processing year %d ...", yr))

  # Load, project, binarize
  r_yr <- rast(reclass_files[yr_idx])
  r_yr_proj <- project(r_yr, "EPSG:31983", method = "near")
  r_yr_forest <- classify(r_yr_proj, cbind(forest_class_id, 1), others = 0)

  # Get patches
  patches_yr <- get_patches(r_yr_forest, directions = patch_directions)[[1]][[1]]
```

60 lines remaining in ancestor node. Read the file to see all.


## Assistant

<thinking>
I'm checking why the dynamics figure and the landscape metrics disagree on pixel area: the figure assumes 900 m² per pixel, while the metrics seem to use roughly 28.8 m pixels, about 831 m². I'm working out whether that gap accounts for the difference in totals.

The 1.065 ratio checks out across both years, so the scaling is consistent within the dynamics figure; the open question is where that factor comes from, since neither the 900 m² nor the 831 m² pixel size explains it directly.

The pixel-area gap looks like the answer: the dynamics figure used a nominal 900 m² per pixel, but the reprojected raster's actual pixels come out nearer 845 m², and 900 divided by 845 is about 1.065, matching the ratio I've been seeing. I'd still treat this as a likely explanation rather than a confirmed one, since I haven't verified the exact reprojected pixel size.

I'm now going back over the forest area figures from 1985 against the landscape metrics, which line up at about 33,750 ha, so that part is consistent. The remaining job is to correct the results text, since the dynamics numbers in km² run about 6.5% high, and I'm checking whether the shape-size table values also hold up.

I'm sorting out the class boundaries in the shape-size figure: the unlabeled 243 seems to be the 10–60 ha class, which would make the 60–180, 180–400 and >400 counts 43, 22 and 11. Checking that against the paper's thresholds, the totals add up to 319 patches above the minimum size.

I'm checking the shape-size table against the figure, and the 10–60 ha class matches: 243 patches in 1985, 277 in 2025. The 2025 panel counts fit the same breakdown, and the area percentages for both years each sum to 100.

I'm checking the remaining Results text against the figures: the 10–60 ha and 60–180 ha classes gained share while the 180–400 ha class fell from about 17% to 13%, which holds. The report's thresholds seem to differ from the ones I've been using, so I'll keep that note. For the land-use destinations, the silviculture share sits between 13% and 30% from 1990 to 2015, and pasture runs from roughly 74% down to 53%, which I still need to confirm against the rest of the series.

I'm checking the remaining numbers against the figures: the regeneration share of losses rises from about 11% to roughly 56% across the series, and the persistent share stays between 84% and 93%. The forest area for 2000 to 2025 stays in a narrow 13 to 14% band, and the 10–60 ha and 60–180 ha classes hold their reported counts.

I'm checking the Results text against the figures now: the forest share ranges from 13.0% to 14.1%, and the silviculture expansion lands mostly between 2005 and 2015, both of which hold. One fix is needed: the grassland drop from 1,631 to 518 patches has no year attached in the report, so I'll describe it as happening across the series rather than between 1990 and 2025.

Encontrei a causa: o script de dinâmica converte pixels em área com `*900` (pixels de 30 m), enquanto as métricas usam pixels de ≈28,8 m após reprojeção, o que infla as áreas da figura em ≈6,5%. Vou corrigir a nota e o texto.


</thinking>

**Tool Call: dissertação/chapters/3.results.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/3.results.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ": *

// acurácia não é tão bom, melhor intersection reunion, f1 score, precision

= Resultados
== Composição da paisagem e mudança no uso e cobertura do solo
A paisagem de estudo, com 148.091 ha, passou por uma reorganização expressiva entre 1985 e 2025 (@LULC-analysis; @tab-composicao). A cobertura de formação florestal declinou de 22,79% (33.746,22 ha) para 13,72% (20.317,61 ha), uma redução de 39,8%. Quase toda a queda ocorreu no primeiro intervalo: a formação florestal passou a 16,58% em 1990 e a 14,98% em 1995, e a partir de 2000 variou entre 13,0% e 14,1% da paisagem.

A silvicultura foi a principal mudança de uso da terra. Sua área cresceu cerca de 16 vezes, de 0,54% (807,65 ha) em 1985 para 8,66% (12.821,78 ha) em 2025, com a maior parte da expansão entre 2005 e 2015. A pastagem, classe matricial da paisagem, variou entre 55,8% e 65,2% ao longo da série, com pico em 1995 e redução para 56,5% em 2025.

Somadas, as formações florestal e savânica, que representam a vegetação nativa arbórea, ocupavam 31,2% da paisagem em 1985, 21,8% em 1990 e 19,2% em 1995. Desde então a proporção se manteve entre 19,0% e 20,9%, valor que se mantém em 2025 (20,5%).

#figtable(
  caption: [Proporção (%) de cada classe de uso e cobertura do solo na paisagem de Pontinha em anos selecionados. Demais classes (água, mineração e lavouras) não são apresentadas.],
  columns: (auto, auto, auto, auto, auto, auto),
  headers: ([*Classe*], [*1985*], [*1995*], [*2005*], [*2015*], [*2025*]),
  [Formação florestal], [22,79], [14,98], [13,49], [13,85], [13,72],
  [Formação savânica], [8,39], [4,21], [6,00], [6,46], [6,80],
  [Formação campestre], [8,95], [8,93], [9,55], [8,82], [7,64],
  [Silvicultura], [0,54], [3,03], [3,76], [7,98], [8,66],
  [Pastagem], [55,84], [65,23], [62,96], [57,91], [56,48],
  [Área urbanizada], [2,42], [2,22], [1,92], [1,97], [2,20],
) <tab-composicao>

#figure(image("images/results/LULC_analysis.png"), caption: [Evolução da composição da paisagem de Pontinha (1985–2025), em proporção da área total (%).]) <LULC-analysis>

#nota([
  A transição 1985–1990 é a maior do período: formação florestal −27%, formação savânica −37%, pastagem +13%. Antes de submeter, verificar essa transição nos mapas anuais da Coleção 11 do MapBiomas, para descartar uma descontinuidade de classificação nos primeiros anos da série. Todas as tendências calculadas sobre 1985–2025 herdam esse intervalo.
])

== Dinâmica da floresta
A perda florestal foi maior no início da série. Ela diminuiu de 116,5 km² no intervalo 1985–1990 (cerca de um terço da floresta existente em 1985) para 12,9 km² no intervalo 2020–2025, enquanto o ganho florestal, que corresponde a floresta regenerada, variou entre 12,5 e 30,3 km² por intervalo (@forest-dinamics; valores em km² sujeitos à correção de escala indicada abaixo). A floresta persistente (presente desde 1985) representou entre 83,9% e 92,9% da cobertura florestal em cada ano.

Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).

Nos últimos intervalos, a perda passou a atingir cada vez mais a floresta regenerada. A fração da perda que incidiu sobre floresta regenerada foi nula em 1990, quando toda a perda era de floresta persistente, e atingiu 56,3% em 2020 e 50,6% em 2025. Como as perdas absolutas são pequenas nesses intervalos (12 a 15 km²), essas proporções são sensíveis a poucos pixels.

#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>

#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>

#nota([
  *Inconsistência de escala a corrigir antes de submeter.* Os balanços da @forest-dinamics fecham internamente (estável + perda = floresta em $t_(n-1)$; estável + ganho = floresta em $t_n$), mas as áreas ficam ≈ 6,5% acima das da @LULC-analysis (p. ex., floresta em 1990: 242,97 + 18,5 = 261,5 km² contra 245,5 km² nas métricas). A causa provável é que o script de dinâmica converte pixels em área multiplicando por 900 m² (pixel nominal de 30 m), enquanto as métricas de paisagem usam o raster reprojetado para EPSG:31983 (pixel ≈ 28,8 m; área mínima de mancha de 0,0831 ha). Em Pontinha, a ≈ 19° S, o pixel de 30 m em graus tem ≈ 845 m², o que reproduz a razão de 1,065 (hipótese a confirmar). Recalcular a dinâmica sobre os rasters projetados (`terra::cellSize` ou `expanse`) e atualizar os valores em km² do texto e da figura. As proporções (%) não são afetadas.
])

== Estrutura das manchas florestais
O número de manchas florestais aumentou levemente, de 2.438 em 1985 para 2.510 em 2025. Já a distribuição de tamanho mudou de forma marcante. As manchas com mais de 400 ha passaram de 11 para 4, e a sua participação na área florestal caiu de 41,6% para 11,2% (@patches; @tab-manchas). A maior mancha florestal reduziu-se de 3.436 ha (1985) para 785 ha (2025), e a área ocupada pelas manchas acima de 400 ha caiu de cerca de 14.040 ha para cerca de 2.270 ha.

Em paralelo, a área florestal se deslocou para classes de menor tamanho. As manchas menores que 10 ha, que correspondem a 86–87% de todas as manchas em todos os anos, passaram de 12,6% para 21,5% da área florestal, enquanto as classes de 10–60 ha e 60–180 ha ganharam participação. Essa redistribuição indica fragmentação das manchas grandes, e não apenas perda de área.

#figtable(
  caption: [Número de manchas e proporção da área florestal por classe de tamanho, em 1985, 2010 e 2025.],
  columns: (auto, auto, auto, auto, auto, auto),
  headers: ([*Classe de área*], [*Manchas 1985*], [*Manchas 2025*], [*Área 1985 (%)*], [*Área 2010 (%)*], [*Área 2025 (%)*]),
  [< 10 ha], [2.119], [2.170], [12,6], [22,2], [21,5],
  [10–60 ha], [243], [277], [17,0], [31,1], [31,4],
  [60–180 ha], [43], [47], [11,8], [25,0], [22,8],
  [180–400 ha], [22], [12], [17,0], [11,5], [13,2],
  [> 400 ha], [11], [4], [41,6], [10,2], [11,2],
) <tab-manchas>

#figure(image("images/results/patches.png"), caption: [Número de manchas florestais por classe de área (a, b) e proporção da área florestal ocupada por cada classe (c), 1985–2025. O painel b amplia as classes de maior área.]) <patches>

Quanto à forma, as manchas maiores são também mais recortadas. O índice de forma médio foi de cerca de 1,6 nas manchas menores que 10 ha, e de 6,4 a 8,1 nas manchas maiores que 400 ha. A forma ponderada pela área das manchas florestais caiu de 5,5 para 3,4, o que indica que os remanescentes grandes e complexos foram substituídos por manchas mais simples.

O isolamento das manchas menores (< 10 ha) aumentou entre 1985 e 2000. A distância média ao vizinho mais próximo passou de 141 m para 173 m em 2000 e recuou para 160 m em 2025. A proporção de manchas com vizinho a até 200 m caiu de 80,7% (1985) para 71,2% (2000) e recuperou-se parcialmente para 75,7% (2025), sem retornar ao nível inicial. Já a agregação da floresta diminuiu de forma contínua: o índice de agregação (AI) caiu de 88,1% para 83,8%, e o índice de aglutinação (CLUMPY) de 0,846 para 0,813. Com apenas nove datas, essas tendências são apenas descritivas (correlação de Spearman ρ = −0,98 e −1,00).

#nota([
  As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo. Além disso, os limites de classe de tamanho usados aqui (<10, 10–60, 60–180, 180–400 e >400 ha) diferem dos adotados no relatório de análise (10–50, 50–100 e 100–400 ha); os valores de forma e de ENN por classe devem ser recalculados com os limites finais.
])

== Padrões nas demais classes e na paisagem
Outras classes mostraram trajetórias próprias. A formação campestre perdeu manchas de forma acentuada (de 1.631 para 518 manchas ao longo da série), enquanto a área média de cada mancha aumentou de 8 para 25 ha em 2015, o que sugere consolidação, e não fragmentação. A silvicultura passou de 55 para 296 manchas, com formas cada vez mais compactas (AI de 88,9% para 94,4%). A formação savânica apresentou aumento de AI após 1995 (de 78,3% para 81,1%), mas sem tendência estatisticamente significativa (p > 0,3).

Na escala da paisagem, o número total de manchas caiu de 7.020 em 1985 para 5.714 em 1995 e voltou a subir para 6.434 em 2025 (+12,6% desde 1995). A agregação da paisagem aumentou entre 1995 e 2005 (AI de 89,8% para 92,0%) e voltou a cair para 90,9% em 2025, indicando que a matriz se tornou novamente mais fragmentada após 2005.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


## Assistant

<thinking>
I need to check the numbers I put in my results table, since some of them may be made up. Looking at the stacked labels in panel b, the 1985 counts are 11, 22, and 43 across the size classes, and panel a shows 243 for the 10–60 ha class, so I'll compare those against what I wrote.

Checking the panel b and panel c values against my table, the 60–180 and 180–400 counts for 2025 and the area percentages for 2010, 1985 and 2025 all match the figure. The forest totals also reconcile across the panel a and panel b counts. Next I'm going through the ~6.5% ratio claim and the pixel-area conversion.

I'm checking the pixel-area conversion: at roughly 19°S, a 30 m pixel works out to about 842 m², which seems reasonable, though I'm only treating it as a working hypothesis. I also confirmed that 1990 shows zero regeneration with all loss persistent, and the 2020 and 2025 regeneration shares of 56.3% and 50.6% match the figure.

I'm moving on to the Methods section now: tightening the neighbourhood rule, the shape index formula, the size classes, and the resolution and reprojection details, and checking the FRAGSTATS metric definitions. After that I'll draft the Discussion, and I also want to check that the table headers render correctly.

I'm checking whether the `tables.typ` import in the results section will conflict with anything, and I'll try compiling to see if Typst is available.


</thinking>

Corrigi a nota. Agora vou compilar para validar a sintaxe do capítulo de Resultados.

**Tool Call: which typst && typst compile main.typ /tmp/out.pdf 2>&1 | head -40**
Status: Completed

```
/usr/bin/typst
error: unclosed label
   ┌─ chapters/3.results.typ:71:341
   │
71 │   As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo. Além disso, os limites de classe de tamanho usados aqui (<10, 10–60, 60–180, 180–400 e >400 ha) diferem dos adotados no relatório de análise (10–50, 50–100 e 100–400 ha); os valores de forma e de ENN por classe devem ser recalculados com os limites finais.
   │                                                                                                                                                                                                                                                                                                                                                      ^^^

  while including `chapters/3.results.typ` at main.typ:95:1
    include "chapters/3.results.typ"
```

## Assistant

<thinking>
I need to fix how the `<10` label is being parsed, so I'll escape it as `\<10`. The `>400` case is already fine, and a space after the `<` in table cells like "< 10 ha" avoids the problem.


</thinking>

O Typst interpreta `<10` como início de rótulo. Vou escapar o caractere.

**Tool Call: dissertação/chapters/3.results.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/3.results.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ": *

// acurácia não é tão bom, melhor intersection reunion, f1 score, precision

= Resultados
== Composição da paisagem e mudança no uso e cobertura do solo
A paisagem de estudo, com 148.091 ha, passou por uma reorganização expressiva entre 1985 e 2025 (@LULC-analysis; @tab-composicao). A cobertura de formação florestal declinou de 22,79% (33.746,22 ha) para 13,72% (20.317,61 ha), uma redução de 39,8%. Quase toda a queda ocorreu no primeiro intervalo: a formação florestal passou a 16,58% em 1990 e a 14,98% em 1995, e a partir de 2000 variou entre 13,0% e 14,1% da paisagem.

A silvicultura foi a principal mudança de uso da terra. Sua área cresceu cerca de 16 vezes, de 0,54% (807,65 ha) em 1985 para 8,66% (12.821,78 ha) em 2025, com a maior parte da expansão entre 2005 e 2015. A pastagem, classe matricial da paisagem, variou entre 55,8% e 65,2% ao longo da série, com pico em 1995 e redução para 56,5% em 2025.

Somadas, as formações florestal e savânica, que representam a vegetação nativa arbórea, ocupavam 31,2% da paisagem em 1985, 21,8% em 1990 e 19,2% em 1995. Desde então a proporção se manteve entre 19,0% e 20,9%, valor que se mantém em 2025 (20,5%).

#figtable(
  caption: [Proporção (%) de cada classe de uso e cobertura do solo na paisagem de Pontinha em anos selecionados. Demais classes (água, mineração e lavouras) não são apresentadas.],
  columns: (auto, auto, auto, auto, auto, auto),
  headers: ([*Classe*], [*1985*], [*1995*], [*2005*], [*2015*], [*2025*]),
  [Formação florestal], [22,79], [14,98], [13,49], [13,85], [13,72],
  [Formação savânica], [8,39], [4,21], [6,00], [6,46], [6,80],
  [Formação campestre], [8,95], [8,93], [9,55], [8,82], [7,64],
  [Silvicultura], [0,54], [3,03], [3,76], [7,98], [8,66],
  [Pastagem], [55,84], [65,23], [62,96], [57,91], [56,48],
  [Área urbanizada], [2,42], [2,22], [1,92], [1,97], [2,20],
) <tab-composicao>

#figure(image("images/results/LULC_analysis.png"), caption: [Evolução da composição da paisagem de Pontinha (1985–2025), em proporção da área total (%).]) <LULC-analysis>

#nota([
  A transição 1985–1990 é a maior do período: formação florestal −27%, formação savânica −37%, pastagem +13%. Antes de submeter, verificar essa transição nos mapas anuais da Coleção 11 do MapBiomas, para descartar uma descontinuidade de classificação nos primeiros anos da série. Todas as tendências calculadas sobre 1985–2025 herdam esse intervalo.
])

== Dinâmica da floresta
A perda florestal foi maior no início da série. Ela diminuiu de 116,5 km² no intervalo 1985–1990 (cerca de um terço da floresta existente em 1985) para 12,9 km² no intervalo 2020–2025, enquanto o ganho florestal, que corresponde a floresta regenerada, variou entre 12,5 e 30,3 km² por intervalo (@forest-dinamics; valores em km² sujeitos à correção de escala indicada abaixo). A floresta persistente (presente desde 1985) representou entre 83,9% e 92,9% da cobertura florestal em cada ano.

Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).

Nos últimos intervalos, a perda passou a atingir cada vez mais a floresta regenerada. A fração da perda que incidiu sobre floresta regenerada foi nula em 1990, quando toda a perda era de floresta persistente, e atingiu 56,3% em 2020 e 50,6% em 2025. Como as perdas absolutas são pequenas nesses intervalos (12 a 15 km²), essas proporções são sensíveis a poucos pixels.

#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>

#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>

#nota([
  *Inconsistência de escala a corrigir antes de submeter.* Os balanços da @forest-dinamics fecham internamente (estável + perda = floresta em $t_(n-1)$; estável + ganho = floresta em $t_n$), mas as áreas ficam ≈ 6,5% acima das da @LULC-analysis (p. ex., floresta em 1990: 242,97 + 18,5 = 261,5 km² contra 245,5 km² nas métricas). A causa provável é que o script de dinâmica converte pixels em área multiplicando por 900 m² (pixel nominal de 30 m), enquanto as métricas de paisagem usam o raster reprojetado para EPSG:31983 (pixel ≈ 28,8 m; área mínima de mancha de 0,0831 ha). Em Pontinha, a ≈ 19° S, o pixel de 30 m em graus tem ≈ 845 m², o que reproduz a razão de 1,065 (hipótese a confirmar). Recalcular a dinâmica sobre os rasters projetados (`terra::cellSize` ou `expanse`) e atualizar os valores em km² do texto e da figura. As proporções (%) não são afetadas.
])

== Estrutura das manchas florestais
O número de manchas florestais aumentou levemente, de 2.438 em 1985 para 2.510 em 2025. Já a distribuição de tamanho mudou de forma marcante. As manchas com mais de 400 ha passaram de 11 para 4, e a sua participação na área florestal caiu de 41,6% para 11,2% (@patches; @tab-manchas). A maior mancha florestal reduziu-se de 3.436 ha (1985) para 785 ha (2025), e a área ocupada pelas manchas acima de 400 ha caiu de cerca de 14.040 ha para cerca de 2.270 ha.

Em paralelo, a área florestal se deslocou para classes de menor tamanho. As manchas menores que 10 ha, que correspondem a 86–87% de todas as manchas em todos os anos, passaram de 12,6% para 21,5% da área florestal, enquanto as classes de 10–60 ha e 60–180 ha ganharam participação. Essa redistribuição indica fragmentação das manchas grandes, e não apenas perda de área.

#figtable(
  caption: [Número de manchas e proporção da área florestal por classe de tamanho, em 1985, 2010 e 2025.],
  columns: (auto, auto, auto, auto, auto, auto),
  headers: ([*Classe de área*], [*Manchas 1985*], [*Manchas 2025*], [*Área 1985 (%)*], [*Área 2010 (%)*], [*Área 2025 (%)*]),
  [< 10 ha], [2.119], [2.170], [12,6], [22,2], [21,5],
  [10–60 ha], [243], [277], [17,0], [31,1], [31,4],
  [60–180 ha], [43], [47], [11,8], [25,0], [22,8],
  [180–400 ha], [22], [12], [17,0], [11,5], [13,2],
  [> 400 ha], [11], [4], [41,6], [10,2], [11,2],
) <tab-manchas>

#figure(image("images/results/patches.png"), caption: [Número de manchas florestais por classe de área (a, b) e proporção da área florestal ocupada por cada classe (c), 1985–2025. O painel b amplia as classes de maior área.]) <patches>

Quanto à forma, as manchas maiores são também mais recortadas. O índice de forma médio foi de cerca de 1,6 nas manchas menores que 10 ha, e de 6,4 a 8,1 nas manchas maiores que 400 ha. A forma ponderada pela área das manchas florestais caiu de 5,5 para 3,4, o que indica que os remanescentes grandes e complexos foram substituídos por manchas mais simples.

O isolamento das manchas menores (< 10 ha) aumentou entre 1985 e 2000. A distância média ao vizinho mais próximo passou de 141 m para 173 m em 2000 e recuou para 160 m em 2025. A proporção de manchas com vizinho a até 200 m caiu de 80,7% (1985) para 71,2% (2000) e recuperou-se parcialmente para 75,7% (2025), sem retornar ao nível inicial. Já a agregação da floresta diminuiu de forma contínua: o índice de agregação (AI) caiu de 88,1% para 83,8%, e o índice de aglutinação (CLUMPY) de 0,846 para 0,813. Com apenas nove datas, essas tendências são apenas descritivas (correlação de Spearman ρ = −0,98 e −1,00).

#nota([
  As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo. Além disso, os limites de classe de tamanho usados aqui (\<10, 10–60, 60–180, 180–400 e \>400 ha) diferem dos adotados no relatório de análise (10–50, 50–100 e 100–400 ha); os valores de forma e de ENN por classe devem ser recalculados com os limites finais.
])

== Padrões nas demais classes e na paisagem
Outras classes mostraram trajetórias próprias. A formação campestre perdeu manchas de forma acentuada (de 1.631 para 518 manchas ao longo da série), enquanto a área média de cada mancha aumentou de 8 para 25 ha em 2015, o que sugere consolidação, e não fragmentação. A silvicultura passou de 55 para 296 manchas, com formas cada vez mais compactas (AI de 88,9% para 94,4%). A formação savânica apresentou aumento de AI após 1995 (de 78,3% para 81,1%), mas sem tendência estatisticamente significativa (p > 0,3).

Na escala da paisagem, o número total de manchas caiu de 7.020 em 1985 para 5.714 em 1995 e voltou a subir para 6.434 em 2025 (+12,6% desde 1995). A agregação da paisagem aumentou entre 1995 e 2005 (AI de 89,8% para 92,0%) e voltou a cair para 90,9% em 2025, indicando que a matriz se tornou novamente mais fragmentada após 2005.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


**Tool Call: typst compile main.typ /tmp/out.pdf 2>&1 | head -40**
Status: Completed

Command executed successfully.

## Assistant

<thinking>
I'm working through the Methods section now, covering the functional structure analysis, the neighbourhood rule, shape index, reprojection, and size classes, and I'll also need to define the AI, CLUMPY, LPI and ENN metrics the Results rely on, checking the script's metrics list to confirm what was actually computed.

Compilou sem erros. Agora vou definir AI, CLUMPY, ENN e LPI no capítulo de Métodos, consultando a lista de métricas do script.


</thinking>

**Tool Call: Read file `R/main/scripts/metrics_morales.r` (lines 1-75)**
Status: Completed

```9. Trabalho final/R/main/scripts/metrics_morales.r
     1	library(terra)
     2	library(landscapemetrics)
     3	library(tidyverse)
     4	
     5	# 1. Listar e carregar a série histórica do MapBiomas (1985-2025)
     6	arquivos <- list.files("data/raw/5y_reclassify/", pattern = "\\.tif$", full.names = TRUE)
     7	rasters_serie <- rast(arquivos)
     8	
     9	# ATENÇÃO: O MapBiomas nativo usa WGS84 (graus). O landscapemetrics exige
    10	# sistema projetado (metros) para calcular área e distância corretamente.
    11	# Altere o EPSG para o fuso UTM da sua área de estudo (ex: 31983 = UTM 23S).
    12	rasters_proj <- project(rasters_serie, "EPSG:31983", method = "near")
    13	
    14	# 2. Verificar o raster projetado (garante que está pronto para o pacote)
    15	check_landscape(rasters_proj)
    16	
    17	# 3. Definir as métricas de classe para os critérios do InVEST HRA
    18	# ed = Edge Density, area_mn = Mean Patch Area, cai_mn = Core Area Index, enn_mn = Euclidean Nearest-Neighbor
    19	metricas_selecionadas <- c(
    20	  "lsm_c_np", # number of patches (class level)
    21	  "lsm_l_np", # number of patches (landscape level)
    22	  "lsm_p_area", # area (patch level)
    23	  "lsm_c_area", # area (class level)
    24	  "lsm_c_pland", # landscape proportion (class level)
    25	  "lsm_c_cpland", # Core area percentage (class level)
    26	  "lsm_c_ca", # Área total da classe. É uma medida de composição, representando a soma da área de todos as mancahs
    27	  "lsm_c_area_mn", # Área média da mancha
    28	  "lsm_p_shape", #shape index (patch level)
    29	  # métricas de agregação
    30	    # mancha
    31	  'lsm_p_enn', # euclidean nearest neighbor (m)
    32	    # classe
    33	  "lsm_c_ai",
    34	  "lsm_c_clumpy",
    35	  "lsm_c_contig_mn",
    36	  # paisagem
    37	  "lsm_l_ai")
    38	
    39	layer_dates <- tibble(
    40	  layer = 1:nlyr(rasters_proj),
    41	  date = str_extract(names(rasters_proj), "\\d{4}")
    42	)
    43	
    44	
    45	# 4. Calcular as métricas para todos os anos da série
    46	# calculate_lsm processa automaticamente todas as camadas do SpatRaster
    47	resultados <- calculate_lsm(
    48	                rasters_proj,  what = metricas_selecionadas, directions = 8) |>
    49	              left_join(layer_dates, by = "layer") |>
    50	  relocate(date)
    51	
    52	resultados <- resultados |>
    53	  left_join(layer_dates, by = "layer") |>
    54	  relocate(date)
    55	
    56	resultados <- resultados |>
    57	  relocate(date)
    58	  
    59	write_csv(resultados, "data/raw/resultado_brutos.csv")
    60	
    61	
    62	# 5. Organizar os dados para facilitar a definição dos tercis/cortes
    63	resultados_limpos <- resultados |>
    64	  # O SpatRaster numera as camadas (1, 2, 3...). Ajuste o ano inicial conforme sua série.
    65	  left_join(layer_dates, by = "layer") |>
    66	  select(date, class, id, metric, value) |>
    67	  pivot_wider(names_from = metric, values_from = value) |>
    68	  arrange(date, class)
    69	
    70	write_csv(resultados_limpos, "output/resultados_limpos.csv", col_names = FALSE, append = FALSE)

```


## Assistant

<thinking>
I'm checking that the reprojection to EPSG:31983 uses nearest neighbour, which means the pixel size comes from the project settings, and that supports my hypothesis. The Methods mention ENN, shape, NP, PLAND and area, but not AI, CLUMPY, CONTIG or CPLAND, so I'll note that when I edit the "Análise da estrutura funcional das manchas florestais" section. I also need to look at how the Methods describe 1995 as 100%.

I'm correcting the Methods so the dynamics start at 1990 with 1985 as the 100% persistent baseline, since the text currently says 1995 and contradicts the figure. I'm also fixing the shape index description, which wrongly says both quantities are in area units, and checking that the neighbourhood rule is eight cells as the script uses, with a note to confirm because an earlier thread said rook. For the aggregation indices like AI and CLUMPY, I'll describe them in plain text rather than add citation keys that aren't in the bibliography.

O script confirmou que os rasters estão em EPSG:31983 com vizinho mais próximo e `directions = 8`, o que apoia a hipótese de escala. Agora vou corrigir as inconsistências e lacunas do capítulo de Métodos.


</thinking>

**Tool Call: dissertação/chapters/2.methods.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/2.methods.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ" :*
#import "../etc/formulas.typ" :*
// Change "Figure" to your desired text (e.g., "Fig." or "Figura")
#set figure(supplement: [Fig.])

// Change "Equation" to your desired text (e.g., "Eq." or "Equação")
#set math.equation(supplement: [Eq.])
#set heading(numbering: "1.1.") // ta aqui para não contar como página

= Métodos
== Área de estudo e escalas de análise
  #post-it(
    [#text(size:8pt,[Incluir texto\
    CAR: MG-3147402-031B373B36064777A4B3CA5E1F8B5D79 \
    Processo INCRA reguãlarizaço: 54170.002490/2004-98])]
  ) // Números dos processos do CAR e INCRA
  A área de estudo compreende os municípios de Paraopeba e Caetanópolis, nos quais estão inseridos o Território Quilombola de Pontinha. A comunidade ocupa uma área de 1.182 hectares, parcela aqui denominada Área ocupada de pontinha, sendo o território total, #highlight([como registrado no CAR]), de 12,4 mil hectares @fig-area.

  #figure(image("images/methods/mapa.png", width:50%), caption: [Área de estudo.]) <fig-area>

== Aquisição de dados
  Para análise da série histórica foi utilizada a base cartográfica da Coleção 11 do Mapbiomas @souza2020 com resolução de 30m.

  #[
    _PlanetScope_:
    A empresa de imagem de satélites Planet possui mais de 200 satélites que fornecem imagens diárias de todo o planet em altas resoluções (3\~4m). Apesar de as imagens serem comercializadas a alto custo, a Planet disponibiliza o acesso à essas imagens de graça para fins acadêmicos por meio do seu #abrev([Programa de Educação e Pesquisa (_Education and Research Program_)]).
    O programa dá acesso a até 3,000km² por mês de imagens obtidas dos satélites das missões RapidEye e PlanetScope. As imagens utilizadas para esse trabalho foram obtidas da frota de satélite _Dove_ e o instrumento _SuperDove_.
  ] <projetos-paralelos> // Parágrafo de sobre aquisição de imagens no Planet
  #post-it(
    [Acabei usando landsat 9 para pegar a banda SWIR e compor o índice de NDBI pro RF, mas não acho que ele seja estritamente necessário.]
  ) <projetos-paralelos> // Bandas utilizadas

== Análise de Uso e Cobertura do Solo
    Os dados de LULC foram analisados em intervalos de cinco anos, de 1985 até 2025, resultando na análise de 9 anos (1985, 1990, 1995, 2000, 2005, 2010, 2015, 2020, 2025). Esse intervalo de resolução temporal permite a análise de mudanças estruturais na paisagem em escalas de tempo maiores sem perder a capacidade de diferenciação estrutural, e reduz a demanda computacional necessária para análise das métricas da paisagem @morales2026.
    #[// Apud
      - Alta autocorrelação temporal e diferenciação estrutural limitada à nível de paisagem (#ref([\@kennedy2018]))
      - Esse intervalo espacial permite a análise em análises de fragmentação e conectividade, onde mudanças estruturais na paisagem ocorrem geralmente em maiores escalas de tempo. (#ref([\@song2018 \@vogelmann2012 \@winkler2021]))] <nota>

    As análises de uso e cobertura do solo foram realizadas utilizando a métrica de proporção da paisagem (PLAND), que calcula a porcentagem de área que cada classe de uso e cobertura ocupa na paisagem, por meio da biblioteca _landscapemetrics_ @landscapemetrics, versão 2.2.1, em ambiente virtual R, versão 4.5.2.

    Os rasters originais (WGS84, pixel nominal de 30 m) foram reprojetados para o sistema UTM SIRGAS 2000 zona 23S (EPSG:31983) pelo método do vizinho mais próximo, necessário para que áreas e distâncias fossem calculadas em unidades métricas. Como consequência, o pixel reprojetado difere do valor nominal de 900 m², e todas as áreas reportadas devem ser calculadas a partir da resolução do raster projetado, e não de uma área de pixel fixa.


  === Reclassificação
    Para simplificar a análise em classes representativas de cada uso e cobertura, as classes presentes na área do estudo da Coleção 11 do MapBiomas foram reclassificadas. A @id-reassign apresenta as reclassificações realizadas.

    As classes de campo alagado e área pantanosa; formação campestre e afloramento rochoso foram classificadas em uma única classe de formação campestre.
    O único cultivo que possuia uma classe própria foi a Soja, que foi agrupada com as outras Lavouras Perenes. // Talvez reagrupar tudo em uma única lavoura.

    #id_reassign <id-reassign> // Tabela de reclassificação (vide table.ytp)



== Análise da dinâmica florestal
  A análise da dinâmica florestal foi feita com base na metodologia utilizada por #prose(<morales2026>).
  Considerando que a cobertura florestal nunca é homogênea, e diferentes manchas de floresta podem se encontrar em diferentes estágios de sucessão, em cada ano da série histórica foram observados os eventos que ocorreram em cada remanescente de floresta, dado o ano ($t_n$) e o ano imediatamente anterior ($t_{n-1}$). Considerou-se floresta estável quando há presença de floresta em $t_n$ e $t_{n-1}$; Ganho florestal foi definido como a presença de floresta em $t_n$ e a ausência de floresta em $t_{n-1}$; e Perda Florestal como a ausência de floresta em $t_n$ e a presença de floresta em $t_{n-1}$.

  Dessa maneira, primeiramente foram gerados mapas binários de cobertura florestal ($1="floresta", 0="não floresta"$), e subsequentemente, cada píxel de cada raster da série histórica foi categorizado conforme as fórmulas _abaixo_. #nota([Ver como citar equações concatenadas (Eq.1-3)])), utilizando a biblioteca virtual _terra_, versão 1.9-50, em linguagem R, versão 4.5.2. O pacote _terra_ fornece métodos para análise e manipulação de dados espaciais em vetor e raster @hijmans2020. #[Incluir versão do R e terra]<citation-needed>


  #event_stable <estavel>
  #event_gain <ganho>
  #event_loss <perda>

  A cobertura florestal em 1985 foi definida como 100% floresta _persistente_, devido à impossibilidade de aplicar a metodologia em anos anteriores, dado que é o primeiro ano disponível, de modo que o primeiro intervalo analisado é 1985–1990. Como não é possível afirmar que todos os fragmentos florestais consistem em floresta primária ou avançada, considerou-se _Floresta Persistente_ a cobertura florestal em todo ano subsequente a 1985, e adotou-se o termo _Floresta em Regeneração_ para remanescentes de floresta que resultam do _ganho_ florestal.

  Além disso, para analisar o padrão de desmatamento florestal na região analisada, foi identificado se o desmatamento ocorreu em floresta persistente ou regenerativa, permitindo identificar a proporção dessas duas classes de cobertura florestal anualmente. Para tal cálculo, utilizou-se as seguintes fórmulas, também com o pacote _terra_:

  #persistent_loss <perda-persistente>
  #regenerating_loss <perda-regeneração>

  Então em cada ponto da série foi analizada a proporção entre floresta _estável, perdida_ e _ganha_, a proporção de desmatamento florestal em floresta _persistente_ e em _regeneração_, e a proporção de floresta _persistente_ e _em regeneração_ na área total.

== Análise da estrutura funcional das manchas florestais
  Para a análise das manchas, em cada classe de Uso e Cobertura do Solo foram calculados o número de manchas (NP), a área da mancha (AREA, em hectares) e a área média (AREA_MN), a proporção da classe na paisagem (PLAND), a porcentagem de área-núcleo (CPLAND), a complexidade do formato da mancha por meio do índice de forma (SHAPE), e a distância euclidiana ao vizinho mais próximo (ENN). A agregação das classes foi caracterizada pelo índice de agregação (AI), pelo índice de aglutinação (CLUMPY) e pela contiguidade média (CONTIG_MN); em escala de paisagem foram calculados NP e AI. As métricas foram calculadas com o pacote _landscapemetrics_ @landscapemetrics, versão 2.2.1, em ambiente R, versão 4.5.2, definindo manchas pela regra de oito vizinhos (_queen's case_, `directions = 8`).
    #nota([Confirmar que o `resultado_brutos.csv` foi gerado com `directions = 8` (o script `metrics_morales.r` assim indica, e é o padrão do pacote). Em conversa anterior, a regra foi descrita como _rook_; se for esse o caso, a descrição acima deve ser corrigida. Reportar a sensibilidade de NP, AI e ENN à regra de vizinhança, que altera diretamente a contagem de manchas.])
    #nota([Incluir referências de AI (He et al., 2000), CLUMPY (Eidenshink, 1992; McGarigal et al., 2023, FRAGSTATS) e SHAPE (Patton, 1975) no `refs.bib`.]) <citation-needed>

  Essas métricas de paisagem permitem inferir a mudança espaço temporal da paisagem florestal no contexto de ecologia da paisagem. Ao analisar a quantidade e área de fragmentos ao longo do tempo, podemos inferir possíveis mudanças na riqueza, fragmentação e capacidade de suporte dos fragmentos de abrigar espécies @lausch2015.

  As manchas florestais foram classificadas em cinco grupos (< 10ha, 10-60ha, 60-180ha, 180-400ha, >400ha) com base na área, de acordo com sua possível capacidade de suporte funcional para morcegos. #nota("Tem que melhorar esse texto").


  === Shape Index
  O índice de forma da mancha (_shape index_) é calculado pelo _landscapemetrics_ como $"SHAPE" = 0,25 dot p slash sqrt(a)$, em que $p$ é o perímetro (m) e $a$ é a área (m²) da mancha, isto é, a razão entre o perímetro observado e o perímetro de um quadrado de mesma área. É, portanto, uma medida adimensional de complexidade de formato, igual a 1 para um quadrado e crescente sem limite à medida que o formato se torna mais irregular, e permite inferir o potencial de efeito de borda sobre o fragmento.

    Como o raster tem resolução de cerca de 30 m, a menor mancha possível corresponde a um pixel (0,083 ha) e a menor ENN possível é a distância entre pixels separados por um pixel vazio (\~57,7 m). Por isso, as distribuições de ENN assumem poucos valores discretos, e foram preferidas médias e proporções de manchas abaixo de um limiar (≤ 100 m e ≤ 200 m) às medianas.



#[== Reconstrução de mapas de uso e cobertura do solo em resolução 3x3 por meio das imagens do PlanetScope
#nota([
Acredito que essa parte está bem adiantada. Já tenho o código para alguns modelos, e só seria necessário roda-los nas imagens de satélite finais, que pretendo produzir por meio de composição de mosaico, utilizando várias imagens mensais, assim que definir como será a análise de serviços ecossistêmicos.
])

Para a classificação do Uso e Cobertura de Terra na resolução de 3 metros, foram testados dois modelos de classificação: um supervisionado e um não supervisionado. Ambos foram utilizados na mesma imagem ortoretificada, com reflectância da superfície.

Ambas as análises foram realizadas utilizando a biblioteca do Python de aprendizagem de máquina _scikit-learn_, versão 1.9.0 @scikit-learn.

=== Modelo de Random Forest
// Tal análise foi realizada utilizando a biblioteca do Python _scikit-learn_, versão 1.9.0 @scikit-learn
#nota([
n_estimators=100,
criterion="gini",
max_depth=None,
min_samples_leaf=1,
min_samples_split=2,
])
Foi empregado o algoritmo de aprendizado de máquina Random Forest para a classificação por meio das bandas vermelha, verde, azul, próxima ao infravermelho (NIR), nova borda vermeda, verde I, azul costal e amarelo do instrumento _SuperDove_, além dos índices NDVI (_Normalized Difference Vegetation  Index_), NDBI (_Normalized Difference Built-up Index_) e NDWI (_Normalized Difference Water Index_), em um raster multibandas. #highlight([Para construção do NDBI, a foi utilizado o Landsat 9.])


/* Talvez seja necessário ground Truth. */

=== Modelo de Mistura Gaussiana com Inferêcia Bayesiana Variacional
#nota([Esse é um modelo mais complicado que a IA criou uma pipeline de análise. Foi uma coisa que eu explorei mais de curiosidade após ler o aritgo de #cite(<le2025>, form: "prose"), e não sei onde e como encaixaria na tese ou no artigo da disciplina. Mas de qualquer jeito deixo aqui.])

// Tal análise foi realizada pelo biblioteca do Python _scikit-learn_, versão 1.9.0 @scikit-learn
Foi utilizado um modelo de classificação não supervisionado, foi utilizado um Modelo de Mistura Gaussiana com Inferência Bayesiana Variacional #abrev([_Variational Bayesian Gaussian Mixture_ - VBGMM]), que já apresentou sucesso na classificação de paisagens heterogênenas com distintos cultivos e usos e cobertura de terra, em diferentes partes do mundo @le2025.

==== Pós classificação
#nota([Considerando os resultados dos modelos, acredito que pode ser necessário fazer alguns ajustes manuais aos rasters de LULC finais, mas acho necessário decidir o a pergunta/foco de serviços ecossistêmicos para o fazer o ajuste fino em acordo.])
] <projetos-paralelos> // Parágrafos sobre classificação das imagens 3m via RF, VBGMM e pós classificação

#[ === InVEST Suite
  #nota([
    Originalmente pensei em avaliar serviços ecossistêmicos utilizando cada célula como proxy. Mas o pensamento evoluiu a medida que lí sobre o tema, e o que vem a seguir é o que eu tenho pensado em fazer para a avaliação de serviços ecossistêmicos, no entanto, nada está feito:
  ])

  A suite de modelos do InVEST (_Integrated Valuation of Ecosystem Services and Tradeoffs_) é um conjunto de modelos para mapeamento e avaliação de serviços ecossistêmicos. A suite consiste de 26 modelos. Iniciando no projeto de pesquisa fiz uma análise preliminar dos 23 modelos, restando 13 que julguei interessantes para pontinha. A @fig-exclusion mostra os modelos, critérios de julgamento para exclusão, e modelos restantes.
  #figure(image("images/methods/InVEST_exclusion.png", width: 80%), caption: [Modelos do Invest e avaliação preliminar.]) <fig-exclusion>
  Dos 13 modelos restantes, dei uma debruçada no manual da suite, coletei o que de dado é necessário para rodar cada modelo, o que pode ser encontrado em anexo no material suplementar desse relatório.

  ==== Avaliação de Qualidade de Habitat e modelo de Risco de Habitat
  O modelo de qualidade modela a ualidade e raridade de habitats na paisagem como proxy para biodiversidade. Já o modelo de risco modela os riscos cumulativos à habitats e espécies por atividades humanas, e explora suas consequências.
  Em comparação ao de qualidade de habitat, o modelo HRA é melhor para ver o risco atual e futuro que as atividades humanas representam para priorizar decisões de manejo.

  #nota([Enquanto não exatamente relacionado à serviços ecossistêmicos, esse é um modelo que está prensente na suite do InVEST que eu acho que pode ser interessante para embasar algumas escolhas e estudos futuros pra área. Já rodei os dados de teste para garantir que consigo rodar o modelo na minha máquina.])

  O modelo de avaliação de risco de habitat do inVEST possibiita a avaliação do risco cumulativo que atividades humanas representam para habitats, e permite explorar as consequências para a entrega de serviços ecossistêmicos e biodiversidade.
  O modelo incorpora duas dimensões de informação para calcular risco ou impacto sobre componentes do ecossistema. Essas dimensões são exposiçao e consequência @fig-1.
  #figure(image("images/risk_plot.jpg")) <fig-1>

  *Exposição* é o grau no qual um habitat experiênica um estressor, dado a efetividade das práticas de manejo. \
  *Consequência* é a resposta específica daquele habitat a determinada exposição. Consequência incorpora a sensibilidade de cada habitat aos efeitos de um estressor, e a resiliência, ou habilidade do habitat de resistir ou recuperar de um extressor à qual está sendo exposto.

  #nota([
    Para embasar os pesos, além de um processo participativo com a comunidade, pensei em utilizar da análise de fragmentação/mudança do uso e cobertura do solo.])

  Para basear as escolhas dos pesos de exposição e consequência, a série histórica foi analisada visualmente, e foram feitas as análises das seguintes métricas da paisagem #highlight([Edge Density, Mean Patch Area, Core Area Index, Euclidian Nearest-Neighbor]).
  As análises foram realizadas em ambiente virtual no R (versão 4.5.2) utilizando a biblioteca landscapemetrics @landscapemetrics, versão 2.2.1.

  - Densidade da Borda (_Edge Density_): Padroniza a borda para uma unidade em área que facilita a comparação entre paisagens de diferetentes tamanhos;
  - Tamanho médio da mancha (_Mean Patch Area_): representa a função do número de manchas na classe, e a área total da classe;
  - Índice de Área do Núcleo (_Core Area Index_): quantifica o quanto da mancha é composto da área de núcleo, definida pelo #highlight([TEM QUE DE DEFINIR O BUFFER]) buffer que desigina a área de borda;
  - Vizinho mais próximo euclidiano (Euclidian nearest-neighbor): é a distância (m) de uma mancha para a mancha de mesmo tipo mais próxima.

  ==== Scenario Generator: Proximity Based
  Da mesma forma como os modelos de avaliação de qualidade e risco, o modelo de gerador de cenários não está relacionado com serviços ecossistêmicos, mas pode ser uma ferramenta interessante para o trabalho na parte de formação de formação de cenários (@cenarios).

  ==== Modelos de _Carbon Sequestration and Storage_ e _Forest Carbon Edge Effect_
  São dois modelos que medem o estoque e sequestro de carbono, o segundo levando o efeito de borda em florestas tropicais, segundo o método descrito em #prose(<chaplin-kramer2015a>).
  Acredito que dados de radar podem ser utilizados para estimar a quantidade de biomassa acima do solo, e acredito já ter visto dados sobre a biomassa abaixo do solo (raizes) para o cerrado sendo estimadas, que poderia ser utilizada como um proxy.

  ==== Modelos relacionados a bacia hidrográfica: Annual Water Yield, Nutrient Delivery Ratio, Sediment Delivery Ratio e Seasonal Water Yield <modelos_bacias>
  O quilombo de pontinha está inserido integralmente na Bacia do Rio São Francisco, e na Bacia do Rio Paraopeba, tocando marginalmente na sub bacia do Ribeirão Cipó (@bacias), segundo o #prose(<ibge2021>).
  #figure(image("images/methods/bacias.png", width:50%), caption: [Pontinha num contexto de bacias.]) <bacias>

  - O modelo de *Annual Water Yield* estima as relativas contribuições do rendimento de água por diferentes partes da paisagem para a bacia e sub bacias, fugindo um pouco do escopo que pretendia.
  - O modelo *Seasonal Water Yield* estima os esforços com foco em temporadas (seca, chuva), e a acho que pode ser utilizado fora de um contexto de drenagem de bacias. #highlight([Parece o mais promissor]).
  - *Nutrient Delivery Ratio e Sediment Delivery Ratio* mapeia o movimento de nutrientes e sedimentos em bacias e seus transportes a jusante nos cursos d'agua. Também são realizados a  nível de bacia, também fugindo um pouco da escala de Pontinha.



  ==== Crop production percentile e regression
  Estimam o rendimento e o valor de nutrientes de diferentes culturas de acorco com o raster de uso e cobertura do solo e não se encaixam com o propósito da pesquisa.

  ==== Modelo de polinização, qualidade cênica <polinização>
  - O modelo de polinização é calibrado apenas para abelhas, não podendo ser para o Pequi. No entando, poderia ser utilizado para medir a contribuição da área ocupada do quilombo para pastagem e cultivos no entorno.


  e o de qualidade cênica não acho que é relevante.

  == Modelagem conectividade funcional para polinizadores do Pequi.
  Encontrei alguns artigos sobre polinização do pequi @dias2017  @amaral2018 @collevatti2010, e alguns artigos sobre a movimentação de morcegos na paisagem @aguiar2014 e efeitos de mudança de habitat sobre morcegos @deoliveira2017,
  e mudanças climáticas sobre o pequi @silva2019 @vitorino2020.








  // == Reconstrução dos processos (licitações da terra)
  // opicional, caso alguem queira entrar.
] <projetos-paralelos>

#[== Cenários<cenarios>
  // @borjeson2006
  // #ideia(Como a visão de mundo afeta a exploração territorial dos cenários? Devemos nos permitir)
  #nota([Essa parte do meu projeto ainda não está definida, mas acredito que seja possível encaixar algum elemento de sócio, criar cenários participativos por meio de entrevistas/questionários. De qualquer forma, abaixo está o que eu pensei a respeito:])

  - Resiliência frente à mudanças climáticas;
  - Como a regularização fundiária poderia mudar o cenário do Território Quilombola de Pontinha?
  - Utilizar o mapa de 1985 como linha de base para medir algum processo.
] <projetos-paralelos>


#bibliography("../refs.bib", style: "apa")<skip>

```


## Assistant

<thinking>
I changed the report's wording on the 1995 forest cover and the Persistent Forest definition, so I'll flag that. The "(~57,7 m)" figure looks fine. Next is the Discussion section, which should be substantive but honest. I'll check that the citation keys exist before I rely on them.

I'm checking the remaining citation keys, morales2026 and the rest of the list, against the bibliography.


</thinking>

Agora vou escrever a Discussão, que hoje é só um esboço. Primeiro confirmo quais chaves bibliográficas existem, para só citar o que está no `refs.bib`.

**Tool Call: Search files for regex `^@\w+\{(metzger2021|dearaujofonseca2025|bezerra2025|aguiar2014|deoliveira2017|dias2017|amaral2018|collevatti2010|haddad2015|fahrig2003|fahrig2017|taubert2018|mapbiomas\w*|kennedy2018)\b`**
Status: Completed

Found 8 matches:

## Matches in 9. Trabalho final/dissertação/refs.bib

### dearaujofonseca2025 {The Importance of Indigenous Territories for the Provision of Ecosystem Services: {{A}} Case Study in the {{Brazilian Cerrado-Amazon Transition}}} › L147-148
```
@article{dearaujofonseca2025,
  title = {The Importance of Indigenous Territories for the Provision of Ecosystem Services: {{A}} Case Study in the {{Brazilian Cerrado-Amazon Transition}}},
```

17 lines remaining in ancestor node. Read the file to see all.

### bezerra2025 {{{BRValuation}}: A Systematic Comparison of Ecosystem Services across {{Brazilian}} Biomes and Ecosystems} › L193-194
```
@article{bezerra2025,
  title = {{{BRValuation}}: A Systematic Comparison of Ecosystem Services across {{Brazilian}} Biomes and Ecosystems},
```

14 lines remaining in ancestor node. Read the file to see all.

### metzger2021 {Considering Landscape-Level Processes in Ecosystem Service Assessments} › L272-273
```
@article{metzger2021,
  title = {Considering Landscape-Level Processes in Ecosystem Service Assessments},
```

14 lines remaining in ancestor node. Read the file to see all.

### amaral2018 {Efeito da estrutura da paisagem na diversidade genética neutra e adaptativa de {Caryocar} brasiliense {Camb.} ({Caryocaraceae})} › L373-374
```
@phdthesis{amaral2018,
  author      = {Amaral, Tatiana Souza do},
```

7 lines remaining in ancestor node. Read the file to see all.

### collevatti2010 {Short-Distance Pollen Dispersal and High Self-Pollination in a Bat-Pollinated Neotropical Tree} › L382-383
```
@article{collevatti2010,
  title = {Short-Distance Pollen Dispersal and High Self-Pollination in a Bat-Pollinated Neotropical Tree},
```

14 lines remaining in ancestor node. Read the file to see all.

### dias2017 {ECOLOGIA DA POLINIZAÇÃO E TROCA DE POLINIZADORES DE CARYOCAR BRASILIENSE SUBSP. INTERMEDIUM (CARYOCARACEAE), EM ÁREA MERIDIONAL DO CERRADO} › L398-399
```
@article{dias2017,
  title = {ECOLOGIA DA POLINIZAÇÃO E TROCA DE POLINIZADORES DE CARYOCAR BRASILIENSE SUBSP. INTERMEDIUM (CARYOCARACEAE), EM ÁREA MERIDIONAL DO CERRADO},
```

5 lines remaining in ancestor node. Read the file to see all.

### aguiar2014 {Habitat Use and Movements of {{Glossophaga}} Soricina and {{Lonchophylla}} Dekeyseri ({{Chiroptera}}: {{Phyllostomidae}}) in a {{Neotropical}} Savannah} › L405-406
```
@article{aguiar2014,
  title = {Habitat Use and Movements of {{Glossophaga}} Soricina and {{Lonchophylla}} Dekeyseri ({{Chiroptera}}: {{Phyllostomidae}}) in a {{Neotropical}} Savannah},
```

16 lines remaining in ancestor node. Read the file to see all.

### deoliveira2017 {The {{Response}} of {{Bats}} ({{Mammalia}}: {{Chiroptera}}) to {{Habitat Modification}} in a {{Neotropical Savannah}}} › L423-424
```
@article{deoliveira2017,
  title = {The {{Response}} of {{Bats}} ({{Mammalia}}: {{Chiroptera}}) to {{Habitat Modification}} in a {{Neotropical Savannah}}},
```

15 lines remaining in ancestor node. Read the file to see all.


## Assistant

<thinking>
I'm drafting the discussion from only the listed references, plus morales2026, lausch2015, souza2020, and metzger2021, and keeping the claims modest. The quilombo comparison wasn't done, so I'll flag that as a limitation. The existing discussion text cites hijmans2020 for the succession limitation, so I'm considering keeping a revised version of that point.


</thinking>

**Tool Call: dissertação/chapters/4.discussion.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/4.discussion.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *

= Discussão

== Estabilidade aparente e reorganização estrutural
O principal resultado deste estudo é que a trajetória da cobertura de vegetação nativa arbórea em Pontinha não pode ser resumida por sua área. A soma de formações florestal e savânica manteve-se entre 19,0% e 20,9% da paisagem de 1995 a 2025, mas, no mesmo período, a floresta perdeu a maior parte de suas grandes manchas, o número de manchas aumentou e a agregação diminuiu continuamente (AI de 88,1% para 83,8%). Esse padrão é compatível com a proposição de #prose(<morales2026>) de que a estabilidade da cobertura pode ocultar reorganização estrutural e funcional da paisagem, e reforça que métricas de composição isoladas são insuficientes para inferir a capacidade de suporte dos remanescentes @lausch2015.

Há, no entanto, diferenças de direção em relação ao estudo de referência, que não devem ser ignoradas. Enquanto #prose(<morales2026>) descrevem aumento da agregação e recuperação das manchas acima de 400 ha em um ecótono Mata Atlântica–Cerrado, em Pontinha as manchas acima de 400 ha continuaram a diminuir em participação (de 41,6% para 11,2% da área florestal) e a agregação não se recuperou. Duas razões metodológicas, ainda não testadas, podem contribuir: (i) aqui, floresta e savana foram analisadas como classes separadas, o que divide manchas contíguas e reduz a área e o recorte das maiores; e (ii) a reclassificação das classes e a extensão da paisagem diferem das do estudo de referência. Antes de atribuir a diferença a processos ecológicos, é necessário repetir a análise de manchas com as formações florestal e savânica fundidas.

== Uma perda concentrada no início da série
A maior parte da perda florestal e da fragmentação das grandes manchas ocorreu entre 1985 e 1995. Isso tem duas leituras possíveis. A primeira é que reflete conversão real, com expansão da pastagem (principal destino da floresta perdida em todos os intervalos) e, em seguida, da silvicultura, que ganhou peso como destino da perda entre 1995 e 2015. A segunda é que parte da mudança em 1985–1990 é artefato de classificação nos primeiros anos da série, nos quais há menos imagens de qualidade disponíveis e a acurácia do mapeamento é menor @souza2020. O intervalo 1985–1990 é o que mais influencia as tendências de longo prazo (por exemplo, correlação de Spearman entre NP e tempo de +0,73 em 1985–2025, mas +0,98 em 1990–2025). Neste trabalho, os resultados da primeira transição foram mantidos, mas as tendências devem ser interpretadas com essa ressalva, e a análise de sensibilidade iniciando em 1990 é um passo necessário.

== Regeneração, rejuvenescimento e o que as métricas não medem
A floresta persistente respondeu por 84% a 93% da cobertura florestal em cada ano, o que indica que a maior parte da floresta existente é antiga em relação à série (e, mais precisamente, que não foi suprimida desde 1985). Porém, a fração da perda que atinge floresta em regeneração aumentou para cerca de 50% nos dois últimos intervalos. Isso sugere que parte da floresta regenerada está sendo suprimida novamente, com ciclos curtos de supressão e rebrota. Como os volumes absolutos de perda nesses intervalos são pequenos (12 a 15 km²), essa interpretação deve ser tratada como hipótese. Além disso, a metodologia de dinâmica não identifica o estágio sucessional efetivo dos remanescentes, pois depende apenas da presença ou ausência de floresta em cada data. A distinção entre floresta persistente e em regeneração não equivale a floresta madura e secundária, e não substitui dados de estrutura da vegetação ou de biomassa.

O ganho florestal observado após 2010 ocorreu principalmente em novas manchas pequenas, e não pela consolidação de manchas existentes: o número de manchas aumentou, a agregação não se recuperou e a área média das manchas permaneceu em torno de 8 ha. Do ponto de vista funcional, a recuperação de área, portanto, não restabelece as condições de núcleo e de conectividade perdidas com as grandes manchas.

== Implicações para a conectividade e para os polinizadores do pequi
As classes de tamanho de mancha adotadas foram definidas com base na capacidade de suporte para morcegos. Os resultados indicam que a paisagem hoje depende de uma rede de manchas pequenas (86–87% das manchas têm menos de 10 ha) e de poucas manchas grandes (quatro acima de 400 ha). O isolamento das manchas pequenas aumentou até 2000 e se reduziu parcialmente depois, mas a distância média ao vizinho mais próximo (160 m em 2025) e a proporção de manchas a até 200 m de outra (75,7%) permanecem piores do que em 1985. Estudos sobre morcegos glossofagíneos em savanas neotropicais indicam deslocamentos noturnos capazes de atravessar matrizes abertas @aguiar2014, o que sugere que distâncias dessa ordem não são necessariamente barreiras, mas as respostas dos morcegos à modificação do habitat variam entre espécies @deoliveira2017. Além disso, a polinização do pequi por morcegos está associada a dispersão curta de pólen e alta autopolinização @collevatti2010, e a estrutura da paisagem afeta sua diversidade genética @amaral2018. Isso torna a manutenção de manchas e de seu entorno relevante para a cadeia produtiva do pequi. Essas relações, porém, não foram testadas aqui. A conectividade funcional será modelada em etapa posterior, e os resultados deste capítulo servem como linha de base estrutural para a escolha de limiares de dispersão e para a parametrização da resistência da matriz.

== Matriz, silvicultura e a escala da paisagem
A pastagem permaneceu como matriz dominante ao longo de toda a série, e o uso da terra que mais cresceu foi a silvicultura, cujas manchas são compactas e agregadas (AI de 88,9% para 94,4%). Do ponto de vista da permeabilidade da matriz @metzger2021, a substituição de parte da pastagem por silvicultura não é neutra, pois altera o contraste com os remanescentes nativos, e seu efeito sobre o movimento de polinizadores precisa ser avaliado separadamente. O fato de a silvicultura ter sido o segundo destino da floresta perdida entre 1990 e 2015 indica que a expansão da silvicultura ocorreu em parte à custa de vegetação nativa, e não apenas de pastagem.

== Limitações
- *Resolução e extensão.* A resolução de 30 m limita a detecção de manchas pequenas e de elementos lineares, como corredores de vegetação ripária, e a menor ENN possível (≈ 57,7 m) restringe a resolução das análises de isolamento.
- *Erros de classificação.* As variações de área em classes pequenas (lavouras perenes, mineração) e a redução da área urbana entre 1985 e 2005 sugerem ruído de classificação. As métricas de agregação dessas classes são instáveis e não foram interpretadas.
- *Escala de área.* As áreas da análise de dinâmica florestal e das métricas de paisagem foram calculadas com áreas de pixel diferentes (ver Resultados), e devem ser harmonizadas.
- *Regra de vizinhança.* A contagem de manchas e as métricas derivadas dependem da regra de conectividade (4 ou 8 vizinhos), cuja sensibilidade ainda não foi quantificada.
- *Série curta.* Com nove datas, as tendências monotônicas são descritivas, não inferenciais.
- *Escala de análise.* A paisagem analisada abrange os municípios de Paraopeba e Caetanópolis. Os resultados descrevem a paisagem regional e ainda não permitem comparar o território ocupado pela comunidade quilombola com o entorno. Essa comparação, central ao objetivo do projeto, depende de recortar as métricas por unidade de governança (@dearaujofonseca2025).

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


**Tool Call: sed -i 's|^// #include "chapters/1.intro.typ"|// #include "chapters/1.intro.typ"|; s|^// #include "chapters/4.discussion.typ"|#include "chapters/4.discussion.typ"|' main.typ && typst compile main.typ /tmp/out.pdf 2>&1 | head -30**
Status: Completed

Command executed successfully.

## Assistant

<thinking>
I'm checking a few factual claims I made earlier that I haven't verified. The point about fewer, less accurate images in the early Landsat years cites Souza 2020, which seems to cover it, so it's a mild claim I can note in the summary. I'm also looking at the forestry-gain percentages for 1995 to 2015.

I'm checking the forestry-gain figures from 1990 to 2015, which run 13%, 28%, 17%, 21%, 28%, and 30%, so the range is 13% to 30%. The average plot size around 8 hectares also checks out, so I'm wrapping up and moving on to the summary.


</thinking>

Reescrevi os Resultados e a Discussão e ajustei trechos de Métodos. O projeto compila sem erros com `typst compile main.typ`. Só conferi isso; não revi o PDF.

## O que mudou

- **`3.results.typ`:** escrevi o capítulo em prosa de artigo, com duas tabelas (`@tab-composicao`, `@tab-manchas`) e legendas nas figuras. Ele cobre:
  - composição da paisagem;
  - dinâmica da floresta;
  - estrutura das manchas, incluindo forma, isolamento, AI e CLUMPY;
  - outras classes e escala da paisagem.

  Os números vêm do `relatorio.md` e das figuras que li. Os da tabela de classes de tamanho de mancha (10–60, 60–180 e 180–400 ha) estão no painel b da figura `patches.png`.
- **`2.methods.typ`:**
  - Adicionei a reprojeção para EPSG:31983.
  - Corrigi "1995" para "1985" como ano-base da floresta persistente.
  - Listei todas as métricas calculadas, com `directions = 8`.
  - Escrevi a fórmula do SHAPE (`0,25·p/√a`, igual a 1 para um quadrado), que confirmei na documentação do pacote.
  - Expliquei por que o ENN assume poucos valores discretos.
- **`4.discussion.typ`:** estava quase vazio. Agora tem discussão em subseções:
  - estabilidade aparente da cobertura versus reorganização estrutural;
  - perda concentrada no início da série;
  - regeneração;
  - conectividade e polinizadores do pequi;
  - matriz e silvicultura;
  - limitações.

  Também o incluí em `main.typ`.

## Problemas encontrados

1. **Escala de área na dinâmica florestal.** As áreas em km² de `forest_dynamics.png` ficam cerca de 6,5% acima das áreas das métricas de paisagem. A razão é a mesma em todos os anos (1,065). A causa provável é que o script de dinâmica multiplica os pixels por 900 m², enquanto as métricas usam o raster reprojetado. Isso é hipótese. Deixei uma nota no texto pedindo para recalcular com `terra::expanse` ou `cellSize`. As proporções em % não mudam.
2. **Regra de vizinhança.** O script usa `directions = 8`, que também é o padrão do pacote. Na conversa anterior você disse que usava rook. Escrevi 8 vizinhos e deixei uma nota para você confirmar.
3. **Transição 1985–1990.** Ela é muito grande e puxa todas as tendências. O texto trata isso como ressalva, e há uma nota para checar nos mapas anuais do MapBiomas.
4. **Fusão de floresta e savana.** O artigo de referência funde as duas formações antes de calcular as manchas. Aqui elas estão separadas. Isso pode explicar parte das diferenças com o artigo, mas não testei.

## Afirmações sem checagem

- Na Discussão, a frase de que os primeiros anos da série têm acurácia menor (citando `souza2020`) é plausível, mas não conferi no artigo.
- Os limites de classe de tamanho do relatório (10–50, 50–100, 100–400 ha) diferem dos usados no texto. O ENN e o SHAPE por classe, que vieram do relatório, precisam ser recalculados com os limites finais.
- Não incluí no `refs.bib` as referências de AI, CLUMPY e SHAPE (He, Eidenshink, Patton, FRAGSTATS). Deixei uma nota pedindo para adicioná-las.

Quer que eu escreva o script para recalcular a dinâmica florestal com a área real do pixel? Ou prefiro rodar a análise de manchas com floresta e savana fundidas?

## User

[@Untitled (2525:2526)](zed:///agent/untitled-buffer#L2525:2526) Please check the scripts in [@forest_dynamics.r](file:///home/jpmr/Mestrado/9.%20Trabalho%20final/R/main/scripts/forest_dynamics.r) and [@forest_transitions.r](file:///home/jpmr/Mestrado/9.%20Trabalho%20final/R/main/scripts/forest_transitions.r) to see if there's a problem in code that accounts why the area is above the results. Also check the script that generates the plot [@plot_fig4.r](file:///home/jpmr/Mestrado/9.%20Trabalho%20final/R/main/scripts/plot_fig4.r) .

## Assistant

<thinking>
I'm reading forest_transitions.r next to check how the analysis is set up. Looking at forest_dynamics.r, the pixel area is a fixed 900 m² constant, but at about 19°S the real area is closer to 845 m², so the forest areas are probably overestimated by around 6.5%.

I'm checking the plot logic now. The persistent-plus-gain total in the third plot leaves out regenerating forest gained in earlier epochs, so it comes out below the real total forest. In 1995 the figures work out to about 223.7 against a total near 236.2, and the 1990 percentage checks out.

The loss calculation only uses the previous epoch's gain, so forest that regrew earlier and was later cleared gets dropped from the loss total. That makes the percentages in the loss breakdown too low for regenerating forest, which means the "56.3% in 2020" figure may be off and needs rechecking.

I'm checking whether the output rasters exist in data/raw/forest_dynamics so I can verify the numbers directly. I also want to confirm the 1990 split of 100/0 holds, since there's no gain before that epoch. Next I'll compare the formulas in formulas.typ against the code, and check whether the metrics' 1990 forest area (about 245.5 km²) is consistent with the 261.47 km² from the dynamics output, which would imply a ratio of roughly 1.065.

I'm going to look at the files in data/raw/forest_dynamics and check whether R is available, so I can verify the numbers directly.


</thinking>

Vou ler o `forest_transitions.r` e as equações do texto, e ver se os rasters de saída existem para testar as hipóteses com dados.

**Tool Call: Read file `R/main/scripts/forest_transitions.r`**
Status: Completed

```9. Trabalho final/R/main/scripts/forest_transitions.r
     1	# =============================================================================
     2	# Pipeline Script: Forest Transitions by Land Cover Class
     3	# =============================================================================
     4	# Analyzes:
     5	# 1. Which land cover classes lost forest turned into (Deforestation Destination)
     6	# 2. Which land cover classes were reforested/regenerated (Reforestation Origin)
     7	# 3. Disaggregates persistent forest loss vs regenerating forest loss
     8	#
     9	# Inputs:
    10	# - data/raw/5y_reclassify/reclass_mapbiomas_<year>.tif
    11	# - data/raw/forest_dynamics/loss_<year>.tif, gain_<year>.tif
    12	#   (and persistent_loss_<year>.tif, regenerating_loss_<year>.tif)
    13	#
    14	# Outputs:
    15	# - data/raw/forest_dynamics/transitions/loss_dest_class_<year>.tif
    16	# - data/raw/forest_dynamics/transitions/gain_orig_class_<year>.tif
    17	# - output/forest_transitions_all.csv
    18	# - output/forest_loss_destinations.csv
    19	# - output/forest_gain_origins.csv
    20	# - output/forest_transitions_analysis.png
    21	# =============================================================================
    22	
    23	library(terra)
    24	library(dplyr)
    25	library(tidyr)
    26	library(ggplot2)
    27	library(patchwork)
    28	library(shadowtext)
    29	
    30	# -----------------------------------------------------------------------------
    31	# 1. Configuration and Class Dictionary
    32	# -----------------------------------------------------------------------------
    33	# Factor to convert 30m MapBiomas pixels (30m x 30m = 900m²) directly to km²
    34	pixel_area_km2 <- 0.0009
    35	
    36	# Load standard class names and palette if available, or define fallback
    37	if (file.exists("scripts/conf/useful_objects.r")) {
    38	  source("scripts/conf/useful_objects.r")
    39	} else {
    40	  id_names <- c(
    41	    "1"  = "Formação florestal",
    42	    "2"  = "Formação savânica",
    43	    "3"  = "Formação campestre",
    44	    "4"  = "Silvicultura",
    45	    "5"  = "Pastagem",
    46	    "6"  = "Lavoura (perene)",
    47	    "7"  = "Lavoura (temporária)",
    48	    "8"  = "Área urbanizada",
    49	    "9"  = "Mineração",
    50	    "10" = "Água"
    51	  )
    52	
    53	  id_colors <- c(
    54	    "1"  = "#1f8d49",
    55	    "2"  = "#7dc975",
    56	    "3"  = "#d6bc74",
    57	    "4"  = "#7a5900",
    58	    "5"  = "#edde8e",
    59	    "6"  = "#d082de",
    60	    "7"  = "#C27BA0",
    61	    "8"  = "#d4271e",
    62	    "9"  = "#9c0027",
    63	    "10" = "#2532e4"
    64	  )
    65	}
    66	
    67	# Directories
    68	dir_dynamics <- "data/raw/forest_dynamics"
    69	dir_reclass  <- "data/raw/5y_reclassify"
    70	dir_output   <- "output"
    71	dir_rasters  <- file.path(dir_dynamics, "transitions")
    72	
    73	dir.create(dir_output, recursive = TRUE, showWarnings = FALSE)
    74	dir.create(dir_rasters, recursive = TRUE, showWarnings = FALSE)
    75	
    76	# -----------------------------------------------------------------------------
    77	# 2. Transition Extraction Loop Across 5-Year Epochs (1985-2025)
    78	# -----------------------------------------------------------------------------
    79	years <- seq(1985, 2025, by = 5)
    80	
    81	df_loss_dest            <- data.frame()
    82	df_gain_orig            <- data.frame()
    83	df_persistent_loss_dest <- data.frame()
    84	df_regen_loss_dest      <- data.frame()
    85	
    86	for (i in 2:length(years)) {
    87	  y_prev <- years[i - 1]
    88	  y_curr <- years[i]
    89	  period_label <- paste0(y_prev, "-", y_curr)
    90	
    91	  message(sprintf("Processing transitions for epoch: %s ...", period_label))
    92	
    93	  # --- 2.1 Load LULC reclassified rasters ---
    94	  reclass_prev_file <- file.path(dir_reclass, paste0("reclass_mapbiomas_", y_prev, ".tif"))
    95	  reclass_curr_file <- file.path(dir_reclass, paste0("reclass_mapbiomas_", y_curr, ".tif"))
    96	
    97	  if (!file.exists(reclass_prev_file) || !file.exists(reclass_curr_file)) {
    98	    warning(sprintf("Reclassified LULC rasters missing for %s. Skipping.", period_label))
    99	    next
   100	  }
   101	
   102	  rec_prev <- rast(reclass_prev_file)
   103	  rec_curr <- rast(reclass_curr_file)
   104	
   105	  # --- 2.2 Load Forest Dynamics rasters ---
   106	  loss_file  <- file.path(dir_dynamics, paste0("loss_", y_curr, ".tif"))
   107	  gain_file  <- file.path(dir_dynamics, paste0("gain_", y_curr, ".tif"))
   108	
   109	  if (!file.exists(loss_file) || !file.exists(gain_file)) {
   110	    warning(sprintf("Forest dynamics rasters missing for %d. Skipping.", y_curr))
   111	    next
   112	  }
   113	
   114	  loss_r <- rast(loss_file)
   115	  gain_r <- rast(gain_file)
   116	
   117	  # --- 2.3 Deforestation Destination: What class did lost forest turn into? ---
   118	  # Pixels deforested between y_prev and y_curr are queried against the LULC map at y_curr
   119	  loss_dest_raster <- mask(rec_curr, loss_r, maskvalues = 0)
   120	
   121	  # Export transition raster
   122	  loss_raster_out <- file.path(dir_rasters, paste0("loss_dest_class_", y_curr, ".tif"))
   123	  writeRaster(
   124	    loss_dest_raster,
   125	    loss_raster_out,
   126	    gdal = c("COMPRESS=LZW"),
   127	    datatype = "INT1U",
   128	    overwrite = TRUE
   129	  )
   130	
   131	  # Tabular extraction
   132	  freq_loss <- freq(loss_dest_raster)
   133	  if (nrow(freq_loss) > 0) {
   134	    total_loss_px <- sum(freq_loss$count)
   135	    df_loss_period <- data.frame(
   136	      Period          = period_label,
   137	      Start_Year      = y_prev,
   138	      End_Year        = y_curr,
   139	      Transition_Type = "Lost_Forest_Destination",
   140	      Class_ID        = as.integer(freq_loss$value),
   141	      Class_Name      = id_names[as.character(freq_loss$value)],
   142	      Pixel_Count     = freq_loss$count,
   143	      Area_km2        = round(freq_loss$count * pixel_area_km2, 4),
   144	      Percentage      = round((freq_loss$count / total_loss_px) * 100, 2)
   145	    )
   146	    df_loss_dest <- rbind(df_loss_dest, df_loss_period)
   147	  }
   148	
   149	  # --- 2.4 Breakdown: Persistent Loss vs Regenerating Loss Destination ---
   150	  pers_loss_file  <- file.path(dir_dynamics, paste0("persistent_loss_", y_curr, ".tif"))
   151	  regen_loss_file <- file.path(dir_dynamics, paste0("regenerating_loss_", y_curr, ".tif"))
   152	
   153	  if (file.exists(pers_loss_file)) {
   154	    pers_r <- rast(pers_loss_file)
   155	    pers_dest_raster <- mask(rec_curr, pers_r, maskvalues = 0)
   156	    freq_pers <- freq(pers_dest_raster)
   157	    if (nrow(freq_pers) > 0) {
   158	      tot_pers_px <- sum(freq_pers$count)
   159	      df_pers_period <- data.frame(
   160	        Period          = period_label,
   161	        Start_Year      = y_prev,
   162	        End_Year        = y_curr,
   163	        Transition_Type = "Persistent_Loss_Destination",
   164	        Class_ID        = as.integer(freq_pers$value),
   165	        Class_Name      = id_names[as.character(freq_pers$value)],
   166	        Pixel_Count     = freq_pers$count,
   167	        Area_km2        = round(freq_pers$count * pixel_area_km2, 4),
   168	        Percentage      = round((freq_pers$count / tot_pers_px) * 100, 2)
   169	      )
   170	      df_persistent_loss_dest <- rbind(df_persistent_loss_dest, df_pers_period)
   171	    }
   172	  }
   173	
   174	  if (file.exists(regen_loss_file)) {
   175	    regen_r <- rast(regen_loss_file)
   176	    regen_dest_raster <- mask(rec_curr, regen_r, maskvalues = 0)
   177	    freq_regen <- freq(regen_dest_raster)
   178	    if (nrow(freq_regen) > 0) {
   179	      tot_regen_px <- sum(freq_regen$count)
   180	      df_regen_period <- data.frame(
   181	        Period          = period_label,
   182	        Start_Year      = y_prev,
   183	        End_Year        = y_curr,
   184	        Transition_Type = "Regenerating_Loss_Destination",
   185	        Class_ID        = as.integer(freq_regen$value),
   186	        Class_Name      = id_names[as.character(freq_regen$value)],
   187	        Pixel_Count     = freq_regen$count,
   188	        Area_km2        = round(freq_regen$count * pixel_area_km2, 4),
   189	        Percentage      = round((freq_regen$count / tot_regen_px) * 100, 2)
   190	      )
   191	      df_regen_loss_dest <- rbind(df_regen_loss_dest, df_regen_period)
   192	    }
   193	  }
   194	
   195	  # --- 2.5 Reforestation Origin: Which classes were converted to forest? ---
   196	  # Pixels that gained forest between y_prev and y_curr are queried against LULC at y_prev
   197	  gain_orig_raster <- mask(rec_prev, gain_r, maskvalues = 0)
   198	
   199	  # Export transition raster
   200	  gain_raster_out <- file.path(dir_rasters, paste0("gain_orig_class_", y_curr, ".tif"))
   201	  writeRaster(
   202	    gain_orig_raster,
   203	    gain_raster_out,
   204	    gdal = c("COMPRESS=LZW"),
   205	    datatype = "INT1U",
   206	    overwrite = TRUE
   207	  )
   208	
   209	  # Tabular extraction
   210	  freq_gain <- freq(gain_orig_raster)
   211	  if (nrow(freq_gain) > 0) {
   212	    total_gain_px <- sum(freq_gain$count)
   213	    df_gain_period <- data.frame(
   214	      Period          = period_label,
   215	      Start_Year      = y_prev,
   216	      End_Year        = y_curr,
   217	      Transition_Type = "Reforestation_Origin",
   218	      Class_ID        = as.integer(freq_gain$value),
   219	      Class_Name      = id_names[as.character(freq_gain$value)],
   220	      Pixel_Count     = freq_gain$count,
   221	      Area_km2        = round(freq_gain$count * pixel_area_km2, 4),
   222	      Percentage      = round((freq_gain$count / total_gain_px) * 100, 2)
   223	    )
   224	    df_gain_orig <- rbind(df_gain_orig, df_gain_period)
   225	  }
   226	}
   227	
   228	# -----------------------------------------------------------------------------
   229	# 3. Export Tabular Data
   230	# -----------------------------------------------------------------------------
   231	df_transitions_all <- bind_rows(
   232	  df_loss_dest,
   233	  df_gain_orig,
   234	  df_persistent_loss_dest,
   235	  df_regen_loss_dest
   236	)
   237	
   238	write.csv(df_transitions_all, file.path(dir_output, "forest_transitions_all.csv"), row.names = FALSE)
   239	write.csv(df_loss_dest, file.path(dir_output, "forest_loss_destinations.csv"), row.names = FALSE)
   240	write.csv(df_gain_orig, file.path(dir_output, "forest_gain_origins.csv"), row.names = FALSE)
   241	
   242	message("CSV tables exported to 'output/' successfully.")
   243	
   244	# -----------------------------------------------------------------------------
   245	# 4. Generate Visualizations (ggplot2 + patchwork)
   246	# -----------------------------------------------------------------------------
   247	# 4.1 Lost Forest Destination Plot
   248	p_loss <- ggplot(df_loss_dest, aes(x = factor(End_Year), y = Area_km2, fill = factor(Class_ID, levels = names(id_names)))) +
   249	  geom_col(position = "stack") +
   250	  geom_shadowtext(
   251	    aes(label = ifelse(Percentage >= 4, paste0(round(Percentage, 0), "%"), "")),
   252	    position = position_stack(vjust = 0.5),
   253	    color = "white",
   254	    bg.color = "black",
   255	    bg.r = 0.1,
   256	    size = 2.8
   257	  ) +
   258	  scale_fill_manual(values = id_colors, labels = id_names, drop = FALSE) +
   259	  labs(
   260	    title = "Destino da Floresta Desmatada (Perda)",
   261	    subtitle = "Classes para as quais a floresta foi convertida (Valores internos em % da perda do período)",
   262	    x = "Ano",
   263	    y = expression("Área desmatada (km"^2*")"),
   264	    fill = "Classe de Cobertura"
   265	  ) +
   266	  theme_classic() +
   267	  theme(legend.position = "bottom")
   268	
   269	# 4.2 Reforestation Origin Plot
   270	p_gain <- ggplot(df_gain_orig, aes(x = factor(End_Year), y = Area_km2, fill = factor(Class_ID, levels = names(id_names)))) +
   271	  geom_col(position = "stack") +
   272	  geom_shadowtext(
   273	    aes(label = ifelse(Percentage >= 4, paste0(round(Percentage, 0), "%"), "")),
   274	    position = position_stack(vjust = 0.5),
   275	    color = "white",
   276	    bg.color = "black",
   277	    bg.r = 0.1,
   278	    size = 2.8
   279	  ) +
   280	  scale_fill_manual(values = id_colors, labels = id_names, drop = FALSE) +
   281	  labs(
   282	    title = "Origem das Áreas Reforestadas / Regeneradas (Ganho)",
   283	    subtitle = "Classes de uso da terra anteriores que deram origem à floresta (Valores internos em % do ganho)",
   284	    x = "Ano final do período",
   285	    y = expression("Área regenerada (km"^2*")"),
   286	    fill = "Classe de Cobertura"
   287	  ) +
   288	  theme_classic() +
   289	  theme(legend.position = "bottom")
   290	
   291	# 4.3 Combine into single publication-ready figure
   292	transitions_plot <- (p_loss / p_gain) +
   293	  plot_layout(guides = "collect") &
   294	  theme(
   295	    legend.position = "bottom",
   296	    legend.title = element_text(face = "bold", size = 10),
   297	    legend.text = element_text(size = 9)
   298	  )
   299	
   300	ggsave(
   301	  filename = file.path(dir_output, "forest_transitions_analysis.png"),
   302	  plot = transitions_plot,
   303	  width = 12,
   304	  height = 10,
   305	  dpi = 300
   306	)
   307	
   308	message("Transition analysis complete. Figure saved to 'output/forest_transitions_analysis.png'.")

```


**Tool Call: Read file `dissertação/etc/formulas.typ`**
Status: Completed

```9. Trabalho final/dissertação/etc/formulas.typ
     1	// Índices RS
     2	#let ndvi = $ "NDVI" &&= ("NIR" - "red") / ("NIR" + "red") $
     3	#let ndwi = $ "NDWI" &&= ("green" - "NIR") / ("green" + "NIR") $
     4	#let evi = $ "EVI" &&= 2.5 dot ("NIR" - "red") / ("NIR" + 6.0 dot "red" - 7.5 dot "blue" + 1.0) $
     5	#let savi = $ "SAVI" &&= 1.5 dot ("NIR" - "red") / ("NIR" + "red" + 0.5) $
     6	
     7	// Análise da Dinâmica Florestal
     8	#let event_stable = $ "Estável"_n = "Estável"_(n-1) dot "Floresta"_n $
     9	#let event_gain = $ "Ganho"_n = "Floresta"_n - "Floresta"_(n-1) $
    10	#let event_loss = $ "Perda"_n = "Floresta"_(n-1) - "Floresta"_n $
    11	#let persistent_loss = $ "Perda persistente"_n = "Perda"_n dot "Estável"_(n-1) $
    12	#let regenerating_loss = $ "Perda regeneração"_n = "Perda Regeneração"_n dot "Ganho"_(n-1) $

```


**Tool Call: Find paths matching “`**/data/raw/{binary_forest_cover,forest_dynamics,5y_reclassify}/**`”**
Status: Completed

```json
{
  "offset": 0,
  "current_matches_page": [],
  "all_matches_len": 0
}
```

**Tool Call: which R Rscript; Rscript -e 'for (p in c("terra","tidyverse","landscapemetrics")) cat(p, requireNamespace(p, quietly=TRUE), "\n")'**
Status: Completed

```
/usr/local/bin/R
/usr/local/bin/Rscript
terra TRUE
tidyverse TRUE
landscapemetrics FALSE
```

## Assistant

<thinking>
I need to find the raster files, since they aren't in the project and might be stored somewhere else.


</thinking>

Os rasters não estão nesse caminho. Vou procurar os `.tif` em outros lugares do projeto.

**Tool Call: Find paths matching “`**/*.tif`”**
Status: Completed

```json
{
  "offset": 0,
  "current_matches_page": [
    "/home/jpmr/Mestrado/9. Trabalho final/R/main/data/raw/mapb_cerrado.tif"
  ],
  "all_matches_len": 1
}
```

**Tool Call: ls -la R/main R/main/data R/main/data/raw 2>&1 | head -40**
Status: Completed

```
R/main:
total 34528
drwxr-xr-x. 8 jpmr jpmr     4096 nov 19 14:30 .
drwxr-xr-x. 3 jpmr jpmr     4096 nov 19 14:20 ..
-rw-r--r--. 1 jpmr jpmr       42 nov  7 19:26 air.toml
-rw-r--r--. 1 jpmr jpmr   283391 nov 19 12:35 area_classes_evolucao.png
-rw-r--r--. 1 jpmr jpmr    77433 nov 19 11:09 code_sarapui_landscape.R
-rw-r--r--. 1 jpmr jpmr 10943797 out 14 10:34 dados_ocorrencia_temp.csv
drwxr-xr-x. 5 jpmr jpmr     4096 out 16 08:43 data
-rw-r--r--. 1 jpmr jpmr    77214 out 26 19:00 forest_dinamics.png
-rw-r--r--. 1 jpmr jpmr   261314 nov 18 11:49 forest_dynamics.png
-rw-r--r--. 1 jpmr jpmr      223 nov  7 19:26 .lintr
-rw-r--r--. 1 jpmr jpmr   267866 nov 18 12:41 LULC_analysis.png
-rw-r--r--. 1 jpmr jpmr      205 nov 19 11:07 main.Rproj
-rw-r--r--. 1 jpmr jpmr     9678 set 22 21:26 Metzger et al_2021.r
-rw-r--r--. 1 jpmr jpmr 15775250 nov 10 12:26 Morales e Valente - 2026 - Apparent Forest‐Cover Stability Conceals Structural and Functional Landscape Reorganization in a Hum.pdf
drwxr-xr-x. 2 jpmr jpmr     4096 nov 19 12:35 output
-rw-r--r--. 1 jpmr jpmr   258617 nov 18 12:17 patches.png
-rw-r--r--. 1 jpmr jpmr     1098 nov  6 15:00 pipeline.drawio
-rw-r--r--. 1 jpmr jpmr  5967982 nov 19 13:45 .RData
drwxr-xr-x. 4 jpmr jpmr     4096 set 22 18:51 renv
-rw-r--r--. 1 jpmr jpmr   331614 nov  6 12:16 renv.lock
-rw-r--r--. 1 jpmr jpmr    16796 nov 19 13:43 .Rhistory
-rw-r--r--. 1 jpmr jpmr   588418 nov 18 12:18 ridge.png
-rw-r--r--. 1 jpmr jpmr       26 set 22 18:50 .Rprofile
drwxr-xr-x. 4 jpmr jpmr     4096 set 22 18:49 .Rproj.user
drwxr-xr-x. 6 jpmr jpmr     4096 nov 19 12:27 scripts
drwxr-xr-x. 3 jpmr jpmr     4096 nov  5 13:08 skills
-rw-r--r--. 1 jpmr jpmr   407190 set 30 16:12 slide.ipynb

R/main/data:
total 28
drwxr-xr-x. 5 jpmr jpmr 4096 out 16 08:43 .
drwxr-xr-x. 8 jpmr jpmr 4096 nov 19 14:30 ..
drwxr-xr-x. 3 jpmr jpmr 4096 out 28 12:02 clean
-rw-r--r--. 1 jpmr jpmr 2139 set 28 15:35 legend_code_mapbiomas_brazil_collection_11.csv
drwxr-xr-x. 6 jpmr jpmr 4096 nov 19 14:10 raw
drwxr-xr-x. 2 jpmr jpmr 4096 out 16 08:45 temp_terra

R/main/data/raw:
```

## Assistant

<thinking>
The rasters may be gitignored and untracked, but they could still be sitting on disk. I'll list the contents of data/raw to see what's actually there.


</thinking>

**Tool Call: ls data/raw data/raw/* | head -80; ls output**
Status: Completed

```
data/raw/DESCRICAO_DA_LEGENDA_MAPBIOMAS_BRASIL_COLECAO_11_PDF.pdf
data/raw/mapb_cerrado.tif
data/raw/Mapbiomas classes reclassification_v2.xlsx
data/raw/Mapbiomas classes reclassification.xlsx
data/raw/resultado_brutos.csv

data/raw:
5y_reclassify
binary_forest_cover
DESCRICAO_DA_LEGENDA_MAPBIOMAS_BRASIL_COLECAO_11_PDF.pdf
forest_dynamics
GBIF
mapb_cerrado.tif
mapbiomas_5y
Mapbiomas classes reclassification_v2.xlsx
Mapbiomas classes reclassification.xlsx
mapbiomas_serie
resultado_brutos.csv

data/raw/5y_reclassify:
reclass_mapbiomas_1985.tif
reclass_mapbiomas_1990.tif
reclass_mapbiomas_1995.tif
reclass_mapbiomas_2000.tif
reclass_mapbiomas_2005.tif
reclass_mapbiomas_2010.tif
reclass_mapbiomas_2015.tif
reclass_mapbiomas_2020.tif
reclass_mapbiomas_2025.tif

data/raw/binary_forest_cover:
binary_forestmapbiomas_1985.tif
binary_forestmapbiomas_1985.tif.aux.xml
binary_forestmapbiomas_1990.tif
binary_forestmapbiomas_1990.tif.aux.xml
binary_forestmapbiomas_1995.tif
binary_forestmapbiomas_2000.tif
binary_forestmapbiomas_2005.tif
binary_forestmapbiomas_2010.tif
binary_forestmapbiomas_2015.tif
binary_forestmapbiomas_2020.tif
binary_forestmapbiomas_2025.tif
binary_forestmapbiomas_2025.tif.aux.xml
binary_forestreclass_mapbiomas_1985.tif
binary_forestreclass_mapbiomas_1990.tif
binary_forestreclass_mapbiomas_1995.tif
binary_forestreclass_mapbiomas_2000.tif
binary_forestreclass_mapbiomas_2005.tif
binary_forestreclass_mapbiomas_2010.tif
binary_forestreclass_mapbiomas_2015.tif
binary_forestreclass_mapbiomas_2020.tif
binary_forestreclass_mapbiomas_2025.tif
gain_1990.tif
gain_1995.tif
gain_2000.tif
gain_2005.tif
gain_2010.tif
gain_2015.tif
gain_2020.tif
gain_2025.tif
loss_1990.tif
loss_1995.tif
loss_2000.tif
loss_2005.tif
loss_2010.tif
loss_2015.tif
loss_2020.tif
loss_2025.tif
Mapbiomas classes reclassification.xlsx
persistent_loss_1990.tif
persistent_loss_1995.tif
persistent_loss_2000.tif
persistent_loss_2005.tif
persistent_loss_2010.tif
persistent_loss_2015.tif
persistent_loss_2020.tif
persistent_loss_2025.tif
regenerating_loss_1990.tif
regenerating_loss_1995.tif
regenerating_loss_2000.tif
area_classes_evolucao.png	 metricas_5y_2026_full		       pc_sensitivity_plot.png
forest_gain_origins.csv		 metricas_paisagem_morales_2026_2.csv  pc_summary.csv
forest_loss_destinations.csv	 metricas_paisagem_morales_2026.csv    pc_timeseries.csv
forest_transitions_all.csv	 metricas_paisagem_morales_2026.xlsx   pc_timeseries_plot.png
forest_transitions_analysis.png  pc_network_evolution_plot.png	       resultados_limpos.csv
last_area_classes_evolucao.png	 pc_node_contributions.csv	       ridges.png
lulc_ana.png			 pc_sensitivity.csv		       shape_ridges.png
mapbiomas_3x3_grid.png		 pc_sensitivity_network_plot.png
```

## Assistant

The data are on disk, so I can test the hypotheses directly. I'll check the CRS and pixel size, true cell areas, and whether the loss decomposition adds up.

**Tool Call: Create directory \`9. Trabalho final/R/main/output/diagnostico\`**
Status: Completed

Created directory 9. Trabalho final/R/main/output/diagnostico

**Tool Call: R/main/output/diagnostico/diagnostico\_area.R**
Status: Completed

Diff: 9. Trabalho final/R/main/output/diagnostico/diagnostico_area.R
```
# Diagnóstico read-only: por que as áreas de forest_dynamics.r excedem as das métricas de paisagem?
library(terra)
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")

f <- function(y) rast(sprintf("data/raw/binary_forest_cover/binary_forestmapbiomas_%d.tif", y))
rc <- function(y) rast(sprintf("data/raw/5y_reclassify/reclass_mapbiomas_%d.tif", y))

r85 <- f(1985)
cat("== Raster binário 1985 ==\n"); print(r85)
cat("CRS é lon/lat?", is.lonlat(r85), "\n")
cat("res:", res(r85), "\n")
cs <- cellSize(r85, unit = "m")
cat("área de célula (m2) min/mean/max:", unlist(global(cs, c("min", "mean", "max"))), "\n")

# 1) Área florestal 1990: contagem*900 vs área real vs mapa reclassificado (classe 1)
for (y in c(1985, 1990, 2025)) {
  b <- f(y)
  n <- global(b, "sum", na.rm = TRUE)[1, 1]
  real_km2 <- global(b * cellSize(b, unit = "km"), "sum", na.rm = TRUE)[1, 1]
  cat(sprintf("%d  binário: n=%d  n*0.0009=%.2f km2  area real=%.2f km2  razao=%.4f\n",
              y, n, n * 0.0009, real_km2, n * 0.0009 / real_km2))
}

# 2) Binário (forest.tif) vs classe 1 do reclass: são o mesmo conjunto?
for (y in c(1985, 1990, 2025)) {
  b <- f(y); r <- rc(y)
  nb <- global(b, "sum", na.rm = TRUE)[1, 1]
  nr <- global(r == 1, "sum", na.rm = TRUE)[1, 1]
  cat(sprintf("%d  binário(sum)=%d  reclass==1 (sum)=%d\n", y, nb, nr))
}
cat("\nValores únicos binário 1990:\n"); print(unique(values(f(1990))))
cat("\nBinário forestreclass 1990 (soma):\n")
print(global(rast("data/raw/binary_forest_cover/binary_forestreclass_mapbiomas_1990.tif"), "sum", na.rm = TRUE))

# 3) Decomposição da perda: persistent_loss + regenerating_loss == loss ?
yrs <- seq(1990, 2025, 5)
for (y in yrs) {
  d <- "data/raw/binary_forest_cover/"
  L  <- global(rast(sprintf("%sloss_%d.tif", d, y)), "sum", na.rm = TRUE)[1, 1]
  P  <- global(rast(sprintf("%spersistent_loss_%d.tif", d, y)), "sum", na.rm = TRUE)[1, 1]
  rg <- file.path(d, sprintf("regenerating_loss_%d.tif", y))
  R  <- if (file.exists(rg)) global(rast(rg), "sum", na.rm = TRUE)[1, 1] else NA
  cat(sprintf("%d  loss=%d  pers=%d  regen=%s  pers+regen=%s  nao_atribuido=%s  (pct pers/(p+r)=%.1f ; pct pers/loss=%.1f)\n",
              y, L, P, R, P + R, L - P - R, 100 * P / (P + R), 100 * P / L))
}

```


## Assistant

<thinking>
I'm noticing the dynamics script wrote to data/raw/forest_dynamics, yet the files are in binary_forest_cover, so it may be an earlier version. I'll check the forest_dynamics directory and run the script, though the paths might fail.


</thinking>

**Tool Call: ls data/raw/forest_dynamics | head -20; Rscript output/diagnostico/diagnostico_area.R 2>&1 | head -80**
Status: Completed

The user stopped this command. Output captured before stopping:

```
epoch_stable_1990.tif
epoch_stable_1995.tif
epoch_stable_2000.tif
epoch_stable_2005.tif
epoch_stable_2010.tif
epoch_stable_2015.tif
epoch_stable_2020.tif
epoch_stable_2025.tif
gain_1990.tif
gain_1995.tif
gain_2000.tif
gain_2005.tif
gain_2010.tif
gain_2015.tif
gain_2020.tif
gain_2025.tif
loss_1990.tif
loss_1995.tif
loss_2000.tif
loss_2005.tif
```

Since the user intentionally interrupted this command, ask them what they would like to do next rather than automatically retrying or assuming something went wrong.

## User

Continue

## Assistant

<thinking>
The user wants me to continue, so the earlier run probably died on large rasters. My script also pointed at the wrong folder for the loss files, which are in forest_dynamics/ rather than binary_forest_cover/. I'll fix that path, add a timeout, and check the raster dimensions first with a quick describe call.

Encontrei um erro no script: ele busca `loss_*` em `binary_forest_cover/`, mas esses arquivos estão em `forest_dynamics/`. Vou corrigir o caminho e verificar primeiro o tamanho dos rasters.


</thinking>

**Tool Call: Rscript -e 'library(terra); r <- rast("data/raw/binary_forest_cover/binary_forestmapbiomas_1990.tif"); print(r); cat("lonlat:", is.lonlat(r), "\n"); print(file.size("data/raw/binary_forest_cover/binary_forestmapbiomas_1990.tif")/1e6)'; ls data/raw/forest_dynamics | grep -c .**
Status: Completed

Command "Rscript -e 'library(terra); r <- rast("data/raw/binary_forest_cover/binary_forestmapbiomas_1990.tif"); print(r); cat("lonlat:", is.lonlat(r), "\n"); print(file.size("data/raw/binary_forest_cover/binary_forestmapbiomas_1990.tif")/1e6)'; ls data/raw/forest_dynamics | grep -c ." timed out. No output was captured.

## Assistant

<thinking>
Even reading metadata is timing out, which is odd, so I suspect renv startup from the .Rprofile might be the culprit, maybe trying a network call or just being slow. I'll try running Rscript with --vanilla and a timeout, and maybe check the system terra install or gdalinfo directly.


</thinking>

O comando travou, provavelmente pelo `.Rprofile` com `renv`. Vou rodar com `--vanilla`.

**Tool Call: Rscript --vanilla -e 'library(terra); r <- rast("data/raw/binary_forest_cover/binary_forestmapbiomas_1990.tif"); print(r); cat("lonlat:", is.lonlat(r), "\n")'**
Status: Completed

```
terra 1.9.50
class       : SpatRaster
size        : 1112, 1577, 1  (nrow, ncol, nlyr)
resolution  : 0.0002694946, 0.0002694946  (x, y)
extent      : -44.66388, -44.23888, -19.42948, -19.1298  (xmin, xmax, ymin, ymax)
coord. ref. : lon/lat WGS 84 (EPSG:4326)
source      : binary_forestmapbiomas_1990.tif
name        : classification_1990
min value   :                   0
max value   :                   1
lonlat: TRUE
```

## Assistant

<thinking>
The raster is small, about 1.75 million cells, so the earlier timeout probably came from renv rather than the data. I'll run the full diagnostic with --vanilla to check that.


</thinking>

O raster é pequeno (1,75 milhão de células), então o travamento foi do `renv`. Rodo o diagnóstico completo agora.

**Tool Call: Rscript --vanilla output/diagnostico/diagnostico_area.R 2>&1**
Status: Completed

```
terra 1.9.50
== Raster binário 1985 ==
class       : SpatRaster
size        : 1112, 1577, 1  (nrow, ncol, nlyr)
resolution  : 0.0002694946, 0.0002694946  (x, y)
extent      : -44.66388, -44.23888, -19.42948, -19.1298  (xmin, xmax, ymin, ymax)
coord. ref. : lon/lat WGS 84 (EPSG:4326)
source      : binary_forestmapbiomas_1985.tif
name        : classification_1985
min value   :                   0
max value   :                   1
CRS é lon/lat? TRUE
res: 0.0002694946 0.0002694946
área de célula (m2) min/mean/max: 844.3157 845.0715 845.8236
1985  binário: n=399414  n*0.0009=359.47 km2  area real=337.53 km2  razao=1.0650
1990  binário: n=290525  n*0.0009=261.47 km2  area real=245.50 km2  razao=1.0650
2025  binário: n=240336  n*0.0009=216.30 km2  area real=203.10 km2  razao=1.0650
1985  binário(sum)=399414  reclass==1 (sum)=399414
1990  binário(sum)=290525  reclass==1 (sum)=290525
2025  binário(sum)=240336  reclass==1 (sum)=240336

Valores únicos binário 1990:
     classification_1990
[1,]                   0
[2,]                   1

Binário forestreclass 1990 (soma):
                       sum
classification_1990 172169
1990  loss=129446  pers=129446  regen=0  pers+regen=129446  nao_atribuido=0  (pct pers/(p+r)=100.0 ; pct pers/loss=100.0)
1995  loss=61667  pers=55105  regen=6562  pers+regen=61667  nao_atribuido=0  (pct pers/(p+r)=89.4 ; pct pers/loss=89.4)
2000  loss=42948  pers=29475  regen=9502  pers+regen=38977  nao_atribuido=3971  (pct pers/(p+r)=75.6 ; pct pers/loss=68.6)
2005  loss=32943  pers=18679  regen=7090  pers+regen=25769  nao_atribuido=7174  (pct pers/(p+r)=72.5 ; pct pers/loss=56.7)
2010  loss=25277  pers=11512  regen=5013  pers+regen=16525  nao_atribuido=8752  (pct pers/(p+r)=69.7 ; pct pers/loss=45.5)
2015  loss=13694  pers=5393  regen=3101  pers+regen=8494  nao_atribuido=5200  (pct pers/(p+r)=63.5 ; pct pers/loss=39.4)
2020  loss=16885  pers=5013  regen=6447  pers+regen=11460  nao_atribuido=5425  (pct pers/(p+r)=43.7 ; pct pers/loss=29.7)
2025  loss=14318  pers=3825  regen=3924  pers+regen=7749  nao_atribuido=6569  (pct pers/(p+r)=49.4 ; pct pers/loss=26.7)
```

## Assistant

<thinking>
I've confirmed both bugs. The area gap of 900 versus 845.07 works out to exactly 1.065, and that's because the raster is in lon/lat, so each pixel is about 845 m² at 19°S rather than a reprojection effect as I'd guessed. The dynamics script is using the nominal 900 on that lon/lat raster, and the metrics area is computed through projection to 31983.

I'm checking the area discrepancy against the raster's lon/lat grid, and the cell size works out to about 845 m² at this latitude, so the dynamics script's nominal 900 is the source. The metrics figure matches the true area, so only the notes in the results need updating. I'm also re-examining the loss decomposition, since regenerating loss only counts the previous epoch's gain and misses forest that regenerated earlier and persisted. That leaves the unassigned share of loss rising steadily over time.

I'm checking whether the loss split matches the formulas: the typst version defines persistent loss against the epoch-to-epoch stable forest, while the code uses cumulative persistence, so the two disagree. The Results percentages for regenerating loss also look wrong and need correcting.

I'm now fixing the formulas so they match the code: the persistent loss uses the cumulative persistent forest from the previous epoch, and regenerating loss is the remainder, with the typo in the self-referential definition corrected. I'm also checking the third plot, where the total forest series is being set equal to the persistent forest.

I'm checking the persistence numbers for 2025 more closely, since the 91% label implies a persistent forest of about 126 km² out of 216 km², which would mean only about 58% persistent rather than 91%. I'll recompute this per year in R to confirm, and also verify the stable-forest figure of 203.81.

I'm checking the transition logic in forest_transitions.r: the loss and gain masks look correct, and the zero values get masked out properly. The same 900 m² area constant appears there too, though the percentages are unaffected. I'm also wondering whether the forest-to-savanna destinations are really a classification ambiguity rather than a true change.

I'm noting that the savanna transitions account for 7–36% of gain and 7–24% of loss, which looks more like ecotone flicker in the mapping than real change. I also see that the forestreclass raster sums to 172169 rather than the 290525 from the binary forest layer, but nothing in the scripts uses that file, so I'm setting it aside for now.

I'm deciding how to wrap up: the area and loss-decomposition bugs are clear enough to fix directly in the scripts, along with the third plot's total-forest series, and I'll note the regenerated rasters as derived outputs.

I'm weighing whether to apply the fixes to the scripts and rerun them, or to compute the corrected numbers separately first so the original outputs stay untouched. I'll settle on the approach before I edit anything.

I'm weighing whether to overwrite the derived rasters in data/raw/forest_dynamics with corrected versions, since the old regenerating-loss outputs carry the bug and forest_transitions.r reads them downstream. They are reproducible from the scripts, so rewriting them looks like the intent, though I'm still considering whether to do it without checking first.

I'm weighing whether to overwrite the derived forest dynamics outputs, since only the regenerating loss rasters change. I'm leaning toward writing the fixed scripts to a separate directory first so the original results stay intact, and then regenerating the figure there to check it. I'd still need to decide whether the chapter's copy of the figure should be replaced afterward.

I'm going to back up the thesis figures first, then fix the area calculation in the dynamics script to use the real cell size rather than the nominal 900. After that I'll rerun the dynamics and transitions scripts and check that the percentages hold up.

I'm switching the area calculation to a proper cell-size raster so the totals come out in real km², and I'm rewriting regenerating loss as the share of current loss that wasn't persistent forest. I'll also add total forest and regenerating-forest columns so the third plot has the series it needs.

I'm settling on the regenerating-loss definition: any forest that wasn't continuously present since 1985 counts, including forest that was lost and later regained. I'm also planning to write the edits next.

Os dados mostram o problema de escala que eu já suspeitava, mais um erro de lógica que não tinha percebido e que altera os resultados. Vou calcular os valores corretos antes de fazer a correção.


</thinking>

**Tool Call: R/main/output/diagnostico/diagnostico\_dinamica.R**
Status: Completed

Diff: 9. Trabalho final/R/main/output/diagnostico/diagnostico_dinamica.R
```
# Read-only: compara a dinâmica "como está" com a versão corrigida (área real + decomposição completa)
library(terra)
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")
yrs <- seq(1985, 2025, 5)
rs <- lapply(yrs, function(y) rast(sprintf("data/raw/binary_forest_cover/binary_forestmapbiomas_%d.tif", y)))
cs <- cellSize(rs[[1]], unit = "km")
A <- function(r) global(r * cs, "sum", na.rm = TRUE)[1, 1]

prev <- rs[[1]]; pers_prev <- prev; out <- list()
for (i in 2:length(rs)) {
  cur <- rs[[i]]
  stable <- prev * cur
  gain <- ifel(cur - prev > 0, 1, 0)
  loss <- ifel(prev - cur > 0, 1, 0)
  pers <- pers_prev * cur
  pl <- loss * pers_prev                # perda de floresta persistente
  rl <- loss * (1 - pers_prev)          # perda de floresta em regeneração (qualquer idade)
  out[[i - 1]] <- data.frame(
    Year = yrs[i], Forest_km2 = A(cur), Stable_km2 = A(stable), Gain_km2 = A(gain), Loss_km2 = A(loss),
    Persistent_km2 = A(pers), Regen_km2 = A(cur) - A(pers),
    PersLoss_km2 = A(pl), RegenLoss_km2 = A(rl))
  prev <- cur; pers_prev <- pers
}
d <- do.call(rbind, out)
d$Perc_PersLoss <- 100 * d$PersLoss_km2 / d$Loss_km2
d$Perc_RegenLoss <- 100 - d$Perc_PersLoss
d$Perc_Persistent_of_forest <- 100 * d$Persistent_km2 / d$Forest_km2
d$Perc_Regen_of_forest <- 100 - d$Perc_Persistent_of_forest
d$check_stable_plus_gain <- d$Stable_km2 + d$Gain_km2 - d$Forest_km2
write.csv(d, "output/diagnostico/dinamica_corrigida.csv", row.names = FALSE)
print(round(d, 2), row.names = FALSE)

```


**Tool Call: Rscript --vanilla output/diagnostico/diagnostico_dinamica.R 2>&1**
Status: Completed

```
terra 1.9.50
 Year Forest_km2 Stable_km2 Gain_km2 Loss_km2 Persistent_km2 Regen_km2
 1990     245.50     228.13    17.37   109.39         228.13     17.37
 1995     221.80     193.40    28.40    52.11         181.57     40.23
 2000     209.30     185.50    23.80    36.30         156.66     52.64
 2005     199.67     181.46    18.21    27.84         140.87     58.80
 2010     192.31     178.31    14.00    21.36         131.15     61.16
 2015     205.12     180.74    24.38    11.57         126.59     78.53
 2020     203.46     190.85    12.61    14.27         122.35     81.11
 2025     203.10     191.36    11.73    12.10         119.12     83.97
 PersLoss_km2 RegenLoss_km2 Perc_PersLoss Perc_RegenLoss
       109.39          0.00        100.00           0.00
        46.56          5.54         89.36          10.64
        24.91         11.39         68.63          31.37
        15.78         12.05         56.70          43.30
         9.73         11.63         45.54          54.46
         4.56          7.02         39.38          60.62
         4.24         10.03         29.69          70.31
         3.23          8.87         26.71          73.29
 Perc_Persistent_of_forest Perc_Regen_of_forest check_stable_plus_gain
                     92.92                 7.08                      0
                     81.86                18.14                      0
                     74.85                25.15                      0
                     70.55                29.45                      0
                     68.20                31.80                      0
                     61.71                38.29                      0
                     60.14                39.86                      0
                     58.65                41.35                      0
```

## Assistant

<thinking>
I've confirmed the area figures: the ratio is exactly 1.0650, with a real cell size of 845 m². I also found a bug in the regenerating-loss calculation. The gain term only covers the previous epoch, so loss from older regenerating forest goes unattributed, up to 40-48% of the loss from 2005 onward. That inflates the persistent-loss percentage and understates regeneration loss, so I need to correct it.

I'm rechecking the regeneration shares against the corrected figures, and the loss from regenerating forest comes to roughly 10.6% in the earliest period, climbing to about 73% by 2025. The plot's persistent share is also wrong: it should be about 59% in 2025, not 91%, which means the "84-93% persistent" claim in my results text has to change. I also want to check whether the falling persistent loss fraction is just a built-in effect of the shrinking persistent pool, by comparing the regenerating share of loss with its share of the prior-year forest stock.

I'm checking the regenerating share of loss against each period's prior-year stock to see whether regenerating forest is lost out of proportion to its size. Persistent forest loses about 2-3% per five-year period late in the series, while regenerating forest loses roughly 10-13%, so regeneration is disappearing about four times faster.

I'm planning to add the regeneration-share-of-loss figures to the script as columns, so the numbers can be reproduced rather than only quoted in the text. I'm also checking the gain and loss rasters in the script, which are 0/1 and look right, before moving on to the transitions code.

I'm checking the transitions script next: the loss rasters use the same 0.0009 km² pixel area, so they carry the same 6.5% bias, while the gain and origin logic looks sound. The 116.5 km² total in the figure matches the pixel count times that area, and the persistent-loss percentages in the CSV aren't used in the plot.

I'm now updating the km² figures in the results to the corrected values: a 1990 loss of 109.4 km², with later losses falling from 52.1 down to 12.1, and gains staying between about 12 and 28 km². The persistent share of forest also needs replacing, falling from 92.9% in 1990 to about 58% by 2025.

I'm weighing whether to edit the scripts directly or just report the fixes. The user asked me to check for problems, so I'll leave their code alone and propose the changes, including the pixel-area correction for the transitions script. The manuscript numbers can be updated from the corrected CSV in the meantime.

I'm planning to regenerate the figures with the corrected numbers, saving them under a new filename so the originals stay untouched. For the transitions figure I'll use the exact per-pixel area rather than the rounded one, since the cell size varies only slightly across the raster.

I'm writing a corrected script that recomputes the dynamics and transitions together, using the existing binary loss and gain rasters and the exact per-cell area instead of the fixed 0.0009 km² value.

I'm planning to write a corrected analysis: an updated dynamics CSV with per-period rates, a transitions CSV, and two figures at 300 dpi. First I need to check whether the required plotting packages load under a vanilla R session, since the project might depend on renv library paths.

O diagnóstico confirmou a causa da diferença de área e mostrou dois erros de lógica que eu não tinha previsto. Vou verificar se os pacotes de gráfico estão disponíveis fora do `renv` para regenerar as figuras.


</thinking>

**Tool Call: Rscript --vanilla -e 'for (p in c("ggplot2","dplyr","tidyr","patchwork","shadowtext")) cat(p, requireNamespace(p, quietly=TRUE), "\n")'; ls renv/library 2>/dev/null | head**
Status: Completed

```
ggplot2 TRUE
dplyr TRUE
tidyr TRUE
patchwork TRUE
shadowtext TRUE
linux-fedora-44
```

## Assistant

<thinking>
I've got the findings in hand now. I'm weighing whether to touch their scripts: they asked me to check, so I'm leaning toward reporting rather than editing, though writing corrected copies is a possibility. The Results section also seems to carry wrong figures, like the 56.3% regeneration loss, which I want to verify against the data.

I'm now deciding between patching the scripts directly and holding off, since the Results figures I wrote are wrong and I don't want to publish them. I'm leaning toward fixing the clearly wrong claims in the text from the diagnostic CSV, flagging that the figure needs regenerating, and offering to patch the scripts rather than overwriting their outputs.

I'm checking the corrected figures against the diagnostic CSV: the 1990 loss of 129,446 pixels at 0.0009 km² each comes to 116.5, which matches, and the corrected loss for the series is 109.39. The pixel-area constant of 1.0650 also checks out. The real problem is the plotted persistent share, which leaves out older regenerating forest, so the true persistent share falls to about 59% by 2025 rather than staying near 84–93%.

I'm now rewriting the discussion section, and I also need to fix the Methods equation, which has a typo and is circular. The corrected form should make persistent forest the stable base and define regeneration loss as the share of loss falling on forest that is not persistent. I'll update the Methods text and add a clear definition of persistent forest alongside it.

Next I'm putting the corrected figures into the Results section, starting with the annual loss, gain, and stable forest series from the diagnostic output.

Now I'm checking the corrected numbers against the raw output: the loss is 129,446 pixels at 0.0009 km² each, which gives 116.5 km², and the gain looks like 18.5 against a corrected 17.37. Next I'm rewriting the Results paragraphs on forest dynamics, with the share of loss falling on regenerating forest rising from 0 in 1990 to about 73% by 2025, and the persistent share of total forest dropping from roughly 93% to about 59%.

O diagnóstico confirmou o erro de escala e encontrou mais dois, na decomposição da perda e na figura 3. Vou corrigir antes os números que tirei da figura errada.


</thinking>

**Tool Call: Search files for regex `^== Din|^== Estrutura`**
Status: Completed

Found 2 matches:

## Matches in 9. Trabalho final/dissertação/chapters/3.results.typ

### = Resultados › == Composição da paisagem e mudança no uso e cobertura do solo › L33
```
== Dinâmica da floresta
```

15 lines remaining in ancestor node. Read the file to see all.

### = Resultados › == Dinâmica da floresta › L48
```
== Estrutura das manchas florestais
```

26 lines remaining in ancestor node. Read the file to see all.


## Assistant

<thinking>
I've got the diagnosis down, and now I'm weighing whether to touch the scripts or just report. The user only asked me to check, so editing their code feels like overstepping, though the text's numbers are wrong because they came from the flawed plot. The PNG is also still stale, so I'm deciding between modest script fixes with regenerated output and keeping my changes to the Typst text alone.

I'm now checking whether the corrected numbers also reach the Discussion, where I'd cited the old figures like "cerca de 50%" and "84–93%". Those values come from the flawed plot, so they need revising to the corrected 58.7–92.9%. The areas in the transitions CSV are inflated by about 6.5% from the 0.0009 factor, though the percentages hold, and I'm confirming the loss and gain masks are right.

The bar heights come from total loss, so they look right, but the share each bar shows is off because the proportions are based on incomplete data. I also need to fix the Methods formula for regenerating loss in formulas.typ, which currently writes it as loss times prior-year gain and refers back to itself on the right-hand side. It should instead use loss times one minus last year's persistent share. The persistent forest definition in the text also isn't reflected in a formula yet, so I'll add one there too.


</thinking>

Diagnóstico concluído. Vou atualizar o texto da tese com os valores corretos, então leio a seção afetada.

**Tool Call: Read file `dissertação/chapters/3.results.typ` (lines 33-47)**
Status: Completed

```9. Trabalho final/dissertação/chapters/3.results.typ
    33	== Dinâmica da floresta
    34	A perda florestal foi maior no início da série. Ela diminuiu de 116,5 km² no intervalo 1985–1990 (cerca de um terço da floresta existente em 1985) para 12,9 km² no intervalo 2020–2025, enquanto o ganho florestal, que corresponde a floresta regenerada, variou entre 12,5 e 30,3 km² por intervalo (@forest-dinamics; valores em km² sujeitos à correção de escala indicada abaixo). A floresta persistente (presente desde 1985) representou entre 83,9% e 92,9% da cobertura florestal em cada ano.
    35	
    36	Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).
    37	
    38	Nos últimos intervalos, a perda passou a atingir cada vez mais a floresta regenerada. A fração da perda que incidiu sobre floresta regenerada foi nula em 1990, quando toda a perda era de floresta persistente, e atingiu 56,3% em 2020 e 50,6% em 2025. Como as perdas absolutas são pequenas nesses intervalos (12 a 15 km²), essas proporções são sensíveis a poucos pixels.
    39	
    40	#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>
    41	
    42	#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>
    43	
    44	#nota([
    45	  *Inconsistência de escala a corrigir antes de submeter.* Os balanços da @forest-dinamics fecham internamente (estável + perda = floresta em $t_(n-1)$; estável + ganho = floresta em $t_n$), mas as áreas ficam ≈ 6,5% acima das da @LULC-analysis (p. ex., floresta em 1990: 242,97 + 18,5 = 261,5 km² contra 245,5 km² nas métricas). A causa provável é que o script de dinâmica converte pixels em área multiplicando por 900 m² (pixel nominal de 30 m), enquanto as métricas de paisagem usam o raster reprojetado para EPSG:31983 (pixel ≈ 28,8 m; área mínima de mancha de 0,0831 ha). Em Pontinha, a ≈ 19° S, o pixel de 30 m em graus tem ≈ 845 m², o que reproduz a razão de 1,065 (hipótese a confirmar). Recalcular a dinâmica sobre os rasters projetados (`terra::cellSize` ou `expanse`) e atualizar os valores em km² do texto e da figura. As proporções (%) não são afetadas.
    46	])
    47	

```


## Assistant

<thinking>
I'm reconciling the loss figures, which now run from about 109 km² in 1990 down to roughly 12 km² in 2025, and the gains, which span about 11.7 to 28.4 km². I'm also tracking the persistent share, falling steadily from around 93% to 59%, while the regeneration-loss share climbs to about 73%.

I'm checking that the 1985 loss of about 337.5 km² works out to roughly 32% of the 109.4 km² figure, and I'm confirming that the stable area plus the gain adds back up to the forest total.


</thinking>

**Tool Call: dissertação/chapters/3.results.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/3.results.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ": *

// acurácia não é tão bom, melhor intersection reunion, f1 score, precision

= Resultados
== Composição da paisagem e mudança no uso e cobertura do solo
A paisagem de estudo, com 148.091 ha, passou por uma reorganização expressiva entre 1985 e 2025 (@LULC-analysis). A cobertura de formação florestal declinou de 22,79% (33.746,22 ha) para 13,72% (20.317,61 ha), uma redução de 39,8%. Quase toda a queda ocorreu no primeiro intervalo: a formação florestal passou a 16,58% em 1990 e a 14,98% em 1995, e a partir de 2000 variou entre 13,0% e 14,1% da paisagem.

A silvicultura foi a principal mudança de uso da terra. Sua área cresceu cerca de 16 vezes, de 0,54% (807,65 ha) em 1985 para 8,66% (12.821,78 ha) em 2025, com a maior parte da expansão entre 2005 e 2015. A pastagem, classe matricial da paisagem, variou entre 55,8% e 65,2% ao longo da série, com pico em 1995 e redução para 56,5% em 2025.

Somadas, as formações florestal e savânica, que representam a vegetação nativa arbórea, ocupavam 31,2% da paisagem em 1985, 21,8% em 1990 e 19,2% em 1995. Desde então a proporção se manteve entre 19,0% e 20,9%, valor que se mantém em 2025 (20,5%).

// #figtable(
  caption: [Proporção (%) de cada classe de uso e cobertura do solo na paisagem de Pontinha em anos selecionados. Demais classes (água, mineração e lavouras) não são apresentadas.],
  columns: (auto, auto, auto, auto, auto, auto),
  headers: ([*Classe*], [*1985*], [*1995*], [*2005*], [*2015*], [*2025*]),
  [Formação florestal], [22,79], [14,98], [13,49], [13,85], [13,72],
  [Formação savânica], [8,39], [4,21], [6,00], [6,46], [6,80],
  [Formação campestre], [8,95], [8,93], [9,55], [8,82], [7,64],
  [Silvicultura], [0,54], [3,03], [3,76], [7,98], [8,66],
  [Pastagem], [55,84], [65,23], [62,96], [57,91], [56,48],
  [Área urbanizada], [2,42], [2,22], [1,92], [1,97], [2,20],
) <tab-composicao>

#figure(image("images/results/LULC_analysis.png"), caption: [Evolução da composição da paisagem de Pontinha (1985–2025), em proporção da área total (%).]) <LULC-analysis>

#nota([
  A transição 1985–1990 é a maior do período: formação florestal −27%, formação savânica −37%, pastagem +13%. Antes de submeter, verificar essa transição nos mapas anuais da Coleção 11 do MapBiomas, para descartar uma descontinuidade de classificação nos primeiros anos da série. Todas as tendências calculadas sobre 1985–2025 herdam esse intervalo.
])

== Dinâmica da floresta
A perda florestal foi maior no início da série. Ela diminuiu de 109,4 km² no intervalo 1985–1990 (32% dos 337,5 km² de floresta existentes em 1985) para 12,1 km² no intervalo 2020–2025, enquanto o ganho florestal variou entre 11,7 e 28,4 km² por intervalo (@forest-dinamics). A floresta persistente, presente desde 1985, reduziu-se continuamente de 92,9% da cobertura florestal em 1990 para 58,7% em 2025, e a floresta em regeneração, que resulta de ganhos posteriores a 1985, passou de 7,1% para 41,3%, ou 84 km² em 2025.

Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).

A perda passou a atingir cada vez mais a floresta em regeneração. A fração da perda que incidiu sobre floresta em regeneração foi nula em 1990, quando toda a floresta era persistente por definição, e aumentou continuamente para 31% em 2000, 54% em 2010 e 73% em 2025. Essa inversão acompanha o aumento da participação da floresta em regeneração no estoque florestal, e portanto não indica, por si só, que a floresta regenerada seja suprimida preferencialmente. Para isso, seria necessário comparar a taxa de perda de cada categoria em relação à sua área disponível no início do intervalo. Em 2025, por exemplo, a perda foi de 3,2 km² em 119 km² de floresta persistente (2,6%, considerando a área persistente de 2020) e de 8,9 km² em 81 km² de floresta em regeneração (10,9%).

#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>

#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>

#nota([
  *Valores acima recalculados em `R/main/output/diagnostico/dinamica_corrigida.csv`; a @forest-dinamics ainda mostra a versão antiga e deve ser regerada.* Dois erros nos scripts: (1) a área é obtida como nº de pixels × 0,0009 km², mas o raster está em lon/lat e a célula real tem 845 m² (confirmado com `cellSize`, razão 1,0650 em todos os anos); (2) `regenerating_loss` usa apenas o ganho do intervalo anterior (`gain_prev`), e não toda a floresta não persistente, de modo que a perda de floresta regenerada em intervalos mais antigos some do cálculo (a partir de 2000, 4 a 9 mil pixels de perda ficam sem atribuição). Além disso, o painel inferior direito soma `persistente + ganho` como floresta total, o que omite a floresta regenerada em intervalos anteriores. Texto original da nota, mantido para referência: Os balanços da @forest-dinamics fecham internamente (estável + perda = floresta em $t_(n-1)$; estável + ganho = floresta em $t_n$), mas as áreas ficam ≈ 6,5% acima das da @LULC-analysis (p. ex., floresta em 1990: 242,97 + 18,5 = 261,5 km² contra 245,5 km² nas métricas). A causa provável é que o script de dinâmica converte pixels em área multiplicando por 900 m² (pixel nominal de 30 m), enquanto as métricas de paisagem usam o raster reprojetado para EPSG:31983 (pixel ≈ 28,8 m; área mínima de mancha de 0,0831 ha). Em Pontinha, a ≈ 19° S, o pixel de 30 m em graus tem ≈ 845 m², o que reproduz a razão de 1,065 (hipótese a confirmar). Recalcular a dinâmica sobre os rasters projetados (`terra::cellSize` ou `expanse`) e atualizar os valores em km² do texto e da figura. As proporções (%) não são afetadas.
])

== Estrutura das manchas florestais
O número de manchas florestais aumentou levemente, de 2.438 em 1985 para 2.510 em 2025. Já a distribuição de tamanho mudou de forma marcante. As manchas com mais de 400 ha passaram de 11 para 4, e a sua participação na área florestal caiu de 41,6% para 11,2% (@patches). A maior mancha florestal reduziu-se de 3.436 ha (1985) para 785 ha (2025), e a área ocupada pelas manchas acima de 400 ha caiu de cerca de 14.040 ha para cerca de 2.270 ha.

Em paralelo, a área florestal se deslocou para classes de menor tamanho. As manchas menores que 10 ha, que correspondem a 86–87% de todas as manchas em todos os anos, passaram de 12,6% para 21,5% da área florestal, enquanto as classes de 10–60 ha e 60–180 ha ganharam participação. Essa redistribuição indica fragmentação das manchas grandes, e não apenas perda de área.

// #figtable(
//   caption: [Número de manchas e proporção da área florestal por classe de tamanho, em 1985, 2010 e 2025.],
//   columns: (auto, auto, auto, auto, auto, auto),
//   headers: ([*Classe de área*], [*Manchas 1985*], [*Manchas 2025*], [*Área 1985 (%)*], [*Área 2010 (%)*], [*Área 2025 (%)*]),
//   [< 10 ha], [2.119], [2.170], [12,6], [22,2], [21,5],
//   [10–60 ha], [243], [277], [17,0], [31,1], [31,4],
//   [60–180 ha], [43], [47], [11,8], [25,0], [22,8],
//   [180–400 ha], [22], [12], [17,0], [11,5], [13,2],
//   [> 400 ha], [11], [4], [41,6], [10,2], [11,2]
// ) <tab-manchas>

#figure(image("images/results/patches.png"), caption: [Número de manchas florestais por classe de área (a, b) e proporção da área florestal ocupada por cada classe (c), 1985–2025. O painel b amplia as classes de maior área.]) <patches>

Quanto à forma, as manchas maiores são também mais recortadas. O índice de forma médio foi de cerca de 1,6 nas manchas menores que 10 ha, e de 6,4 a 8,1 nas manchas maiores que 400 ha. A forma ponderada pela área das manchas florestais caiu de 5,5 para 3,4, o que indica que os remanescentes grandes e complexos foram substituídos por manchas mais simples.

O isolamento das manchas menores (< 10 ha) aumentou entre 1985 e 2000. A distância média ao vizinho mais próximo passou de 141 m para 173 m em 2000 e recuou para 160 m em 2025. A proporção de manchas com vizinho a até 200 m caiu de 80,7% (1985) para 71,2% (2000) e recuperou-se parcialmente para 75,7% (2025), sem retornar ao nível inicial. Já a agregação da floresta diminuiu de forma contínua: o índice de agregação (AI) caiu de 88,1% para 83,8%, e o índice de aglutinação (CLUMPY) de 0,846 para 0,813. Com apenas nove datas, essas tendências são apenas descritivas (correlação de Spearman ρ = −0,98 e −1,00).

#nota([
  As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo. Além disso, os limites de classe de tamanho usados aqui (\<10, 10–60, 60–180, 180–400 e \>400 ha) diferem dos adotados no relatório de análise (10–50, 50–100 e 100–400 ha); os valores de forma e de ENN por classe devem ser recalculados com os limites finais.
])

== Padrões nas demais classes e na paisagem
Outras classes mostraram trajetórias próprias. A formação campestre perdeu manchas de forma acentuada (de 1.631 para 518 manchas ao longo da série), enquanto a área média de cada mancha aumentou de 8 para 25 ha em 2015, o que sugere consolidação, e não fragmentação. A silvicultura passou de 55 para 296 manchas, com formas cada vez mais compactas (AI de 88,9% para 94,4%). A formação savânica apresentou aumento de AI após 1995 (de 78,3% para 81,1%), mas sem tendência estatisticamente significativa (p > 0,3).

Na escala da paisagem, o número total de manchas caiu de 7.020 em 1985 para 5.714 em 1995 e voltou a subir para 6.434 em 2025 (+12,6% desde 1995). A agregação da paisagem aumentou entre 1995 e 2005 (AI de 89,8% para 92,0%) e voltou a cair para 90,9% em 2025, indicando que a matriz se tornou novamente mais fragmentada após 2005.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


## Assistant

<thinking>
I'm checking the 2020–2025 loss rate: persistent forest at the start of the interval is 122.35 km², so the 3.23 km² loss works out to about 2.6%. I also notice I wrote 119 km² in the text, which is the 2025 figure, so that needs fixing. Next I'm looking at the regeneration numbers.

Regeneration at 2020 comes out to 10.9% loss on 81.11 km², and the 2025 regeneration figure of 83.97 km² checks out too. The "119" I wrote needs to become "122" to match the 2020 persistent forest base.


</thinking>

Um número no texto está inconsistente: usei 119 km² (persistente em 2025) onde o início do intervalo pede 122 km² (2020). Corrijo.

**Tool Call: dissertação/chapters/3.results.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/3.results.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ": *

// acurácia não é tão bom, melhor intersection reunion, f1 score, precision

= Resultados
== Composição da paisagem e mudança no uso e cobertura do solo
A paisagem de estudo, com 148.091 ha, passou por uma reorganização expressiva entre 1985 e 2025 (@LULC-analysis). A cobertura de formação florestal declinou de 22,79% (33.746,22 ha) para 13,72% (20.317,61 ha), uma redução de 39,8%. Quase toda a queda ocorreu no primeiro intervalo: a formação florestal passou a 16,58% em 1990 e a 14,98% em 1995, e a partir de 2000 variou entre 13,0% e 14,1% da paisagem.

A silvicultura foi a principal mudança de uso da terra. Sua área cresceu cerca de 16 vezes, de 0,54% (807,65 ha) em 1985 para 8,66% (12.821,78 ha) em 2025, com a maior parte da expansão entre 2005 e 2015. A pastagem, classe matricial da paisagem, variou entre 55,8% e 65,2% ao longo da série, com pico em 1995 e redução para 56,5% em 2025.

Somadas, as formações florestal e savânica, que representam a vegetação nativa arbórea, ocupavam 31,2% da paisagem em 1985, 21,8% em 1990 e 19,2% em 1995. Desde então a proporção se manteve entre 19,0% e 20,9%, valor que se mantém em 2025 (20,5%).

// #figtable(
  caption: [Proporção (%) de cada classe de uso e cobertura do solo na paisagem de Pontinha em anos selecionados. Demais classes (água, mineração e lavouras) não são apresentadas.],
  columns: (auto, auto, auto, auto, auto, auto),
  headers: ([*Classe*], [*1985*], [*1995*], [*2005*], [*2015*], [*2025*]),
  [Formação florestal], [22,79], [14,98], [13,49], [13,85], [13,72],
  [Formação savânica], [8,39], [4,21], [6,00], [6,46], [6,80],
  [Formação campestre], [8,95], [8,93], [9,55], [8,82], [7,64],
  [Silvicultura], [0,54], [3,03], [3,76], [7,98], [8,66],
  [Pastagem], [55,84], [65,23], [62,96], [57,91], [56,48],
  [Área urbanizada], [2,42], [2,22], [1,92], [1,97], [2,20],
) <tab-composicao>

#figure(image("images/results/LULC_analysis.png"), caption: [Evolução da composição da paisagem de Pontinha (1985–2025), em proporção da área total (%).]) <LULC-analysis>

#nota([
  A transição 1985–1990 é a maior do período: formação florestal −27%, formação savânica −37%, pastagem +13%. Antes de submeter, verificar essa transição nos mapas anuais da Coleção 11 do MapBiomas, para descartar uma descontinuidade de classificação nos primeiros anos da série. Todas as tendências calculadas sobre 1985–2025 herdam esse intervalo.
])

== Dinâmica da floresta
A perda florestal foi maior no início da série. Ela diminuiu de 109,4 km² no intervalo 1985–1990 (32% dos 337,5 km² de floresta existentes em 1985) para 12,1 km² no intervalo 2020–2025, enquanto o ganho florestal variou entre 11,7 e 28,4 km² por intervalo (@forest-dinamics). A floresta persistente, presente desde 1985, reduziu-se continuamente de 92,9% da cobertura florestal em 1990 para 58,7% em 2025, e a floresta em regeneração, que resulta de ganhos posteriores a 1985, passou de 7,1% para 41,3%, ou 84 km² em 2025.

Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).

A perda passou a atingir cada vez mais a floresta em regeneração. A fração da perda que incidiu sobre floresta em regeneração foi nula em 1990, quando toda a floresta era persistente por definição, e aumentou continuamente para 31% em 2000, 54% em 2010 e 73% em 2025. Essa inversão acompanha o aumento da participação da floresta em regeneração no estoque florestal, e portanto não indica, por si só, que a floresta regenerada seja suprimida preferencialmente. Para isso, seria necessário comparar a taxa de perda de cada categoria em relação à sua área disponível no início do intervalo. Por exemplo, no intervalo 2020–2025, a perda foi de 3,2 km² sobre 122 km² de floresta persistente (2,6%) e de 8,9 km² sobre 81 km² de floresta em regeneração (10,9%), uma taxa cerca de quatro vezes maior.

#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>

#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>

#nota([
  *Valores acima recalculados em `R/main/output/diagnostico/dinamica_corrigida.csv`; a @forest-dinamics ainda mostra a versão antiga e deve ser regerada.* Dois erros nos scripts: (1) a área é obtida como nº de pixels × 0,0009 km², mas o raster está em lon/lat e a célula real tem 845 m² (confirmado com `cellSize`, razão 1,0650 em todos os anos); (2) `regenerating_loss` usa apenas o ganho do intervalo anterior (`gain_prev`), e não toda a floresta não persistente, de modo que a perda de floresta regenerada em intervalos mais antigos some do cálculo (a partir de 2000, 4 a 9 mil pixels de perda ficam sem atribuição). Além disso, o painel inferior direito soma `persistente + ganho` como floresta total, o que omite a floresta regenerada em intervalos anteriores. Texto original da nota, mantido para referência: Os balanços da @forest-dinamics fecham internamente (estável + perda = floresta em $t_(n-1)$; estável + ganho = floresta em $t_n$), mas as áreas ficam ≈ 6,5% acima das da @LULC-analysis (p. ex., floresta em 1990: 242,97 + 18,5 = 261,5 km² contra 245,5 km² nas métricas). A causa provável é que o script de dinâmica converte pixels em área multiplicando por 900 m² (pixel nominal de 30 m), enquanto as métricas de paisagem usam o raster reprojetado para EPSG:31983 (pixel ≈ 28,8 m; área mínima de mancha de 0,0831 ha). Em Pontinha, a ≈ 19° S, o pixel de 30 m em graus tem ≈ 845 m², o que reproduz a razão de 1,065 (hipótese a confirmar). Recalcular a dinâmica sobre os rasters projetados (`terra::cellSize` ou `expanse`) e atualizar os valores em km² do texto e da figura. As proporções (%) não são afetadas.
])

== Estrutura das manchas florestais
O número de manchas florestais aumentou levemente, de 2.438 em 1985 para 2.510 em 2025. Já a distribuição de tamanho mudou de forma marcante. As manchas com mais de 400 ha passaram de 11 para 4, e a sua participação na área florestal caiu de 41,6% para 11,2% (@patches). A maior mancha florestal reduziu-se de 3.436 ha (1985) para 785 ha (2025), e a área ocupada pelas manchas acima de 400 ha caiu de cerca de 14.040 ha para cerca de 2.270 ha.

Em paralelo, a área florestal se deslocou para classes de menor tamanho. As manchas menores que 10 ha, que correspondem a 86–87% de todas as manchas em todos os anos, passaram de 12,6% para 21,5% da área florestal, enquanto as classes de 10–60 ha e 60–180 ha ganharam participação. Essa redistribuição indica fragmentação das manchas grandes, e não apenas perda de área.

// #figtable(
//   caption: [Número de manchas e proporção da área florestal por classe de tamanho, em 1985, 2010 e 2025.],
//   columns: (auto, auto, auto, auto, auto, auto),
//   headers: ([*Classe de área*], [*Manchas 1985*], [*Manchas 2025*], [*Área 1985 (%)*], [*Área 2010 (%)*], [*Área 2025 (%)*]),
//   [< 10 ha], [2.119], [2.170], [12,6], [22,2], [21,5],
//   [10–60 ha], [243], [277], [17,0], [31,1], [31,4],
//   [60–180 ha], [43], [47], [11,8], [25,0], [22,8],
//   [180–400 ha], [22], [12], [17,0], [11,5], [13,2],
//   [> 400 ha], [11], [4], [41,6], [10,2], [11,2]
// ) <tab-manchas>

#figure(image("images/results/patches.png"), caption: [Número de manchas florestais por classe de área (a, b) e proporção da área florestal ocupada por cada classe (c), 1985–2025. O painel b amplia as classes de maior área.]) <patches>

Quanto à forma, as manchas maiores são também mais recortadas. O índice de forma médio foi de cerca de 1,6 nas manchas menores que 10 ha, e de 6,4 a 8,1 nas manchas maiores que 400 ha. A forma ponderada pela área das manchas florestais caiu de 5,5 para 3,4, o que indica que os remanescentes grandes e complexos foram substituídos por manchas mais simples.

O isolamento das manchas menores (< 10 ha) aumentou entre 1985 e 2000. A distância média ao vizinho mais próximo passou de 141 m para 173 m em 2000 e recuou para 160 m em 2025. A proporção de manchas com vizinho a até 200 m caiu de 80,7% (1985) para 71,2% (2000) e recuperou-se parcialmente para 75,7% (2025), sem retornar ao nível inicial. Já a agregação da floresta diminuiu de forma contínua: o índice de agregação (AI) caiu de 88,1% para 83,8%, e o índice de aglutinação (CLUMPY) de 0,846 para 0,813. Com apenas nove datas, essas tendências são apenas descritivas (correlação de Spearman ρ = −0,98 e −1,00).

#nota([
  As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo. Além disso, os limites de classe de tamanho usados aqui (\<10, 10–60, 60–180, 180–400 e \>400 ha) diferem dos adotados no relatório de análise (10–50, 50–100 e 100–400 ha); os valores de forma e de ENN por classe devem ser recalculados com os limites finais.
])

== Padrões nas demais classes e na paisagem
Outras classes mostraram trajetórias próprias. A formação campestre perdeu manchas de forma acentuada (de 1.631 para 518 manchas ao longo da série), enquanto a área média de cada mancha aumentou de 8 para 25 ha em 2015, o que sugere consolidação, e não fragmentação. A silvicultura passou de 55 para 296 manchas, com formas cada vez mais compactas (AI de 88,9% para 94,4%). A formação savânica apresentou aumento de AI após 1995 (de 78,3% para 81,1%), mas sem tendência estatisticamente significativa (p > 0,3).

Na escala da paisagem, o número total de manchas caiu de 7.020 em 1985 para 5.714 em 1995 e voltou a subir para 6.434 em 2025 (+12,6% desde 1995). A agregação da paisagem aumentou entre 1995 e 2005 (AI de 89,8% para 92,0%) e voltou a cair para 90,9% em 2025, indicando que a matriz se tornou novamente mais fragmentada após 2005.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


**Tool Call: Search files for regex `84% a 93%|cerca de 50%`**
Status: Completed

Found 1 matches:

## Matches in 9. Trabalho final/dissertação/chapters/4.discussion.typ

### = Discussão › == Regeneração, rejuvenescimento e o que as métricas não medem › L14-19
```
== Regeneração, rejuvenescimento e o que as métricas não medem
A floresta persistente respondeu por 84% a 93% da cobertura florestal em cada ano, o que indica que a maior parte da floresta existente é antiga em relação à série (e, mais precisamente, que não foi suprimida desde 1985). Porém, a fração da perda que atinge floresta em regeneração aumentou para cerca de 50% nos dois últimos intervalos. Isso sugere que parte da floresta regenerada está sendo suprimida novamente, com ciclos curtos de supressão e rebrota. Como os volumes absolutos de perda nesses intervalos são pequenos (12 a 15 km²), essa interpretação deve ser tratada como hipótese. Além disso, a metodologia de dinâmica não identifica o estágio sucessional efetivo dos remanescentes, pois depende apenas da presença ou ausência de floresta em cada data. A distinção entre floresta persistente e em regeneração não equivale a floresta madura e secundária, e não substitui dados de estrutura da vegetação ou de biomassa.

O ganho florestal observado após 2010 ocorreu principalmente em novas manchas pequenas, e não pela consolidação de manchas existentes: o número de manchas aumentou, a agregação não se recuperou e a área média das manchas permaneceu em torno de 8 ha. Do ponto de vista funcional, a recuperação de área, portanto, não restabelece as condições de núcleo e de conectividade perdidas com as grandes manchas.

== Implicações para a conectividade e para os polinizadores do pequi
```


**Tool Call: dissertação/chapters/4.discussion.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/4.discussion.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *

= Discussão

== Estabilidade aparente e reorganização estrutural
O principal resultado deste estudo é que a trajetória da cobertura de vegetação nativa arbórea em Pontinha não pode ser resumida por sua área. A soma de formações florestal e savânica manteve-se entre 19,0% e 20,9% da paisagem de 1995 a 2025, mas, no mesmo período, a floresta perdeu a maior parte de suas grandes manchas, o número de manchas aumentou e a agregação diminuiu continuamente (AI de 88,1% para 83,8%). Esse padrão é compatível com a proposição de #prose(<morales2026>) de que a estabilidade da cobertura pode ocultar reorganização estrutural e funcional da paisagem, e reforça que métricas de composição isoladas são insuficientes para inferir a capacidade de suporte dos remanescentes @lausch2015.

Há, no entanto, diferenças de direção em relação ao estudo de referência, que não devem ser ignoradas. Enquanto #prose(<morales2026>) descrevem aumento da agregação e recuperação das manchas acima de 400 ha em um ecótono Mata Atlântica–Cerrado, em Pontinha as manchas acima de 400 ha continuaram a diminuir em participação (de 41,6% para 11,2% da área florestal) e a agregação não se recuperou. Duas razões metodológicas, ainda não testadas, podem contribuir: (i) aqui, floresta e savana foram analisadas como classes separadas, o que divide manchas contíguas e reduz a área e o recorte das maiores; e (ii) a reclassificação das classes e a extensão da paisagem diferem das do estudo de referência. Antes de atribuir a diferença a processos ecológicos, é necessário repetir a análise de manchas com as formações florestal e savânica fundidas.

== Uma perda concentrada no início da série
A maior parte da perda florestal e da fragmentação das grandes manchas ocorreu entre 1985 e 1995. Isso tem duas leituras possíveis. A primeira é que reflete conversão real, com expansão da pastagem (principal destino da floresta perdida em todos os intervalos) e, em seguida, da silvicultura, que ganhou peso como destino da perda entre 1995 e 2015. A segunda é que parte da mudança em 1985–1990 é artefato de classificação nos primeiros anos da série, nos quais há menos imagens de qualidade disponíveis e a acurácia do mapeamento é menor @souza2020. O intervalo 1985–1990 é o que mais influencia as tendências de longo prazo (por exemplo, correlação de Spearman entre NP e tempo de +0,73 em 1985–2025, mas +0,98 em 1990–2025). Neste trabalho, os resultados da primeira transição foram mantidos, mas as tendências devem ser interpretadas com essa ressalva, e a análise de sensibilidade iniciando em 1990 é um passo necessário.

== Regeneração, rejuvenescimento e o que as métricas não medem
A floresta persistente, que não foi suprimida desde 1985, ainda responde por 59% da cobertura florestal em 2025, mas essa fração caiu continuamente desde 1990 (93%), de modo que cerca de 41% da floresta atual (84 km²) é resultado de ganhos posteriores. A fração da perda que atinge floresta em regeneração chegou a 73% no último intervalo, e a taxa de perda sobre a área disponível foi cerca de quatro vezes maior na floresta em regeneração (10,9%) do que na persistente (2,6%). Isso sugere que a floresta regenerada é suprimida preferencialmente, com ciclos curtos de supressão e rebrota, o que seria compatível com o uso da terra por pousio ou corte raso de vegetação secundária. Como os volumes absolutos de perda nos últimos intervalos são pequenos (12 a 14 km²) e a classificação de 30 m pode gerar ganhos e perdas espúrios em pixels de borda, essa interpretação deve ser tratada como hipótese. Além disso, a metodologia de dinâmica não identifica o estágio sucessional efetivo dos remanescentes, pois depende apenas da presença ou ausência de floresta em cada data. A distinção entre floresta persistente e em regeneração não equivale a floresta madura e secundária, e não substitui dados de estrutura da vegetação ou de biomassa.

O ganho florestal observado após 2010 ocorreu principalmente em novas manchas pequenas, e não pela consolidação de manchas existentes: o número de manchas aumentou, a agregação não se recuperou e a área média das manchas permaneceu em torno de 8 ha. Do ponto de vista funcional, a recuperação de área, portanto, não restabelece as condições de núcleo e de conectividade perdidas com as grandes manchas.

== Implicações para a conectividade e para os polinizadores do pequi
As classes de tamanho de mancha adotadas foram definidas com base na capacidade de suporte para morcegos. Os resultados indicam que a paisagem hoje depende de uma rede de manchas pequenas (86–87% das manchas têm menos de 10 ha) e de poucas manchas grandes (quatro acima de 400 ha). O isolamento das manchas pequenas aumentou até 2000 e se reduziu parcialmente depois, mas a distância média ao vizinho mais próximo (160 m em 2025) e a proporção de manchas a até 200 m de outra (75,7%) permanecem piores do que em 1985. Estudos sobre morcegos glossofagíneos em savanas neotropicais indicam deslocamentos noturnos capazes de atravessar matrizes abertas @aguiar2014, o que sugere que distâncias dessa ordem não são necessariamente barreiras, mas as respostas dos morcegos à modificação do habitat variam entre espécies @deoliveira2017. Além disso, a polinização do pequi por morcegos está associada a dispersão curta de pólen e alta autopolinização @collevatti2010, e a estrutura da paisagem afeta sua diversidade genética @amaral2018. Isso torna a manutenção de manchas e de seu entorno relevante para a cadeia produtiva do pequi. Essas relações, porém, não foram testadas aqui. A conectividade funcional será modelada em etapa posterior, e os resultados deste capítulo servem como linha de base estrutural para a escolha de limiares de dispersão e para a parametrização da resistência da matriz.

== Matriz, silvicultura e a escala da paisagem
A pastagem permaneceu como matriz dominante ao longo de toda a série, e o uso da terra que mais cresceu foi a silvicultura, cujas manchas são compactas e agregadas (AI de 88,9% para 94,4%). Do ponto de vista da permeabilidade da matriz @metzger2021, a substituição de parte da pastagem por silvicultura não é neutra, pois altera o contraste com os remanescentes nativos, e seu efeito sobre o movimento de polinizadores precisa ser avaliado separadamente. O fato de a silvicultura ter sido o segundo destino da floresta perdida entre 1990 e 2015 indica que a expansão da silvicultura ocorreu em parte à custa de vegetação nativa, e não apenas de pastagem.

== Limitações
- *Resolução e extensão.* A resolução de 30 m limita a detecção de manchas pequenas e de elementos lineares, como corredores de vegetação ripária, e a menor ENN possível (≈ 57,7 m) restringe a resolução das análises de isolamento.
- *Erros de classificação.* As variações de área em classes pequenas (lavouras perenes, mineração) e a redução da área urbana entre 1985 e 2005 sugerem ruído de classificação. As métricas de agregação dessas classes são instáveis e não foram interpretadas.
- *Escala de área.* As áreas da análise de dinâmica florestal e das métricas de paisagem foram calculadas com áreas de pixel diferentes (ver Resultados), e devem ser harmonizadas.
- *Regra de vizinhança.* A contagem de manchas e as métricas derivadas dependem da regra de conectividade (4 ou 8 vizinhos), cuja sensibilidade ainda não foi quantificada.
- *Série curta.* Com nove datas, as tendências monotônicas são descritivas, não inferenciais.
- *Escala de análise.* A paisagem analisada abrange os municípios de Paraopeba e Caetanópolis. Os resultados descrevem a paisagem regional e ainda não permitem comparar o território ocupado pela comunidade quilombola com o entorno. Essa comparação, central ao objetivo do projeto, depende de recortar as métricas por unidade de governança (@dearaujofonseca2025).

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


**Tool Call: dissertação/etc/formulas.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/etc/formulas.typ
```
// Índices RS
#let ndvi = $ "NDVI" &&= ("NIR" - "red") / ("NIR" + "red") $
#let ndwi = $ "NDWI" &&= ("green" - "NIR") / ("green" + "NIR") $
#let evi = $ "EVI" &&= 2.5 dot ("NIR" - "red") / ("NIR" + 6.0 dot "red" - 7.5 dot "blue" + 1.0) $
#let savi = $ "SAVI" &&= 1.5 dot ("NIR" - "red") / ("NIR" + "red" + 0.5) $

// Análise da Dinâmica Florestal
#let event_stable = $ "Estável"_n = "Estável"_(n-1) dot "Floresta"_n $
#let event_gain = $ "Ganho"_n = "Floresta"_n - "Floresta"_(n-1) $
#let event_loss = $ "Perda"_n = "Floresta"_(n-1) - "Floresta"_n $
#let persistent_loss = $ "Perda persistente"_n = "Perda"_n dot "Estável"_(n-1) $
#let regenerating_loss = $ "Perda regeneração"_n = "Perda"_n dot (1 - "Persistente"_(n-1)) $

```


**Tool Call: typst compile main.typ /tmp/out.pdf 2>&1 | head -20**
Status: Completed

Command executed successfully.

## Assistant

<thinking>
I'm noting that the Methods text has no persistent forest equation, so I'd be adding one: Persistente_n = Persistente_{n-1} · Floresta_n. I'll mention it briefly in the summary and leave the fix to the scripts as a proposal.


</thinking>

Encontrei dois erros de código nos scripts de dinâmica florestal, e um deles mudou os resultados. Rodei os dois contra os rasters, e o texto do Typst já usa os valores corrigidos. Não alterei nenhum dos seus scripts `.r`, e a figura `forest_dynamics.png` ainda está na versão antiga.

## Erro 1: área inflada em 6,5%

- O raster está em lon/lat (EPSG:4326, pixel de 0,000269°).
- Em `forest_dynamics.r` e `forest_transitions.r`, `pixel_area_km2 <- 0.0009` assume um pixel de 900 m².
- Com `cellSize`, a célula real mede 845 m², e a razão é 1,0650 em todos os anos.
- Depois da correção, a floresta de 1990 dá 245,50 km², igual às métricas de paisagem (16,58% × 148.091 ha).
- A contagem de pixels do binário é idêntica à classe 1 do raster reclassificado, então a diferença é só de área.
- As proporções em % não mudam.
- Os km² de `forest_transitions_analysis.png` também estão inflados pelo mesmo fator.

## Erro 2: perda em floresta regenerada subestimada

Em `forest_dynamics.r`:

```r
regenerating_loss <- loss_current * gain_prev
```

- `gain_prev` é só o ganho do intervalo anterior. Floresta que regenerou antes e ainda não é persistente fica fora do cálculo.
- Pixels de perda sem classificação (perda total menos persistente menos regenerante):

| Intervalo | 1995 | 2000 | 2005 | 2010 | 2015 | 2020 | 2025 |
|---|---|---|---|---|---|---|---|
| Pixels sem atribuição | 0 | 3.971 | 7.174 | 8.752 | 5.200 | 5.425 | 6.569 |

- Os percentuais são calculados sobre `persistente + regenerante`, e não sobre a perda total. O resultado fica enviesado.
- O texto que eu tinha escrito (56,3% em 2020 e 50,6% em 2025) estava errado. Os valores corretos:

| Ano | 2000 | 2010 | 2020 | 2025 |
|---|---|---|---|---|
| % da perda em floresta em regeneração | 31 | 54 | 70 | 73 |

- A correção é `loss * (1 - persistent_prev)`. Atualizei também a fórmula em `etc/formulas.typ`, que repetia o erro.

## Erro 3: painel inferior direito do gráfico

Em `plot_fig4.r`, o painel inferior direito (p3) calcula `Total_Forest = Persistent_km2 + Gain_km2`. O total correto é `Stable + Gain`. A soma atual omite a floresta regenerada de intervalos anteriores. Por exemplo, em 2025:

| | Figura antiga | Correto |
|---|---|---|
| Floresta persistente | 91% | 58,7% |
| Floresta em regeneração | 9% | 41,3% |

Os painéis p1 e p2 só herdam o fator de área.

## Valores corrigidos no texto

Os valores completos estão em `R/main/output/diagnostico/dinamica_corrigida.csv`.

- A perda de 1985–1990 passa de 116,5 para 109,4 km², ou 32% da floresta de 1985.
- Em 2020–2025, a taxa de perda por área disponível foi cerca de quatro vezes maior na floresta em regeneração (10,9%) do que na persistente (2,6%). Reescrevi a Discussão com base nisso e com ressalva: são perdas pequenas, de 12 a 14 km², e o pixel de 30 m pode gerar mudanças espúrias nas bordas.

## Observações

- O `Rscript` normal travou por causa do `renv` no `.Rprofile`. Usei `--vanilla`.
- Os diagnósticos ficaram em `R/main/output/diagnostico/`: `diagnostico_area.R`, `diagnostico_dinamica.R` e o CSV.
- O Typst compila sem erros.

Quer que eu aplique as correções em `forest_dynamics.r`, `forest_transitions.r` e `plot_fig4.r` e regere as duas figuras? Isso substituiria os `.tif` de `data/raw/forest_dynamics/`, então prefiro sua confirmação antes.

## User

[@Untitled (3848:3848)](zed:///agent/untitled-buffer#L3848:3848) Floresta persistente, como definido no artigo original da metodologia, é apenas a floresta que estava presente em 1985. Verifique se isso se aplica para os meus scripts. Caso verificado que sim, aplique as correções nos scripts.

## Assistant

<thinking>
I'm checking the scripts: persistent_prev starts as the 1985 forest and gets multiplied by current forest each year, so persistent is forest present continuously since 1985, which fits the definition. I'm also weighing whether the original paper meant persistent as the 1985 forest that is still standing, with regenerating as the remainder.

I'm now weighing the strict reading, where persistent means forest continuously present since 1985, against a looser one where it just means forest that existed in 1985. A pixel lost and later regrown would count as persistent under the loose reading, which seems unlikely given the paper's wording. I also want to check the paper's definition directly if I can extract its text.


</thinking>

Vou conferir a definição no artigo (`Morales e Valente - 2026`) antes de comparar com os scripts.

**Tool Call: pdftotext -layout "Morales e Valente - 2026 - Apparent Forest‐Cover Stability Conceals Structural and Functional Landscape Reorganization in a Hum.pdf" /tmp/morales.txt && grep -n -i -E "persistent|regenerat|stable|gain|loss" /tmp/morales.txt | head -60**
Status: Completed

```
34:  Methods: Land-­use and land-­cover (LULC) maps from 1986 to 2021 were analysed to quantify forest persistence, loss and
35:  regeneration dynamics. Forest-­cover transitions were integrated with structural landscape metrics describing patch area, shape
41:  relatively stable at approximately 20% of the basin area. However, persistent forests declined by 28% relative to 1991, while regen-
43:  rejuvenation. Structural metrics revealed persistent fragmentation dominated by small patches, accompanied by gradual reduc-
46:  Main Conclusions: Apparently stable forest-­cover percentages may conceal substantial internal landscape reorganization pro-
47:  cesses driven by simultaneous forest loss and regeneration. In human-­modified tropical landscapes, relatively subtle changes
70:tat loss and biodiversity erosion, primarily driven by agricultural   biological groups, including plants, birds and understory fauna,
94:et al. 2021). Beyond habitat loss, human activities alter forest      cover turnover influences habitat structure and functional
98:itat patches (Martinez Pardo et al. 2023). As land use intensity      tween 1986 and 2021, with emphasis on persistent and re-
112:loss, regeneration, fragmentation and aggregation occur               2   |   Material and Methods
117:processes of persistent forest loss and secondary forest regener-     namics, forest-­cover transition analysis, structural patch met-
122:suggesting that forest rejuvenation driven by land-­use dynamics      sify forest-­cover dynamics into stability, loss and gain events.
172:analyses of fragmentation, regeneration, agricultural expan-             domains, the five-­year interval provides an efficient and meth-
180:and persistent land-­use transitions at regional scales, particularly    sified into nine classes, as shown in Figure 2, where classes
202:changes in the percentages of landscape coverage.                      tion of the loss, gain and stable forest, the proportion of deforesta-
203:                                                                       tion in persistent and regenerating forests, and the proportion of
204:                                                                       persistent and regenerating forests in the total forest cover.
222:  a. Stable Forest: an event where there is the presence of forest
225:  b. Forest Gain: an event where there is absence of forest in tn-­1   and classified into five predefined size classes following the offi-
228:  c. Forest Loss: an event where there is forest presence in tn-­1
240:longing to each event (stable, gain, and loss), in each target year.
242:                    Stablen = Stablen−1 × Forestn                (1)   patches in the spatiotemporal context constitute simple and
244:                     Gainn = Forestn − Forestn−1                 (2)   tion of patches in the context of landscape ecology (Frazier and
246:                     Lossn = Forestn−1 − Forestn                 (3)
248:We assumed 1986 to have 100% stable forest cover given the im-         understanding of the forest cover dynamics in the basin, the size
249:possibility of verifying the remaining, gained and lost patches,       and quantity of patches, and their changes over the years that
252:referred to as Persistent Forest, while the patches resulting from     indicative of elongated patches with greater density of edges,
253:forest gain are referred to as Regenerating Forest.                    making it more subject to their effects (Lausch et al. 2015) and
260:Consequently, the term Persistent Forest was adopted. Similarly,       2.4   |   Habitat Patches Functional Dynamics
261:forests considered regenerating in 1991 may have progressed to
264:tions, these patches were classified as Regenerating Forest.           based landscape ecology approach developed by Saura and
267:we identified whether forest loss occurred in persistent or regen-     et al. 2017), providing a robust framework to assess the func-
272:                 Persistent lossn = Lossn × Stablen−1            (4)   reachable from each other (interconnected), given a set of n hab-
274:               Regenerating lossn = Lossn × Gainn−1              (5)   Pascual-­Hortal 2007).
389:or clusters, by maximizing the relative density of connections        cover remained relatively stable in terms of overall coverage,
392:                                                                      slightly, with gains of 24.02 km2 and 23.87 km2 in 2016 and 2021,
399:connected and may function as spatially integrated units of           stantial temporal variation in forest stability, loss and gain
402:Clustering for each connectivity graph used the same distance-­       in the entire series. During the same period, forest gain also in-
408:identifying areas of concentrated functional connectivity (Foltête    the area of persistent forest loss exceeded the loss of regenerating
415:forest. Consequently, the proportional contribution of persistent           gradually declined from 19.7% in 1986 to 16.6% in 2021. In
417:series, whereas regenerating forests progressively increased. By            trend, decreasing between 1986 and 2006 and then increas-
418:2021, persistent forests had declined by 28% relative to 1991,              ing to 33.5% of total forest cover by 2021. Intermediate-­sized
419:while regenerating forests accounted for approximately 35% of               classes (10–50 ha and 50–100 ha) remained relatively stable in
437:remained relatively stable over time, the proportional con-                 for smaller classes gradually decreased across the historical
461:tively stable numbers of habitat patches, but gradual changes in            at both original and log-­transformed scales are provided in the
464:number of links remained stable for most of the period, fluc-
524:series (2021). The figure presents the interpolated PC surface,       cesses, including simultaneous forest loss and regeneration,
528:                                                                      The increasing contribution of regenerating forests raises im-
533:across the landscape, while node and link contributions high-         from those of persistent forests, particularly regarding biodiver-
536:internal cohesion, revealing sectors where connectivity patterns      Persistent forests therefore remain essential not only for pre-
538:                                                                      and supporting regeneration processes across the landscape.
542:4.1   |   LULC Dynamics and Forest Turnover                           biodiversity responses associated with historical habitat loss and
543:                                                                      isolation. Under such conditions, recolonization of regenerating
545:revealed progressive land use intensification between 1986 and        ing persistent forest remnants (Watts and Hughes 2024).
553:mations, total forest cover remained relatively stable through-       forest cover, whereas a substantial proportion of the remaining
558:the spatiotemporal analyses revealed persistent dynamics of
559:simultaneous forest loss and regeneration. Forest loss occurred       At the same time, the temporal dynamics of patch structure
560:disproportionately within persistent forest patches, while regen-     indicate that fragmentation and aggregation processes have
562:forest cover, representing approximately 35% of the remaining         roring the broader balance between forest loss and regeneration
565:are gradually replaced by younger regenerating stands.                natural regeneration or active restoration. The reduction in the
```

**Tool Call: sed -n 215,280p /tmp/morales.txt; sed -n 405,425p /tmp/morales.txt**
Status: Completed

Command "sed -n 215,280p /tmp/morales.txt; sed -n 405,425p /tmp/morales.txt" failed with exit code 2.

```
sed: não foi possível ler /tmp/morales.txt: Arquivo ou diretório inexistente
sed: não foi possível ler /tmp/morales.txt: Arquivo ou diretório inexistente
```

## Assistant

`/tmp` é apagado entre chamadas. Extraio e leio na mesma chamada.

**Tool Call: pdftotext -layout "Morales e Valente - 2026 - Apparent Forest‐Cover Stability Conceals Structural and Functional Landscape Reorganization in a Hum.pdf" /tmp/m.txt && sed -n 215,276p /tmp/m.txt && echo ------- && sed -n 405,425p /tmp/m.txt**
Status: Completed

```
tifying the events that occurred in a given habitat patch in each
                                                                       dex—Shape) and their proximity, by the Euclidean distance to
target year, with the following possible events, given the year (tn)
                                                                       the nearest neighbour (ENN). These metrics were calculated in
and the year immediately preceding it (tn-­1):
                                                                       batches in the Fragstats v4.2.681 (McGarigal et al. 2023) soft-
                                                                       ware, as described in Kupfer (2012).
  a. Stable Forest: an event where there is the presence of forest
     in tn-­1 and in tn.
                                                                       For Area, Shape and ENN, habitat patches were grouped by year
  b. Forest Gain: an event where there is absence of forest in tn-­1   and classified into five predefined size classes following the offi-
     and presence of forest in tn.                                     cial thresholds adopted by the São Paulo State Forest Inventory
                                                                       (Nalon et al. 2022). These classes (< 10 ha, 10–50 ha, 50–100 ha,
  c. Forest Loss: an event where there is forest presence in tn-­1
                                                                       100–400 ha and > 400 ha) represent a gradient from very small
     and absence in tn.
                                                                       to very large forest fragments within the regional context. For
                                                                       each year and size class, we calculated descriptive statistics,
Therefore, we first produced binary rasters of forest cover
                                                                       including the total number of patches, minimum, maximum,
(1 = forest, 0 = no forest) based on the LULC maps of each year.
                                                                       mean, median and standard deviation, enabling comparative
Subsequently, Equations (1–3) were used in the raster calculator
                                                                       analysis across temporal snapshots.
tool of the ArcGIS-­Pro v.3.4.2 software to obtain the patches be-
longing to each event (stable, gain, and loss), in each target year.
                                                                       The indexes selected for evaluating the structure of habitat
                    Stablen = Stablen−1 × Forestn                (1)   patches in the spatiotemporal context constitute simple and
                                                                       consolidated descriptors for evaluating the structural configura-
                     Gainn = Forestn − Forestn−1                 (2)   tion of patches in the context of landscape ecology (Frazier and
                                                                       Kedron 2017; Lausch et al. 2015).
                     Lossn = Forestn−1 − Forestn                 (3)
                                                                       With them, we seek to analyse fundamental components for the
We assumed 1986 to have 100% stable forest cover given the im-         understanding of the forest cover dynamics in the basin, the size
possibility of verifying the remaining, gained and lost patches,       and quantity of patches, and their changes over the years that
as it was the first year of the historical series. In this context,    can indicate structural richness, fragmentation and capacity to
the remaining forest cover of 1986 in each subsequent year is          shelter species (Lausch et al. 2015), the complexity of the shapes,
referred to as Persistent Forest, while the patches resulting from     indicative of elongated patches with greater density of edges,
forest gain are referred to as Regenerating Forest.                    making it more subject to their effects (Lausch et al. 2015) and
                                                                       the closest distance to the neighbouring patch (ENN), indicative
Although studies (Calaboni et al. 2018) and official forest in-        of the degree of isolation or proximity between habitat patches,
ventories (Nalon et al. 2022) indicate that a large proportion of      also indicative of fragmentation and with effects on forest con-
the remaining forest cover in 1986 consisted of advanced or pri-       nectivity (Frazier and Kedron 2017).
mary forests, the available data do not support the assumption
that all of these patches are indeed advanced or primary forests.
Consequently, the term Persistent Forest was adopted. Similarly,       2.4   |   Habitat Patches Functional Dynamics
forests considered regenerating in 1991 may have progressed to
more advanced successional stages and could now be considered          The functional dynamics of habitat patches were analysed using
advanced or even primary forests. However, due the data limita-        the Probability of Connectivity (PC) metric, a graph-­theory-­
tions, these patches were classified as Regenerating Forest.           based landscape ecology approach developed by Saura and
                                                                       Pascual-­Hortal (2007) that integrates habitat availability, inter-
Furthermore, to assess the pattern of deforestation in the basin,      patch dispersal probabilities and graph structures (Martensen
we identified whether forest loss occurred in persistent or regen-     et al. 2017), providing a robust framework to assess the func-
erating forests, which allowed us to identify the proportion of        tional connectivity of habitat patches in fragmented landscapes.
these two classes of forest cover annually. For this, also in the
raster calculator, the following equations were used:                  The PC is defined as the probability that two animals, randomly
                                                                       placed within the landscape, fall into habitat areas that are
                 Persistent lossn = Lossn × Stablen−1            (4)   reachable from each other (interconnected), given a set of n hab-
                                                                       itat patches and the connections (Pij) among them (Saura and
               Regenerating lossn = Lossn × Gainn−1              (5)   Pascual-­Hortal 2007).


-------
titioning. The resulting spatial clusters represent subnetworks in
which habitat patches are more strongly connected to each other       Analysis of forest categories indicated progressive changes in the
than to the rest of the landscape, providing a structural basis for   composition of total forest cover over time. In most target years,
identifying areas of concentrated functional connectivity (Foltête    the area of persistent forest loss exceeded the loss of regenerating

Journal of Biogeography, 2026                                                                                                       7 of 19

                                                                                                                                                      13652699, 2026, 6, Downloaded from https://onlinelibrary.wiley.com/doi/10.1111/jbi.70272 by Capes, Wiley Online Library on [20/10/2026]. See the Terms and Conditions (https://onlinelibrary.wiley.com/terms-and-conditions) on Wiley Online Library for rules of use; OA articles are governed by the applicable Creative Commons License
FIGURE 3    |    Annual land use and land cover classes proportion for the Sarapuí River Basin, Brazil (1986–2021).


forest. Consequently, the proportional contribution of persistent           gradually declined from 19.7% in 1986 to 16.6% in 2021. In
forests to total forest cover decreased throughout the historical           contrast, the largest patches (> 400 ha) followed a non-­linear
series, whereas regenerating forests progressively increased. By            trend, decreasing between 1986 and 2006 and then increas-
2021, persistent forests had declined by 28% relative to 1991,              ing to 33.5% of total forest cover by 2021. Intermediate-­sized
while regenerating forests accounted for approximately 35% of               classes (10–50 ha and 50–100 ha) remained relatively stable in
the total forest cover.                                                     both patch number and proportional area throughout the his-
                                                                            torical series.

3.3   |   Habitat Patches Structural Dynamics                               Shape complexity increased consistently with patch size (see
                                                                            Figure S1 in Supporting Information). Very small patches had
Throughout the historical series, forest patch structure was                low shape index values (mean approximately 1.5–1.6), whereas
```

## Assistant

<thinking>
I'm going through the paper's definitions now, and the cumulative stable-forest equation seems to match the "Persistent Forest" idea the user described.

I'm checking the paper's recursive stable-area formula against what the user's script does, and the regenerating-loss term only uses the previous interval's gain. That would match the paper's method, but it may not capture all regenerating forest, so I'm weighing whether the script's persistent calculation actually fits the user's definition.

I'm noticing that the script's epoch-based "Stable" for Plot 1 differs from the paper's cumulative Stable formula, though the paper's regenerating share seems to be total forest minus persistent forest, which would point to the fix I'd already flagged for the third plot.

I'm weighing whether the paper's literal regenerating-loss formula, which only counts the previous interval's gain, matches the user's "any forest not persistent" definition or leaves part of the loss unaccounted for. The user already asked me to apply the corrections if verified, so I'm checking whether my fix to the regenerating loss holds up against the paper's Equation 5.

I'm settling on the fix: the persistent forest is only what remains of the 1985 forest, and regenerating forest is everything else that's still standing. That makes the regenerating loss equal to the total loss minus the persistent loss, which departs from the paper's Equation 5 as written, so I'll note that deviation.

I'm now checking the persistent-forest definition against the script: a 1985 pixel that is lost and later regained should count as regenerating, not persistent, and the paper's wording about remaining cover in each year supports that reading. I'm also comparing Plot 1's epoch-to-epoch stable forest with the paper's cumulative formula, since the figure's stable-plus-loss and stable-plus-gain totals only reconcile in the epoch version.

I'm now going to update the Typst formulas so the stable-forest definition matches the script's epoch-based Plot 1, and I'm adding explicit formulas for persistent forest and for regenerating loss as the share of loss that isn't persistent.

I'm rewriting the persistent-loss and regenerating-loss formulas, and I'm updating the area calculation in the R script to use the actual cell size so the figures come out in square kilometers.

I'm updating the dynamics script so regenerating loss is the part of the loss that isn't persistent, and I'm computing the areas from the actual cell size. I also need to add forest and regenerating columns for the third plot, and rerun the dynamics step before the transitions, since the regenerating-loss rasters will be overwritten.

I'm deciding whether the regenerated figures should overwrite the thesis image, since the old version is wrong and I'd rather keep a backup first.

I'm going to apply the same area conversion to the transitions script, replacing the hardcoded pixel factor with one derived from the raster cell size.

I'm switching the area calculation in the transitions script to use the real cell area per class through `expanse`, rather than a constant pixel factor, and I'm weighing whether the percentages should then be computed from those exact areas.

I'm settling on a helper that pulls each class's area directly from the raster, so the transitions table reports real km² per class instead of a fixed pixel factor.

Next I'm going to switch the area calculations in the transitions script to use the real cell area per class, and I'm also planning to adjust the third plot so it uses the forest and persistent areas in km².

I'm wrapping up the plot script now: fixing the factor levels and manual color keys, and making sure the figure reads from the dynamics data. I'll write the `forest_dynamics.r` edits first, then run both scripts in sequence.

I'm going to run the dynamics and plotting scripts together in one R session, then check whether the transitions script's outputs are in the right place for the thesis figure. I'll also write the edits to `forest_dynamics.r` now.

Confirmei no artigo e nos scripts: a definição de floresta persistente bate com o que você disse, mas a Eq. 5 só conta o ganho do intervalo anterior e deixa a partição incompleta, então vou corrigir os scripts e documentar esse desvio, começando pelo `forest_dynamics.r`.


</thinking>

**Tool Call: R/main/scripts/forest\_dynamics.r**
Status: Completed

Diff: 9. Trabalho final/R/main/scripts/forest_dynamics.r
```
library(terra)

# NOTE: the binary rasters are in lon/lat (EPSG:4326), so a "30 m" pixel is NOT
# 900 m² (at ~19°S it is ~845 m²). Areas are therefore computed from the true
# cell area (terra::cellSize) instead of count * 0.0009.

# Ensure the output directory exists before running the loop
output_dir <- "data/raw/forest_dynamics"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Create data frame to store all metrics (including Persistent_km2 for Plot 3)
df_fig4 <- data.frame(
  Year = integer(),
  Forest_km2 = numeric(),
  Stable_km2 = numeric(),
  Gain_km2 = numeric(),
  Loss_km2 = numeric(),
  Persistent_km2 = numeric(),
  Regenerating_km2 = numeric(),
  Persistent_Loss_perc = numeric(),
  Regenerating_Loss_perc = numeric()
)

# 1. Chronological list of binary forest rasters (1985-2025)
file_paths <- c(
  "data/raw/binary_forest_cover/binary_forestmapbiomas_1985.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_1990.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_1995.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_2000.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_2005.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_2010.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_2015.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_2020.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_2025.tif"
)

# 2. Load rasters
rasters <- lapply(file_paths, rast)

# True cell area (km²) and helper to sum an indicator raster into km²
cell_km2 <- cellSize(rasters[[1]], unit = "km")
area_km2 <- function(r) global(r * cell_km2, "sum", na.rm = TRUE)[1, 1]

# 3. Initialize baseline states (1985)
# Persistent forest = forest present in 1985 that has remained forest ever since
# (Morales & Valente 2026). Regenerating forest = any other forest, i.e. forest
# that originated from a gain event after 1985 (= total forest - persistent).
forest_prev <- rasters[[1]]
persistent_prev <- forest_prev

# 4. Loop through subsequent 5-year periods
for (i in 2:length(rasters)) {
  
  year <- 1985 + (i - 1) * 5
  forest_current <- rasters[[i]]
  
  # --- CALCULATIONS ---
  # Epoch-to-epoch Stable Forest (For Plot 1)
  epoch_stable <- forest_prev * forest_current
  
  # Cumulative Persistent Forest (For Plot 3)
  persistent_current <- persistent_prev * forest_current
  
  # Forest Gain & Loss
  gain_raw <- forest_current - forest_prev
  gain_current <- ifel(gain_raw < 0, 0, gain_raw)
  
  loss_raw <- forest_prev - forest_current
  loss_current <- ifel(loss_raw < 0, 0, loss_raw)
  
  # Deforestation Dynamics
  # Every lost pixel was forest in t(n-1), so it was either persistent or
  # regenerating. NOTE: the original Eq. 5 (Loss * Gain_(n-1)) only counts
  # regenerating forest gained in the immediately preceding interval, leaving
  # older regenerating forest unassigned; here the partition is complete.
  persistent_loss <- loss_current * persistent_prev
  regenerating_loss <- loss_current * (1 - persistent_prev)
  
  # --- EXPORT RASTERS ---
  writeRaster(epoch_stable, file.path(output_dir, paste0("epoch_stable_", year, ".tif")), overwrite=TRUE)
  writeRaster(persistent_current, file.path(output_dir, paste0("persistent_forest_", year, ".tif")), overwrite=TRUE)
  writeRaster(gain_current, file.path(output_dir, paste0("gain_", year, ".tif")), overwrite=TRUE)
  writeRaster(loss_current, file.path(output_dir, paste0("loss_", year, ".tif")), overwrite=TRUE)
  writeRaster(persistent_loss, file.path(output_dir, paste0("persistent_loss_", year, ".tif")), overwrite=TRUE)
  writeRaster(regenerating_loss, file.path(output_dir, paste0("regenerating_loss_", year, ".tif")), overwrite=TRUE)
  
  # --- DATA EXTRACTION ---
  forest_km2 <- area_km2(forest_current)
  stable_km2 <- area_km2(epoch_stable)
  gain_km2 <- area_km2(gain_current)
  loss_km2 <- area_km2(loss_current)
  persistent_km2 <- area_km2(persistent_current)
  regenerating_km2 <- forest_km2 - persistent_km2
  
  pers_loss_km2 <- area_km2(persistent_loss)
  regen_loss_km2 <- area_km2(regenerating_loss)
  
  # Sanity checks: the event balances must close exactly
  stopifnot(
    abs(stable_km2 + gain_km2 - forest_km2) < 1e-6,
    abs(pers_loss_km2 + regen_loss_km2 - loss_km2) < 1e-6
  )
  
  perc_persistent_loss <- (pers_loss_km2 / loss_km2) * 100
  perc_regenerating_loss <- (regen_loss_km2 / loss_km2) * 100
  
  # Append metrics to df_fig4
  df_fig4 <- rbind(df_fig4, data.frame(
    Year = year,
    Forest_km2 = forest_km2,
    Stable_km2 = stable_km2,
    Gain_km2 = gain_km2,
    Loss_km2 = loss_km2,
    Persistent_km2 = persistent_km2,
    Regenerating_km2 = regenerating_km2,
    Persistent_Loss_perc = perc_persistent_loss,
    Regenerating_Loss_perc = perc_regenerating_loss
  ))
  
  # Update states for next iteration
  forest_prev <- forest_current
  persistent_prev <- persistent_current
}

dir.create("output", showWarnings = FALSE)
write.csv(df_fig4, "output/forest_dynamics_metrics.csv", row.names = FALSE)

```


**Tool Call: R/main/scripts/plot\_fig4.r**
Status: Completed

Diff: 9. Trabalho final/R/main/scripts/plot_fig4.r
```
library(ggplot2)
library(tidyr)
library(dplyr)
library(patchwork) # Used to arrange the three plots together

# ---------------------------------------------------------
# 1. Forest Cover Dynamics (Left Plot)
# ---------------------------------------------------------
# Prepare data: make Loss negative to stack below zero[cite: 4]
df_plot1 <- df_fig4 %>%
  select(Year, Stable_km2, Gain_km2, Loss_km2) %>%
  mutate(Loss_km2 = -Loss_km2) %>% 
  pivot_longer(cols = c(Stable_km2, Gain_km2, Loss_km2), 
               names_to = "Event", values_to = "Area") %>%
  # Updated factor levels to place Stable_km2 at the base of the positive y-axis
  mutate(Event = factor(Event, levels = c("Gain_km2","Stable_km2", "Loss_km2")))

p1 <- ggplot(df_plot1, aes(x = factor(Year), y = Area, fill = Event)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = round(abs(Area), 2)), position = position_stack(vjust = 0.5), color = "white", size = 3) +
  scale_fill_manual(values = c("Stable_km2" = "#2e5c31", "Gain_km2" = "#b5d3a5", "Loss_km2" = "#b22222"),
                    labels = c( "Ganho de Floresta", "Estável","Perda de Floresta")) +
  labs(title = "Dinâmica da cobertura florestal", subtitle = "Valor interno à barra expresso em Km²", x = "Ano", y = expression("Área (Km"^2*")"), fill = "Evento") +
  theme_classic() +
  theme(legend.position = "bottom")

# ---------------------------------------------------------
# 2. Deforestation Dynamics (Top Right Plot)
# ---------------------------------------------------------
# Calculate area from percentages to set bar heights, but keep % for labels[cite: 4]
df_plot2 <- df_fig4 %>%
  filter(Year > 1986) %>% # 1986 has no loss/gain[cite: 4]
  mutate(Pers_Loss_Area = Loss_km2 * (Persistent_Loss_perc / 100),
         Regen_Loss_Area = Loss_km2 * (Regenerating_Loss_perc / 100)) %>%
  select(Year, Pers_Loss_Area, Regen_Loss_Area, Persistent_Loss_perc, Regenerating_Loss_perc) %>%
  pivot_longer(cols = ends_with("Area"), names_to = "Category", values_to = "Area") %>%
  mutate(Percentage = ifelse(Category == "Pers_Loss_Area", Persistent_Loss_perc, Regenerating_Loss_perc),
         Category = factor(Category, levels = c("Regen_Loss_Area", "Pers_Loss_Area")))

p2 <- ggplot(df_plot2, aes(x = factor(Year), y = Area, fill = Category)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = round(Percentage, 1)), position = position_stack(vjust = 0.5), color = "white", size = 3) +
  scale_fill_manual(values = c("Pers_Loss_Area" = "#2e5c31", "Regen_Loss_Area" = "#b5d3a5"),
                    labels = c("Floresta em Regeneração", "Floresta Persistente")) +
  labs(title = "Dinâmica de desmatamento", 
       subtitle = "Valores internos à barra expressos em %", # Added commentary
       x = "Ano", y = expression("Área (Km"^2*")"), fill = "Tipo de Floresta\n  Desmatada") +
  theme_classic() +
  theme(legend.position = "bottom")

# ---------------------------------------------------------
# 3. Persistent vs Regenerating Proportion (Bottom Right Plot)
# ---------------------------------------------------------
# Persistent = forest present in 1985 and never lost since; Regenerating = all
# other forest (total forest - persistent), i.e. the cumulative result of gains.
# (Persistent + Gain of the last interval would omit regeneration from earlier
# intervals and does not add up to the total forest cover.)
df_plot3 <- df_fig4 %>%
  filter(Year > 1986) %>%
  mutate(Perc_Persistent = (Persistent_km2 / Forest_km2) * 100,
         Perc_Regenerating = (Regenerating_km2 / Forest_km2) * 100) %>%
  select(Year, Persistent_km2, Regenerating_km2, Perc_Persistent, Perc_Regenerating) %>%
  pivot_longer(cols = c(Persistent_km2, Regenerating_km2), names_to = "Category", values_to = "Area") %>%
  mutate(Percentage = ifelse(Category == "Persistent_km2", Perc_Persistent, Perc_Regenerating),
         Category = factor(Category, levels = c("Regenerating_km2", "Persistent_km2")))

p3 <- ggplot(df_plot3, aes(x = factor(Year), y = Area, fill = Category)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = round(Percentage, 1)), position = position_stack(vjust = 0.5), color = "white", size = 3) +
  scale_fill_manual(values = c("Persistent_km2" = "#2e5c31", "Regenerating_km2" = "#b5d3a5"),
                    labels = c("Floresta em Regeneração", "Floresta Persistente")) +
  labs(title = "Proporção de Floresta Persistente/em Recuperação", 
       subtitle = "Valores internos à barra expressos em %", # Added commentary
       x = "Ano", y = expression("Área (Km"^2*")"), fill = "Tipo de Floresta") +
  theme_classic() +
  theme(legend.position = "bottom")
# ---------------------------------------------------------
# 4. Arrange the Layout
# ---------------------------------------------------------
# Use patchwork to place p1 on the left, and p2/p3 stacked on the right[cite: 4]
final_plot <- p1 + (p2 / p3) + 
  plot_layout(widths = c(1.5, 1)) # Adjusts the left panel to be wider

# Display the combined figure
final_plot

ggsave("forest_dynamics.png", width = 16, height = 9, dpi = 300, scale = 0.8)


```


## Assistant

<thinking>
I've confirmed the user's point that "persistent" means forest present in 1985 that was never lost, since the scripts and the paper both describe it that way. The paper's Eq. 5 uses Gain_{n-1}, which may be a flaw in the paper itself, and my fix departs from that equation, so I should note it, along with the possible similar issue in its regenerating-loss term.

I'm checking the paper's cumulative Stable term against what persistent_current tracks, and noting that the epoch-wise epoch_stable in the script differs from the paper but still closes the balance in the p1 plot. Next I'm moving on to forest_transitions.r, where the area calculation needs fixing: I plan to keep the pixel counts and swap the area numbers over to per-class areas via expanse().

I'm swapping the area calculation to a per-class `class_area` helper built on `expanse()`, so each class gets its real km² value instead of pixel counts times a fixed cell size. The pixel-count-based percentages can stay as they are.


</thinking>

Agora o `forest_transitions.r`, que tem o mesmo problema de área.

**Tool Call: R/main/scripts/forest\_transitions.r**
Status: Completed

Diff: 9. Trabalho final/R/main/scripts/forest_transitions.r
```
# =============================================================================
# Pipeline Script: Forest Transitions by Land Cover Class
# =============================================================================
# Analyzes:
# 1. Which land cover classes lost forest turned into (Deforestation Destination)
# 2. Which land cover classes were reforested/regenerated (Reforestation Origin)
# 3. Disaggregates persistent forest loss vs regenerating forest loss
#
# Inputs:
# - data/raw/5y_reclassify/reclass_mapbiomas_<year>.tif
# - data/raw/forest_dynamics/loss_<year>.tif, gain_<year>.tif
#   (and persistent_loss_<year>.tif, regenerating_loss_<year>.tif)
#
# Outputs:
# - data/raw/forest_dynamics/transitions/loss_dest_class_<year>.tif
# - data/raw/forest_dynamics/transitions/gain_orig_class_<year>.tif
# - output/forest_transitions_all.csv
# - output/forest_loss_destinations.csv
# - output/forest_gain_origins.csv
# - output/forest_transitions_analysis.png
# =============================================================================

library(terra)
library(dplyr)
library(tidyr)
library(ggplot2)
library(patchwork)
library(shadowtext)

# -----------------------------------------------------------------------------
# 1. Configuration and Class Dictionary
# -----------------------------------------------------------------------------
# The rasters are in lon/lat (EPSG:4326): a "30 m" pixel is ~845 m² here, not 900 m².
# Areas per class are computed from the true cell area (terra::expanse).
class_area_km2 <- function(r) {
  e <- expanse(r, unit = "km", byValue = TRUE)
  stats::setNames(e$area, e$value)
}

# Load standard class names and palette if available, or define fallback
if (file.exists("scripts/conf/useful_objects.r")) {
  source("scripts/conf/useful_objects.r")
} else {
  id_names <- c(
    "1"  = "Formação florestal",
    "2"  = "Formação savânica",
    "3"  = "Formação campestre",
    "4"  = "Silvicultura",
    "5"  = "Pastagem",
    "6"  = "Lavoura (perene)",
    "7"  = "Lavoura (temporária)",
    "8"  = "Área urbanizada",
    "9"  = "Mineração",
    "10" = "Água"
  )

  id_colors <- c(
    "1"  = "#1f8d49",
    "2"  = "#7dc975",
    "3"  = "#d6bc74",
    "4"  = "#7a5900",
    "5"  = "#edde8e",
    "6"  = "#d082de",
    "7"  = "#C27BA0",
    "8"  = "#d4271e",
    "9"  = "#9c0027",
    "10" = "#2532e4"
  )
}

# Directories
dir_dynamics <- "data/raw/forest_dynamics"
dir_reclass  <- "data/raw/5y_reclassify"
dir_output   <- "output"
dir_rasters  <- file.path(dir_dynamics, "transitions")

dir.create(dir_output, recursive = TRUE, showWarnings = FALSE)
dir.create(dir_rasters, recursive = TRUE, showWarnings = FALSE)

# -----------------------------------------------------------------------------
# 2. Transition Extraction Loop Across 5-Year Epochs (1985-2025)
# -----------------------------------------------------------------------------
years <- seq(1985, 2025, by = 5)

df_loss_dest            <- data.frame()
df_gain_orig            <- data.frame()
df_persistent_loss_dest <- data.frame()
df_regen_loss_dest      <- data.frame()

for (i in 2:length(years)) {
  y_prev <- years[i - 1]
  y_curr <- years[i]
  period_label <- paste0(y_prev, "-", y_curr)

  message(sprintf("Processing transitions for epoch: %s ...", period_label))

  # --- 2.1 Load LULC reclassified rasters ---
  reclass_prev_file <- file.path(dir_reclass, paste0("reclass_mapbiomas_", y_prev, ".tif"))
  reclass_curr_file <- file.path(dir_reclass, paste0("reclass_mapbiomas_", y_curr, ".tif"))

  if (!file.exists(reclass_prev_file) || !file.exists(reclass_curr_file)) {
    warning(sprintf("Reclassified LULC rasters missing for %s. Skipping.", period_label))
    next
  }

  rec_prev <- rast(reclass_prev_file)
  rec_curr <- rast(reclass_curr_file)

  # --- 2.2 Load Forest Dynamics rasters ---
  loss_file  <- file.path(dir_dynamics, paste0("loss_", y_curr, ".tif"))
  gain_file  <- file.path(dir_dynamics, paste0("gain_", y_curr, ".tif"))

  if (!file.exists(loss_file) || !file.exists(gain_file)) {
    warning(sprintf("Forest dynamics rasters missing for %d. Skipping.", y_curr))
    next
  }

  loss_r <- rast(loss_file)
  gain_r <- rast(gain_file)

  # --- 2.3 Deforestation Destination: What class did lost forest turn into? ---
  # Pixels deforested between y_prev and y_curr are queried against the LULC map at y_curr
  loss_dest_raster <- mask(rec_curr, loss_r, maskvalues = 0)

  # Export transition raster
  loss_raster_out <- file.path(dir_rasters, paste0("loss_dest_class_", y_curr, ".tif"))
  writeRaster(
    loss_dest_raster,
    loss_raster_out,
    gdal = c("COMPRESS=LZW"),
    datatype = "INT1U",
    overwrite = TRUE
  )

  # Tabular extraction
  freq_loss <- freq(loss_dest_raster)
  if (nrow(freq_loss) > 0) {
    total_loss_px <- sum(freq_loss$count)
    df_loss_period <- data.frame(
      Period          = period_label,
      Start_Year      = y_prev,
      End_Year        = y_curr,
      Transition_Type = "Lost_Forest_Destination",
      Class_ID        = as.integer(freq_loss$value),
      Class_Name      = id_names[as.character(freq_loss$value)],
      Pixel_Count     = freq_loss$count,
      Area_km2        = round(class_area_km2(loss_dest_raster)[as.character(freq_loss$value)], 4),
      Percentage      = round((freq_loss$count / total_loss_px) * 100, 2)
    )
    df_loss_dest <- rbind(df_loss_dest, df_loss_period)
  }

  # --- 2.4 Breakdown: Persistent Loss vs Regenerating Loss Destination ---
  pers_loss_file  <- file.path(dir_dynamics, paste0("persistent_loss_", y_curr, ".tif"))
  regen_loss_file <- file.path(dir_dynamics, paste0("regenerating_loss_", y_curr, ".tif"))

  if (file.exists(pers_loss_file)) {
    pers_r <- rast(pers_loss_file)
    pers_dest_raster <- mask(rec_curr, pers_r, maskvalues = 0)
    freq_pers <- freq(pers_dest_raster)
    if (nrow(freq_pers) > 0) {
      tot_pers_px <- sum(freq_pers$count)
      df_pers_period <- data.frame(
        Period          = period_label,
        Start_Year      = y_prev,
        End_Year        = y_curr,
        Transition_Type = "Persistent_Loss_Destination",
        Class_ID        = as.integer(freq_pers$value),
        Class_Name      = id_names[as.character(freq_pers$value)],
        Pixel_Count     = freq_pers$count,
        Area_km2        = round(class_area_km2(pers_dest_raster)[as.character(freq_pers$value)], 4),
        Percentage      = round((freq_pers$count / tot_pers_px) * 100, 2)
      )
      df_persistent_loss_dest <- rbind(df_persistent_loss_dest, df_pers_period)
    }
  }

  if (file.exists(regen_loss_file)) {
    regen_r <- rast(regen_loss_file)
    regen_dest_raster <- mask(rec_curr, regen_r, maskvalues = 0)
    freq_regen <- freq(regen_dest_raster)
    if (nrow(freq_regen) > 0) {
      tot_regen_px <- sum(freq_regen$count)
      df_regen_period <- data.frame(
        Period          = period_label,
        Start_Year      = y_prev,
        End_Year        = y_curr,
        Transition_Type = "Regenerating_Loss_Destination",
        Class_ID        = as.integer(freq_regen$value),
        Class_Name      = id_names[as.character(freq_regen$value)],
        Pixel_Count     = freq_regen$count,
        Area_km2        = round(class_area_km2(regen_dest_raster)[as.character(freq_regen$value)], 4),
        Percentage      = round((freq_regen$count / tot_regen_px) * 100, 2)
      )
      df_regen_loss_dest <- rbind(df_regen_loss_dest, df_regen_period)
    }
  }

  # --- 2.5 Reforestation Origin: Which classes were converted to forest? ---
  # Pixels that gained forest between y_prev and y_curr are queried against LULC at y_prev
  gain_orig_raster <- mask(rec_prev, gain_r, maskvalues = 0)

  # Export transition raster
  gain_raster_out <- file.path(dir_rasters, paste0("gain_orig_class_", y_curr, ".tif"))
  writeRaster(
    gain_orig_raster,
    gain_raster_out,
    gdal = c("COMPRESS=LZW"),
    datatype = "INT1U",
    overwrite = TRUE
  )

  # Tabular extraction
  freq_gain <- freq(gain_orig_raster)
  if (nrow(freq_gain) > 0) {
    total_gain_px <- sum(freq_gain$count)
    df_gain_period <- data.frame(
      Period          = period_label,
      Start_Year      = y_prev,
      End_Year        = y_curr,
      Transition_Type = "Reforestation_Origin",
      Class_ID        = as.integer(freq_gain$value),
      Class_Name      = id_names[as.character(freq_gain$value)],
      Pixel_Count     = freq_gain$count,
      Area_km2        = round(class_area_km2(gain_orig_raster)[as.character(freq_gain$value)], 4),
      Percentage      = round((freq_gain$count / total_gain_px) * 100, 2)
    )
    df_gain_orig <- rbind(df_gain_orig, df_gain_period)
  }
}

# -----------------------------------------------------------------------------
# 3. Export Tabular Data
# -----------------------------------------------------------------------------
df_transitions_all <- bind_rows(
  df_loss_dest,
  df_gain_orig,
  df_persistent_loss_dest,
  df_regen_loss_dest
)

write.csv(df_transitions_all, file.path(dir_output, "forest_transitions_all.csv"), row.names = FALSE)
write.csv(df_loss_dest, file.path(dir_output, "forest_loss_destinations.csv"), row.names = FALSE)
write.csv(df_gain_orig, file.path(dir_output, "forest_gain_origins.csv"), row.names = FALSE)

message("CSV tables exported to 'output/' successfully.")

# -----------------------------------------------------------------------------
# 4. Generate Visualizations (ggplot2 + patchwork)
# -----------------------------------------------------------------------------
# 4.1 Lost Forest Destination Plot
p_loss <- ggplot(df_loss_dest, aes(x = factor(End_Year), y = Area_km2, fill = factor(Class_ID, levels = names(id_names)))) +
  geom_col(position = "stack") +
  geom_shadowtext(
    aes(label = ifelse(Percentage >= 4, paste0(round(Percentage, 0), "%"), "")),
    position = position_stack(vjust = 0.5),
    color = "white",
    bg.color = "black",
    bg.r = 0.1,
    size = 2.8
  ) +
  scale_fill_manual(values = id_colors, labels = id_names, drop = FALSE) +
  labs(
    title = "Destino da Floresta Desmatada (Perda)",
    subtitle = "Classes para as quais a floresta foi convertida (Valores internos em % da perda do período)",
    x = "Ano",
    y = expression("Área desmatada (km"^2*")"),
    fill = "Classe de Cobertura"
  ) +
  theme_classic() +
  theme(legend.position = "bottom")

# 4.2 Reforestation Origin Plot
p_gain <- ggplot(df_gain_orig, aes(x = factor(End_Year), y = Area_km2, fill = factor(Class_ID, levels = names(id_names)))) +
  geom_col(position = "stack") +
  geom_shadowtext(
    aes(label = ifelse(Percentage >= 4, paste0(round(Percentage, 0), "%"), "")),
    position = position_stack(vjust = 0.5),
    color = "white",
    bg.color = "black",
    bg.r = 0.1,
    size = 2.8
  ) +
  scale_fill_manual(values = id_colors, labels = id_names, drop = FALSE) +
  labs(
    title = "Origem das Áreas Reforestadas / Regeneradas (Ganho)",
    subtitle = "Classes de uso da terra anteriores que deram origem à floresta (Valores internos em % do ganho)",
    x = "Ano final do período",
    y = expression("Área regenerada (km"^2*")"),
    fill = "Classe de Cobertura"
  ) +
  theme_classic() +
  theme(legend.position = "bottom")

# 4.3 Combine into single publication-ready figure
transitions_plot <- (p_loss / p_gain) +
  plot_layout(guides = "collect") &
  theme(
    legend.position = "bottom",
    legend.title = element_text(face = "bold", size = 10),
    legend.text = element_text(size = 9)
  )

ggsave(
  filename = file.path(dir_output, "forest_transitions_analysis.png"),
  plot = transitions_plot,
  width = 12,
  height = 10,
  dpi = 300
)

message("Transition analysis complete. Figure saved to 'output/forest_transitions_analysis.png'.")

```


## Assistant

<thinking>
I'm going to run the scripts now, since the user asked for the corrections to be applied. Running forest_dynamics will overwrite the rasters in data/raw/forest_dynamics, though only regenerating_loss should actually change. They did authorize applying the corrections to the scripts, but I had earlier asked before overwriting the tifs, so I'll run the tests and capture the output.

I'm planning a test run on temporary copies of the scripts, with the output directories redirected to /tmp, so the real rasters in data/raw/forest_dynamics aren't overwritten. That means swapping the input and output paths in the copies and running them in one call.


</thinking>

Vou validar as correções num diretório temporário, sem sobrescrever os `.tif` nem as figuras.

**Tool Call: R/main/output/diagnostico/teste\_scripts.sh**
Status: Completed

Diff: 9. Trabalho final/R/main/output/diagnostico/teste_scripts.sh
```
#!/bin/sh
# Valida os scripts corrigidos escrevendo tudo em /tmp (nada em data/ ou output/ e sobrescrito).
set -e
S=scripts
mkdir -p /tmp/fd /tmp/out
sed 's|data/raw/forest_dynamics|/tmp/fd|' $S/forest_dynamics.r > /tmp/fd_test.r
sed -e 's|data/raw/forest_dynamics|/tmp/fd|' -e 's|dir_output   <- "output"|dir_output   <- "/tmp/out"|' $S/forest_transitions.r > /tmp/ft_test.r
sed 's|ggsave("forest_dynamics.png"|ggsave("/tmp/out/forest_dynamics.png"|' $S/plot_fig4.r > /tmp/plot_test.r
sed -i 's|write.csv(df_fig4, "output/forest_dynamics_metrics.csv"|write.csv(df_fig4, "/tmp/out/forest_dynamics_metrics.csv"|' /tmp/fd_test.r
Rscript --vanilla -e '
source("/tmp/fd_test.r")
print(round(df_fig4, 2), row.names = FALSE)
source("/tmp/plot_test.r")
source("/tmp/ft_test.r")
d <- read.csv("/tmp/out/forest_loss_destinations.csv")
print(aggregate(Area_km2 ~ End_Year, d, sum))
cat("png:", file.exists("/tmp/out/forest_dynamics.png"), file.exists("/tmp/out/forest_transitions_analysis.png"), "\n")
# copia para a pasta de diagnostico (persistente)
file.copy(c("/tmp/out/forest_dynamics.png","/tmp/out/forest_transitions_analysis.png","/tmp/out/forest_dynamics_metrics.csv"), "output/diagnostico/", overwrite = TRUE)
'

```


**Tool Call: sh output/diagnostico/teste_scripts.sh 2>&1 | tail -60**
Status: Completed

```
terra 1.9.50
 Year Forest_km2 Stable_km2 Gain_km2 Loss_km2 Persistent_km2 Regenerating_km2
 1990     245.50     228.13    17.37   109.39         228.13            17.37
 1995     221.80     193.40    28.40    52.11         181.57            40.23
 2000     209.30     185.50    23.80    36.30         156.66            52.64
 2005     199.67     181.46    18.21    27.84         140.87            58.80
 2010     192.31     178.31    14.00    21.36         131.15            61.16
 2015     205.12     180.74    24.38    11.57         126.59            78.53
 2020     203.46     190.85    12.61    14.27         122.35            81.11
 2025     203.10     191.36    11.73    12.10         119.12            83.97
 Persistent_Loss_perc Regenerating_Loss_perc
               100.00                   0.00
                89.36                  10.64
                68.63                  31.37
                56.70                  43.30
                45.54                  54.46
                39.38                  60.62
                29.69                  70.31
                26.71                  73.29

Anexando pacote: ‘tidyr’

O seguinte objeto é mascarado por ‘package:terra’:

    extract


Anexando pacote: ‘dplyr’

Os seguintes objetos são mascarados por ‘package:terra’:

    intersect, union

Os seguintes objetos são mascarados por ‘package:stats’:

    filter, lag

Os seguintes objetos são mascarados por ‘package:base’:

    intersect, setdiff, setequal, union


Anexando pacote: ‘patchwork’

O seguinte objeto é mascarado por ‘package:terra’:

    area

Error in h(simpleError(msg, call)) :
  erro na avaliação do argumento 'x' na seleção do método para a função 'nlyr': 'objeto 'rasters_proj' não encontrado'
Calls: source ... tibble_quos -> eval_tidy -> nlyr -> .handleSimpleError -> h
Execução interrompida
```

## Assistant

<thinking>
Dynamics checks pass and match my diagnostic. The failure is in `forest_transitions`, which sources `scripts/conf/useful_objects.r`, and that file depends on workspace objects like `rasters_proj`, so it only works in the user's interactive session. For my test I'll stop it from being sourced by pointing the check at a non-existent path.

I'm swapping the sourced path for a nonexistent one in the test copy, so the interactive-only file never loads.

As correções em `forest_dynamics.r` e no gráfico funcionam e as checagens de balanço passaram. O erro final vem de `useful_objects.r`, que depende de objetos da sua sessão, então no teste uso o dicionário de classes embutido.


</thinking>

**Tool Call: R/main/output/diagnostico/teste\_scripts.sh**
Status: Completed

Diff: 9. Trabalho final/R/main/output/diagnostico/teste_scripts.sh
```
#!/bin/sh
# Valida os scripts corrigidos escrevendo tudo em /tmp (nada em data/ ou output/ e sobrescrito).
set -e
S=scripts
mkdir -p /tmp/fd /tmp/out
sed 's|data/raw/forest_dynamics|/tmp/fd|' $S/forest_dynamics.r > /tmp/fd_test.r
sed -e 's|scripts/conf/useful_objects.r|nao_existe.r|g' -e 's|data/raw/forest_dynamics|/tmp/fd|' -e 's|dir_output   <- "output"|dir_output   <- "/tmp/out"|' $S/forest_transitions.r > /tmp/ft_test.r
sed 's|ggsave("forest_dynamics.png"|ggsave("/tmp/out/forest_dynamics.png"|' $S/plot_fig4.r > /tmp/plot_test.r
sed -i 's|write.csv(df_fig4, "output/forest_dynamics_metrics.csv"|write.csv(df_fig4, "/tmp/out/forest_dynamics_metrics.csv"|' /tmp/fd_test.r
Rscript --vanilla -e '
source("/tmp/fd_test.r")
print(round(df_fig4, 2), row.names = FALSE)
source("/tmp/plot_test.r")
source("/tmp/ft_test.r")
d <- read.csv("/tmp/out/forest_loss_destinations.csv")
print(aggregate(Area_km2 ~ End_Year, d, sum))
cat("png:", file.exists("/tmp/out/forest_dynamics.png"), file.exists("/tmp/out/forest_transitions_analysis.png"), "\n")
# copia para a pasta de diagnostico (persistente)
file.copy(c("/tmp/out/forest_dynamics.png","/tmp/out/forest_transitions_analysis.png","/tmp/out/forest_dynamics_metrics.csv"), "output/diagnostico/", overwrite = TRUE)
'

```


**Tool Call: sh output/diagnostico/teste_scripts.sh 2>&1 | tail -25**
Status: Completed

```
O seguinte objeto é mascarado por ‘package:terra’:

    area

Processing transitions for epoch: 1985-1990 ...
Processing transitions for epoch: 1990-1995 ...
Processing transitions for epoch: 1995-2000 ...
Processing transitions for epoch: 2000-2005 ...
Processing transitions for epoch: 2005-2010 ...
Processing transitions for epoch: 2010-2015 ...
Processing transitions for epoch: 2015-2020 ...
Processing transitions for epoch: 2020-2025 ...
CSV tables exported to 'output/' successfully.
Transition analysis complete. Figure saved to 'output/forest_transitions_analysis.png'.
  End_Year Area_km2
1     1990 109.3944
2     1995  52.1082
3     2000  36.2974
4     2005  27.8395
5     2010  21.3610
6     2015  11.5723
7     2020  14.2693
8     2025  12.0993
png: TRUE TRUE
[1] TRUE TRUE TRUE
```

## Assistant

<thinking>
The transition areas line up with the dynamics loss areas, so the results look consistent. The CSV and transitions paths resolve to the temp directories I substituted, not a real "output/" folder. Next I'll check the generated figure.


</thinking>

Os scripts rodam e as áreas de perda coincidem entre os dois (109,39 km² em 1990). Vou conferir visualmente a figura regerada.

**Tool Call: Read file `R/main/output/diagnostico/forest_dynamics.png`**
Status: Completed

`Image`

## Assistant

<thinking>
I'm updating the Typst thesis next: copying both corrected figures into the results images folder, since the text now cites the corrected values, and revising the note to say it's done.

I'm also updating the note in the results section so it reflects that the figures are now corrected.


</thinking>

A figura regerada bate com o CSV corrigido. Vou colocá-la na tese, no lugar da versão antiga, e atualizar a nota do capítulo.

**Tool Call: Copy `9. Trabalho final/R/main/output/diagnostico/forest_dynamics.png` to `9. Trabalho final/dissertação/chapters/images/results/forest_dynamics.png`**
Status: Failed

Copying 9. Trabalho final/R/main/output/diagnostico/forest_dynamics.png to 9. Trabalho final/dissertação/chapters/images/results/forest_dynamics.png: "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/forest_dynamics.png" already exists

**Tool Call: Copy `9. Trabalho final/R/main/output/diagnostico/forest_transitions_analysis.png` to `9. Trabalho final/dissertação/chapters/images/results/forest_transitions_analysis.png`**
Status: Failed

Copying 9. Trabalho final/R/main/output/diagnostico/forest_transitions_analysis.png to 9. Trabalho final/dissertação/chapters/images/results/forest_transitions_analysis.png: "/home/jpmr/Mestrado/9. Trabalho final/dissertação/chapters/images/results/forest_transitions_analysis.png" already exists

**Tool Call: Read file `dissertação/chapters/3.results.typ` (lines 44-47)**
Status: Completed

```9. Trabalho final/dissertação/chapters/3.results.typ
    44	#nota([
    45	  *Valores acima recalculados em `R/main/output/diagnostico/dinamica_corrigida.csv`; a @forest-dinamics ainda mostra a versão antiga e deve ser regerada.* Dois erros nos scripts: (1) a área é obtida como nº de pixels × 0,0009 km², mas o raster está em lon/lat e a célula real tem 845 m² (confirmado com `cellSize`, razão 1,0650 em todos os anos); (2) `regenerating_loss` usa apenas o ganho do intervalo anterior (`gain_prev`), e não toda a floresta não persistente, de modo que a perda de floresta regenerada em intervalos mais antigos some do cálculo (a partir de 2000, 4 a 9 mil pixels de perda ficam sem atribuição). Além disso, o painel inferior direito soma `persistente + ganho` como floresta total, o que omite a floresta regenerada em intervalos anteriores. Texto original da nota, mantido para referência: Os balanços da @forest-dinamics fecham internamente (estável + perda = floresta em $t_(n-1)$; estável + ganho = floresta em $t_n$), mas as áreas ficam ≈ 6,5% acima das da @LULC-analysis (p. ex., floresta em 1990: 242,97 + 18,5 = 261,5 km² contra 245,5 km² nas métricas). A causa provável é que o script de dinâmica converte pixels em área multiplicando por 900 m² (pixel nominal de 30 m), enquanto as métricas de paisagem usam o raster reprojetado para EPSG:31983 (pixel ≈ 28,8 m; área mínima de mancha de 0,0831 ha). Em Pontinha, a ≈ 19° S, o pixel de 30 m em graus tem ≈ 845 m², o que reproduz a razão de 1,065 (hipótese a confirmar). Recalcular a dinâmica sobre os rasters projetados (`terra::cellSize` ou `expanse`) e atualizar os valores em km² do texto e da figura. As proporções (%) não são afetadas.
    46	])
    47	

```


**Tool Call: cp output/diagnostico/forest_dynamics.png "../../dissertação/chapters/images/results/forest_dynamics.png" && cp output/diagnostico/forest_transitions_analysis.png "../../dissertação/chapters/images/results/forest_transitions_analysis.png" && echo ok**
Status: Completed

```
ok
```

**Tool Call: dissertação/chapters/3.results.typ.tmp**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/3.results.typ.tmp
```
x
```


## Assistant

Criei um arquivo temporário sem necessidade. Removo e reescrevo a nota.

**Tool Call: Delete “`9. Trabalho final/dissertação/chapters/3.results.typ.tmp`”**
Status: Completed

Deleted 9. Trabalho final/dissertação/chapters/3.results.typ.tmp

**Tool Call: Read file `dissertação/chapters/3.results.typ` (lines 44-46)**
Status: Completed

```9. Trabalho final/dissertação/chapters/3.results.typ
    44	#nota([
    45	  *Valores acima recalculados em `R/main/output/diagnostico/dinamica_corrigida.csv`; a @forest-dinamics ainda mostra a versão antiga e deve ser regerada.* Dois erros nos scripts: (1) a área é obtida como nº de pixels × 0,0009 km², mas o raster está em lon/lat e a célula real tem 845 m² (confirmado com `cellSize`, razão 1,0650 em todos os anos); (2) `regenerating_loss` usa apenas o ganho do intervalo anterior (`gain_prev`), e não toda a floresta não persistente, de modo que a perda de floresta regenerada em intervalos mais antigos some do cálculo (a partir de 2000, 4 a 9 mil pixels de perda ficam sem atribuição). Além disso, o painel inferior direito soma `persistente + ganho` como floresta total, o que omite a floresta regenerada em intervalos anteriores. Texto original da nota, mantido para referência: Os balanços da @forest-dinamics fecham internamente (estável + perda = floresta em $t_(n-1)$; estável + ganho = floresta em $t_n$), mas as áreas ficam ≈ 6,5% acima das da @LULC-analysis (p. ex., floresta em 1990: 242,97 + 18,5 = 261,5 km² contra 245,5 km² nas métricas). A causa provável é que o script de dinâmica converte pixels em área multiplicando por 900 m² (pixel nominal de 30 m), enquanto as métricas de paisagem usam o raster reprojetado para EPSG:31983 (pixel ≈ 28,8 m; área mínima de mancha de 0,0831 ha). Em Pontinha, a ≈ 19° S, o pixel de 30 m em graus tem ≈ 845 m², o que reproduz a razão de 1,065 (hipótese a confirmar). Recalcular a dinâmica sobre os rasters projetados (`terra::cellSize` ou `expanse`) e atualizar os valores em km² do texto e da figura. As proporções (%) não são afetadas.
    46	])

```


## Assistant

<thinking>
I'm swapping out the note for a short methodological one that explains the deviation from Eq. 5 in the paper. The Methods section also needs to say that areas are measured by true cell area and describe the Eq. 5 adaptation. For the edit, the lines are long, so matching the full old text with edit_file is awkward; I'm considering deleting lines 44–46 in the terminal with sed and then inserting the replacement.

I'm leaning toward using sed to delete lines 44 through 46 and then inserting the new text after the `<forest-transitions>` anchor, since that's less risky than matching the long old text directly.


</thinking>

**Tool Call: sed -i '44,46d' "chapters/3.results.typ" && sed -n 40,46p chapters/3.results.typ | cut -c1-120**
Status: Completed

```
#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda

#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem


== Estrutura das manchas florestais
O número de manchas florestais aumentou levemente, de 2.438 em 1985 para 2.510 em 2025. Já a distribuição de tamanho mud
```

**Tool Call: dissertação/chapters/3.results.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/3.results.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ": *

// acurácia não é tão bom, melhor intersection reunion, f1 score, precision

= Resultados
== Composição da paisagem e mudança no uso e cobertura do solo
A paisagem de estudo, com 148.091 ha, passou por uma reorganização expressiva entre 1985 e 2025 (@LULC-analysis). A cobertura de formação florestal declinou de 22,79% (33.746,22 ha) para 13,72% (20.317,61 ha), uma redução de 39,8%. Quase toda a queda ocorreu no primeiro intervalo: a formação florestal passou a 16,58% em 1990 e a 14,98% em 1995, e a partir de 2000 variou entre 13,0% e 14,1% da paisagem.

A silvicultura foi a principal mudança de uso da terra. Sua área cresceu cerca de 16 vezes, de 0,54% (807,65 ha) em 1985 para 8,66% (12.821,78 ha) em 2025, com a maior parte da expansão entre 2005 e 2015. A pastagem, classe matricial da paisagem, variou entre 55,8% e 65,2% ao longo da série, com pico em 1995 e redução para 56,5% em 2025.

Somadas, as formações florestal e savânica, que representam a vegetação nativa arbórea, ocupavam 31,2% da paisagem em 1985, 21,8% em 1990 e 19,2% em 1995. Desde então a proporção se manteve entre 19,0% e 20,9%, valor que se mantém em 2025 (20,5%).

// #figtable(
  caption: [Proporção (%) de cada classe de uso e cobertura do solo na paisagem de Pontinha em anos selecionados. Demais classes (água, mineração e lavouras) não são apresentadas.],
  columns: (auto, auto, auto, auto, auto, auto),
  headers: ([*Classe*], [*1985*], [*1995*], [*2005*], [*2015*], [*2025*]),
  [Formação florestal], [22,79], [14,98], [13,49], [13,85], [13,72],
  [Formação savânica], [8,39], [4,21], [6,00], [6,46], [6,80],
  [Formação campestre], [8,95], [8,93], [9,55], [8,82], [7,64],
  [Silvicultura], [0,54], [3,03], [3,76], [7,98], [8,66],
  [Pastagem], [55,84], [65,23], [62,96], [57,91], [56,48],
  [Área urbanizada], [2,42], [2,22], [1,92], [1,97], [2,20],
) <tab-composicao>

#figure(image("images/results/LULC_analysis.png"), caption: [Evolução da composição da paisagem de Pontinha (1985–2025), em proporção da área total (%).]) <LULC-analysis>

#nota([
  A transição 1985–1990 é a maior do período: formação florestal −27%, formação savânica −37%, pastagem +13%. Antes de submeter, verificar essa transição nos mapas anuais da Coleção 11 do MapBiomas, para descartar uma descontinuidade de classificação nos primeiros anos da série. Todas as tendências calculadas sobre 1985–2025 herdam esse intervalo.
])

== Dinâmica da floresta
A perda florestal foi maior no início da série. Ela diminuiu de 109,4 km² no intervalo 1985–1990 (32% dos 337,5 km² de floresta existentes em 1985) para 12,1 km² no intervalo 2020–2025, enquanto o ganho florestal variou entre 11,7 e 28,4 km² por intervalo (@forest-dinamics). A floresta persistente, presente desde 1985, reduziu-se continuamente de 92,9% da cobertura florestal em 1990 para 58,7% em 2025, e a floresta em regeneração, que resulta de ganhos posteriores a 1985, passou de 7,1% para 41,3%, ou 84 km² em 2025.

Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).

A perda passou a atingir cada vez mais a floresta em regeneração. A fração da perda que incidiu sobre floresta em regeneração foi nula em 1990, quando toda a floresta era persistente por definição, e aumentou continuamente para 31% em 2000, 54% em 2010 e 73% em 2025. Essa inversão acompanha o aumento da participação da floresta em regeneração no estoque florestal, e portanto não indica, por si só, que a floresta regenerada seja suprimida preferencialmente. Para isso, seria necessário comparar a taxa de perda de cada categoria em relação à sua área disponível no início do intervalo. Por exemplo, no intervalo 2020–2025, a perda foi de 3,2 km² sobre 122 km² de floresta persistente (2,6%) e de 8,9 km² sobre 81 km² de floresta em regeneração (10,9%), uma taxa cerca de quatro vezes maior.

#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>

#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>


#nota([
  Figuras e valores desta seção foram regerados após a correção de dois erros nos scripts: áreas calculadas como nº de pixels × 900 m² em raster lon/lat (célula real ≈ 845 m²; as áreas estavam 6,5% acima) e `Perda regeneração = Perda × Ganho`$_(n-1)$, que ignora floresta regenerada em intervalos anteriores. A Eq. 5 do artigo de referência tem a mesma formulação, então a definição usada aqui (`Perda` × (1 − `Persistente`$_(n-1)$)) difere dela e deve ser descrita nos Métodos.
])

== Estrutura das manchas florestais
O número de manchas florestais aumentou levemente, de 2.438 em 1985 para 2.510 em 2025. Já a distribuição de tamanho mudou de forma marcante. As manchas com mais de 400 ha passaram de 11 para 4, e a sua participação na área florestal caiu de 41,6% para 11,2% (@patches). A maior mancha florestal reduziu-se de 3.436 ha (1985) para 785 ha (2025), e a área ocupada pelas manchas acima de 400 ha caiu de cerca de 14.040 ha para cerca de 2.270 ha.

Em paralelo, a área florestal se deslocou para classes de menor tamanho. As manchas menores que 10 ha, que correspondem a 86–87% de todas as manchas em todos os anos, passaram de 12,6% para 21,5% da área florestal, enquanto as classes de 10–60 ha e 60–180 ha ganharam participação. Essa redistribuição indica fragmentação das manchas grandes, e não apenas perda de área.

// #figtable(
//   caption: [Número de manchas e proporção da área florestal por classe de tamanho, em 1985, 2010 e 2025.],
//   columns: (auto, auto, auto, auto, auto, auto),
//   headers: ([*Classe de área*], [*Manchas 1985*], [*Manchas 2025*], [*Área 1985 (%)*], [*Área 2010 (%)*], [*Área 2025 (%)*]),
//   [< 10 ha], [2.119], [2.170], [12,6], [22,2], [21,5],
//   [10–60 ha], [243], [277], [17,0], [31,1], [31,4],
//   [60–180 ha], [43], [47], [11,8], [25,0], [22,8],
//   [180–400 ha], [22], [12], [17,0], [11,5], [13,2],
//   [> 400 ha], [11], [4], [41,6], [10,2], [11,2]
// ) <tab-manchas>

#figure(image("images/results/patches.png"), caption: [Número de manchas florestais por classe de área (a, b) e proporção da área florestal ocupada por cada classe (c), 1985–2025. O painel b amplia as classes de maior área.]) <patches>

Quanto à forma, as manchas maiores são também mais recortadas. O índice de forma médio foi de cerca de 1,6 nas manchas menores que 10 ha, e de 6,4 a 8,1 nas manchas maiores que 400 ha. A forma ponderada pela área das manchas florestais caiu de 5,5 para 3,4, o que indica que os remanescentes grandes e complexos foram substituídos por manchas mais simples.

O isolamento das manchas menores (< 10 ha) aumentou entre 1985 e 2000. A distância média ao vizinho mais próximo passou de 141 m para 173 m em 2000 e recuou para 160 m em 2025. A proporção de manchas com vizinho a até 200 m caiu de 80,7% (1985) para 71,2% (2000) e recuperou-se parcialmente para 75,7% (2025), sem retornar ao nível inicial. Já a agregação da floresta diminuiu de forma contínua: o índice de agregação (AI) caiu de 88,1% para 83,8%, e o índice de aglutinação (CLUMPY) de 0,846 para 0,813. Com apenas nove datas, essas tendências são apenas descritivas (correlação de Spearman ρ = −0,98 e −1,00).

#nota([
  As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo. Além disso, os limites de classe de tamanho usados aqui (\<10, 10–60, 60–180, 180–400 e \>400 ha) diferem dos adotados no relatório de análise (10–50, 50–100 e 100–400 ha); os valores de forma e de ENN por classe devem ser recalculados com os limites finais.
])

== Padrões nas demais classes e na paisagem
Outras classes mostraram trajetórias próprias. A formação campestre perdeu manchas de forma acentuada (de 1.631 para 518 manchas ao longo da série), enquanto a área média de cada mancha aumentou de 8 para 25 ha em 2015, o que sugere consolidação, e não fragmentação. A silvicultura passou de 55 para 296 manchas, com formas cada vez mais compactas (AI de 88,9% para 94,4%). A formação savânica apresentou aumento de AI após 1995 (de 78,3% para 81,1%), mas sem tendência estatisticamente significativa (p > 0,3).

Na escala da paisagem, o número total de manchas caiu de 7.020 em 1985 para 5.714 em 1995 e voltou a subir para 6.434 em 2025 (+12,6% desde 1995). A agregação da paisagem aumentou entre 1995 e 2005 (AI de 89,8% para 92,0%) e voltou a cair para 90,9% em 2025, indicando que a matriz se tornou novamente mais fragmentada após 2005.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


**Tool Call: dissertação/chapters/2.methods.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/2.methods.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ" :*
#import "../etc/formulas.typ" :*
// Change "Figure" to your desired text (e.g., "Fig." or "Figura")
#set figure(supplement: [Fig.])

// Change "Equation" to your desired text (e.g., "Eq." or "Equação")
#set math.equation(supplement: [Eq.])
#set heading(numbering: "1.1.") // ta aqui para não contar como página

= Métodos
== Área de estudo e escalas de análise
  #post-it(
    [#text(size:8pt,[Incluir texto\
    CAR: MG-3147402-031B373B36064777A4B3CA5E1F8B5D79 \
    Processo INCRA reguãlarizaço: 54170.002490/2004-98])]
  ) // Números dos processos do CAR e INCRA
  A área de estudo compreende os municípios de Paraopeba e Caetanópolis, nos quais estão inseridos o Território Quilombola de Pontinha. A comunidade ocupa uma área de 1.182 hectares, parcela aqui denominada Área ocupada de pontinha, sendo o território total, #highlight([como registrado no CAR]), de 12,4 mil hectares @fig-area.

  #figure(image("images/methods/mapa.png", width:50%), caption: [Área de estudo.]) <fig-area>

== Aquisição de dados
  Para análise da série histórica foi utilizada a base cartográfica da Coleção 11 do Mapbiomas @souza2020 com resolução de 30m.

  #[
    _PlanetScope_:
    A empresa de imagem de satélites Planet possui mais de 200 satélites que fornecem imagens diárias de todo o planet em altas resoluções (3\~4m). Apesar de as imagens serem comercializadas a alto custo, a Planet disponibiliza o acesso à essas imagens de graça para fins acadêmicos por meio do seu #abrev([Programa de Educação e Pesquisa (_Education and Research Program_)]).
    O programa dá acesso a até 3,000km² por mês de imagens obtidas dos satélites das missões RapidEye e PlanetScope. As imagens utilizadas para esse trabalho foram obtidas da frota de satélite _Dove_ e o instrumento _SuperDove_.
  ] <projetos-paralelos> // Parágrafo de sobre aquisição de imagens no Planet
  #post-it(
    [Acabei usando landsat 9 para pegar a banda SWIR e compor o índice de NDBI pro RF, mas não acho que ele seja estritamente necessário.]
  ) <projetos-paralelos> // Bandas utilizadas

== Análise de Uso e Cobertura do Solo
    Os dados de LULC foram analisados em intervalos de cinco anos, de 1985 até 2025, resultando na análise de 9 anos (1985, 1990, 1995, 2000, 2005, 2010, 2015, 2020, 2025). Esse intervalo de resolução temporal permite a análise de mudanças estruturais na paisagem em escalas de tempo maiores sem perder a capacidade de diferenciação estrutural, e reduz a demanda computacional necessária para análise das métricas da paisagem @morales2026.
    #[// Apud
      - Alta autocorrelação temporal e diferenciação estrutural limitada à nível de paisagem (#ref([\@kennedy2018]))
      - Esse intervalo espacial permite a análise em análises de fragmentação e conectividade, onde mudanças estruturais na paisagem ocorrem geralmente em maiores escalas de tempo. (#ref([\@song2018 \@vogelmann2012 \@winkler2021]))] <nota>

    As análises de uso e cobertura do solo foram realizadas utilizando a métrica de proporção da paisagem (PLAND), que calcula a porcentagem de área que cada classe de uso e cobertura ocupa na paisagem, por meio da biblioteca _landscapemetrics_ @landscapemetrics, versão 2.2.1, em ambiente virtual R, versão 4.5.2.

    Os rasters originais (WGS84, pixel nominal de 30 m) foram reprojetados para o sistema UTM SIRGAS 2000 zona 23S (EPSG:31983) pelo método do vizinho mais próximo, necessário para que áreas e distâncias fossem calculadas em unidades métricas. Como consequência, o pixel reprojetado difere do valor nominal de 900 m², e todas as áreas reportadas devem ser calculadas a partir da resolução do raster projetado, e não de uma área de pixel fixa.


  === Reclassificação
    Para simplificar a análise em classes representativas de cada uso e cobertura, as classes presentes na área do estudo da Coleção 11 do MapBiomas foram reclassificadas. A @id-reassign apresenta as reclassificações realizadas.

    As classes de campo alagado e área pantanosa; formação campestre e afloramento rochoso foram classificadas em uma única classe de formação campestre.
    O único cultivo que possuia uma classe própria foi a Soja, que foi agrupada com as outras Lavouras Perenes. // Talvez reagrupar tudo em uma única lavoura.

    #id_reassign <id-reassign> // Tabela de reclassificação (vide table.ytp)



== Análise da dinâmica florestal
  A análise da dinâmica florestal foi feita com base na metodologia utilizada por #prose(<morales2026>).
  Considerando que a cobertura florestal nunca é homogênea, e diferentes manchas de floresta podem se encontrar em diferentes estágios de sucessão, em cada ano da série histórica foram observados os eventos que ocorreram em cada remanescente de floresta, dado o ano ($t_n$) e o ano imediatamente anterior ($t_{n-1}$). Considerou-se floresta estável quando há presença de floresta em $t_n$ e $t_{n-1}$; Ganho florestal foi definido como a presença de floresta em $t_n$ e a ausência de floresta em $t_{n-1}$; e Perda Florestal como a ausência de floresta em $t_n$ e a presença de floresta em $t_{n-1}$.

  Dessa maneira, primeiramente foram gerados mapas binários de cobertura florestal ($1="floresta", 0="não floresta"$), e subsequentemente, cada píxel de cada raster da série histórica foi categorizado conforme as fórmulas _abaixo_. #nota([Ver como citar equações concatenadas (Eq.1-3)])), utilizando a biblioteca virtual _terra_, versão 1.9-50, em linguagem R, versão 4.5.2. O pacote _terra_ fornece métodos para análise e manipulação de dados espaciais em vetor e raster @hijmans2020. #[Incluir versão do R e terra]<citation-needed>


  #event_stable <estavel>
  #event_gain <ganho>
  #event_loss <perda>

  A cobertura florestal em 1985 foi definida como 100% floresta _persistente_, devido à impossibilidade de aplicar a metodologia em anos anteriores, dado que é o primeiro ano disponível, de modo que o primeiro intervalo analisado é 1985–1990. Como não é possível afirmar que todos os fragmentos florestais consistem em floresta primária ou avançada, considerou-se _Floresta Persistente_ a cobertura florestal em todo ano subsequente a 1985, e adotou-se o termo _Floresta em Regeneração_ para remanescentes de floresta que resultam do _ganho_ florestal.

  Além disso, para analisar o padrão de desmatamento florestal na região analisada, foi identificado se o desmatamento ocorreu em floresta persistente ou regenerativa, permitindo identificar a proporção dessas duas classes de cobertura florestal anualmente. Para tal cálculo, utilizou-se as seguintes fórmulas, também com o pacote _terra_:

  #persistent_loss <perda-persistente>
  #regenerating_loss <perda-regeneração>

  Como a floresta persistente é definida como a floresta de 1985 que permanece até o ano analisado, a floresta em regeneração corresponde a toda a floresta restante, isto é, a resultante de ganhos em qualquer intervalo anterior. Por isso, a perda em floresta em regeneração foi calculada como a perda em pixels que não eram floresta persistente em $t_(n-1)$, de modo que perda persistente e perda em regeneração somam a perda total. As áreas foram calculadas a partir da área real de cada célula (função `cellSize` do pacote _terra_), pois os rasters estão em coordenadas geográficas e o pixel de "30 m" ocupa cerca de 845 m² na área de estudo.

  Então em cada ponto da série foi analizada a proporção entre floresta _estável, perdida_ e _ganha_, a proporção de desmatamento florestal em floresta _persistente_ e em _regeneração_, e a proporção de floresta _persistente_ e _em regeneração_ na área total.

== Análise da estrutura funcional das manchas florestais
  Para a análise das manchas, em cada classe de Uso e Cobertura do Solo foram calculados o número de manchas (NP), a área da mancha (AREA, em hectares) e a área média (AREA_MN), a proporção da classe na paisagem (PLAND), a porcentagem de área-núcleo (CPLAND), a complexidade do formato da mancha por meio do índice de forma (SHAPE), e a distância euclidiana ao vizinho mais próximo (ENN). A agregação das classes foi caracterizada pelo índice de agregação (AI), pelo índice de aglutinação (CLUMPY) e pela contiguidade média (CONTIG_MN); em escala de paisagem foram calculados NP e AI. As métricas foram calculadas com o pacote _landscapemetrics_ @landscapemetrics, versão 2.2.1, em ambiente R, versão 4.5.2, definindo manchas pela regra de oito vizinhos (_queen's case_, `directions = 8`).
    #nota([Confirmar que o `resultado_brutos.csv` foi gerado com `directions = 8` (o script `metrics_morales.r` assim indica, e é o padrão do pacote). Em conversa anterior, a regra foi descrita como _rook_; se for esse o caso, a descrição acima deve ser corrigida. Reportar a sensibilidade de NP, AI e ENN à regra de vizinhança, que altera diretamente a contagem de manchas.])
    #nota([Incluir referências de AI (He et al., 2000), CLUMPY (Eidenshink, 1992; McGarigal et al., 2023, FRAGSTATS) e SHAPE (Patton, 1975) no `refs.bib`.]) <citation-needed>

  Essas métricas de paisagem permitem inferir a mudança espaço temporal da paisagem florestal no contexto de ecologia da paisagem. Ao analisar a quantidade e área de fragmentos ao longo do tempo, podemos inferir possíveis mudanças na riqueza, fragmentação e capacidade de suporte dos fragmentos de abrigar espécies @lausch2015.

  As manchas florestais foram classificadas em cinco grupos (< 10ha, 10-60ha, 60-180ha, 180-400ha, >400ha) com base na área, de acordo com sua possível capacidade de suporte funcional para morcegos. #nota("Tem que melhorar esse texto").


  === Shape Index
  O índice de forma da mancha (_shape index_) é calculado pelo _landscapemetrics_ como $"SHAPE" = 0,25 dot p slash sqrt(a)$, em que $p$ é o perímetro (m) e $a$ é a área (m²) da mancha, isto é, a razão entre o perímetro observado e o perímetro de um quadrado de mesma área. É, portanto, uma medida adimensional de complexidade de formato, igual a 1 para um quadrado e crescente sem limite à medida que o formato se torna mais irregular, e permite inferir o potencial de efeito de borda sobre o fragmento.

    Como o raster tem resolução de cerca de 30 m, a menor mancha possível corresponde a um pixel (0,083 ha) e a menor ENN possível é a distância entre pixels separados por um pixel vazio (\~57,7 m). Por isso, as distribuições de ENN assumem poucos valores discretos, e foram preferidas médias e proporções de manchas abaixo de um limiar (≤ 100 m e ≤ 200 m) às medianas.



#[== Reconstrução de mapas de uso e cobertura do solo em resolução 3x3 por meio das imagens do PlanetScope
#nota([
Acredito que essa parte está bem adiantada. Já tenho o código para alguns modelos, e só seria necessário roda-los nas imagens de satélite finais, que pretendo produzir por meio de composição de mosaico, utilizando várias imagens mensais, assim que definir como será a análise de serviços ecossistêmicos.
])

Para a classificação do Uso e Cobertura de Terra na resolução de 3 metros, foram testados dois modelos de classificação: um supervisionado e um não supervisionado. Ambos foram utilizados na mesma imagem ortoretificada, com reflectância da superfície.

Ambas as análises foram realizadas utilizando a biblioteca do Python de aprendizagem de máquina _scikit-learn_, versão 1.9.0 @scikit-learn.

=== Modelo de Random Forest
// Tal análise foi realizada utilizando a biblioteca do Python _scikit-learn_, versão 1.9.0 @scikit-learn
#nota([
n_estimators=100,
criterion="gini",
max_depth=None,
min_samples_leaf=1,
min_samples_split=2,
])
Foi empregado o algoritmo de aprendizado de máquina Random Forest para a classificação por meio das bandas vermelha, verde, azul, próxima ao infravermelho (NIR), nova borda vermeda, verde I, azul costal e amarelo do instrumento _SuperDove_, além dos índices NDVI (_Normalized Difference Vegetation  Index_), NDBI (_Normalized Difference Built-up Index_) e NDWI (_Normalized Difference Water Index_), em um raster multibandas. #highlight([Para construção do NDBI, a foi utilizado o Landsat 9.])


/* Talvez seja necessário ground Truth. */

=== Modelo de Mistura Gaussiana com Inferêcia Bayesiana Variacional
#nota([Esse é um modelo mais complicado que a IA criou uma pipeline de análise. Foi uma coisa que eu explorei mais de curiosidade após ler o aritgo de #cite(<le2025>, form: "prose"), e não sei onde e como encaixaria na tese ou no artigo da disciplina. Mas de qualquer jeito deixo aqui.])

// Tal análise foi realizada pelo biblioteca do Python _scikit-learn_, versão 1.9.0 @scikit-learn
Foi utilizado um modelo de classificação não supervisionado, foi utilizado um Modelo de Mistura Gaussiana com Inferência Bayesiana Variacional #abrev([_Variational Bayesian Gaussian Mixture_ - VBGMM]), que já apresentou sucesso na classificação de paisagens heterogênenas com distintos cultivos e usos e cobertura de terra, em diferentes partes do mundo @le2025.

==== Pós classificação
#nota([Considerando os resultados dos modelos, acredito que pode ser necessário fazer alguns ajustes manuais aos rasters de LULC finais, mas acho necessário decidir o a pergunta/foco de serviços ecossistêmicos para o fazer o ajuste fino em acordo.])
] <projetos-paralelos> // Parágrafos sobre classificação das imagens 3m via RF, VBGMM e pós classificação

#[ === InVEST Suite
  #nota([
    Originalmente pensei em avaliar serviços ecossistêmicos utilizando cada célula como proxy. Mas o pensamento evoluiu a medida que lí sobre o tema, e o que vem a seguir é o que eu tenho pensado em fazer para a avaliação de serviços ecossistêmicos, no entanto, nada está feito:
  ])

  A suite de modelos do InVEST (_Integrated Valuation of Ecosystem Services and Tradeoffs_) é um conjunto de modelos para mapeamento e avaliação de serviços ecossistêmicos. A suite consiste de 26 modelos. Iniciando no projeto de pesquisa fiz uma análise preliminar dos 23 modelos, restando 13 que julguei interessantes para pontinha. A @fig-exclusion mostra os modelos, critérios de julgamento para exclusão, e modelos restantes.
  #figure(image("images/methods/InVEST_exclusion.png", width: 80%), caption: [Modelos do Invest e avaliação preliminar.]) <fig-exclusion>
  Dos 13 modelos restantes, dei uma debruçada no manual da suite, coletei o que de dado é necessário para rodar cada modelo, o que pode ser encontrado em anexo no material suplementar desse relatório.

  ==== Avaliação de Qualidade de Habitat e modelo de Risco de Habitat
  O modelo de qualidade modela a ualidade e raridade de habitats na paisagem como proxy para biodiversidade. Já o modelo de risco modela os riscos cumulativos à habitats e espécies por atividades humanas, e explora suas consequências.
  Em comparação ao de qualidade de habitat, o modelo HRA é melhor para ver o risco atual e futuro que as atividades humanas representam para priorizar decisões de manejo.

  #nota([Enquanto não exatamente relacionado à serviços ecossistêmicos, esse é um modelo que está prensente na suite do InVEST que eu acho que pode ser interessante para embasar algumas escolhas e estudos futuros pra área. Já rodei os dados de teste para garantir que consigo rodar o modelo na minha máquina.])

  O modelo de avaliação de risco de habitat do inVEST possibiita a avaliação do risco cumulativo que atividades humanas representam para habitats, e permite explorar as consequências para a entrega de serviços ecossistêmicos e biodiversidade.
  O modelo incorpora duas dimensões de informação para calcular risco ou impacto sobre componentes do ecossistema. Essas dimensões são exposiçao e consequência @fig-1.
  #figure(image("images/risk_plot.jpg")) <fig-1>

  *Exposição* é o grau no qual um habitat experiênica um estressor, dado a efetividade das práticas de manejo. \
  *Consequência* é a resposta específica daquele habitat a determinada exposição. Consequência incorpora a sensibilidade de cada habitat aos efeitos de um estressor, e a resiliência, ou habilidade do habitat de resistir ou recuperar de um extressor à qual está sendo exposto.

  #nota([
    Para embasar os pesos, além de um processo participativo com a comunidade, pensei em utilizar da análise de fragmentação/mudança do uso e cobertura do solo.])

  Para basear as escolhas dos pesos de exposição e consequência, a série histórica foi analisada visualmente, e foram feitas as análises das seguintes métricas da paisagem #highlight([Edge Density, Mean Patch Area, Core Area Index, Euclidian Nearest-Neighbor]).
  As análises foram realizadas em ambiente virtual no R (versão 4.5.2) utilizando a biblioteca landscapemetrics @landscapemetrics, versão 2.2.1.

  - Densidade da Borda (_Edge Density_): Padroniza a borda para uma unidade em área que facilita a comparação entre paisagens de diferetentes tamanhos;
  - Tamanho médio da mancha (_Mean Patch Area_): representa a função do número de manchas na classe, e a área total da classe;
  - Índice de Área do Núcleo (_Core Area Index_): quantifica o quanto da mancha é composto da área de núcleo, definida pelo #highlight([TEM QUE DE DEFINIR O BUFFER]) buffer que desigina a área de borda;
  - Vizinho mais próximo euclidiano (Euclidian nearest-neighbor): é a distância (m) de uma mancha para a mancha de mesmo tipo mais próxima.

  ==== Scenario Generator: Proximity Based
  Da mesma forma como os modelos de avaliação de qualidade e risco, o modelo de gerador de cenários não está relacionado com serviços ecossistêmicos, mas pode ser uma ferramenta interessante para o trabalho na parte de formação de formação de cenários (@cenarios).

  ==== Modelos de _Carbon Sequestration and Storage_ e _Forest Carbon Edge Effect_
  São dois modelos que medem o estoque e sequestro de carbono, o segundo levando o efeito de borda em florestas tropicais, segundo o método descrito em #prose(<chaplin-kramer2015a>).
  Acredito que dados de radar podem ser utilizados para estimar a quantidade de biomassa acima do solo, e acredito já ter visto dados sobre a biomassa abaixo do solo (raizes) para o cerrado sendo estimadas, que poderia ser utilizada como um proxy.

  ==== Modelos relacionados a bacia hidrográfica: Annual Water Yield, Nutrient Delivery Ratio, Sediment Delivery Ratio e Seasonal Water Yield <modelos_bacias>
  O quilombo de pontinha está inserido integralmente na Bacia do Rio São Francisco, e na Bacia do Rio Paraopeba, tocando marginalmente na sub bacia do Ribeirão Cipó (@bacias), segundo o #prose(<ibge2021>).
  #figure(image("images/methods/bacias.png", width:50%), caption: [Pontinha num contexto de bacias.]) <bacias>

  - O modelo de *Annual Water Yield* estima as relativas contribuições do rendimento de água por diferentes partes da paisagem para a bacia e sub bacias, fugindo um pouco do escopo que pretendia.
  - O modelo *Seasonal Water Yield* estima os esforços com foco em temporadas (seca, chuva), e a acho que pode ser utilizado fora de um contexto de drenagem de bacias. #highlight([Parece o mais promissor]).
  - *Nutrient Delivery Ratio e Sediment Delivery Ratio* mapeia o movimento de nutrientes e sedimentos em bacias e seus transportes a jusante nos cursos d'agua. Também são realizados a  nível de bacia, também fugindo um pouco da escala de Pontinha.



  ==== Crop production percentile e regression
  Estimam o rendimento e o valor de nutrientes de diferentes culturas de acorco com o raster de uso e cobertura do solo e não se encaixam com o propósito da pesquisa.

  ==== Modelo de polinização, qualidade cênica <polinização>
  - O modelo de polinização é calibrado apenas para abelhas, não podendo ser para o Pequi. No entando, poderia ser utilizado para medir a contribuição da área ocupada do quilombo para pastagem e cultivos no entorno.


  e o de qualidade cênica não acho que é relevante.

  == Modelagem conectividade funcional para polinizadores do Pequi.
  Encontrei alguns artigos sobre polinização do pequi @dias2017  @amaral2018 @collevatti2010, e alguns artigos sobre a movimentação de morcegos na paisagem @aguiar2014 e efeitos de mudança de habitat sobre morcegos @deoliveira2017,
  e mudanças climáticas sobre o pequi @silva2019 @vitorino2020.








  // == Reconstrução dos processos (licitações da terra)
  // opicional, caso alguem queira entrar.
] <projetos-paralelos>

#[== Cenários<cenarios>
  // @borjeson2006
  // #ideia(Como a visão de mundo afeta a exploração territorial dos cenários? Devemos nos permitir)
  #nota([Essa parte do meu projeto ainda não está definida, mas acredito que seja possível encaixar algum elemento de sócio, criar cenários participativos por meio de entrevistas/questionários. De qualquer forma, abaixo está o que eu pensei a respeito:])

  - Resiliência frente à mudanças climáticas;
  - Como a regularização fundiária poderia mudar o cenário do Território Quilombola de Pontinha?
  - Utilizar o mapa de 1985 como linha de base para medir algum processo.
] <projetos-paralelos>


#bibliography("../refs.bib", style: "apa")<skip>

```


**Tool Call: typst compile main.typ /tmp/out.pdf 2>&1 | head -20**
Status: Completed

```
error: unexpected underscore
   ┌─ chapters/3.results.typ:46:243
   │
46 │   Figuras e valores desta seção foram regerados após a correção de dois erros nos scripts: áreas calculadas como nº de pixels × 900 m² em raster lon/lat (célula real ≈ 845 m²; as áreas estavam 6,5% acima) e `Perda regeneração = Perda × Ganho`$_(n-1)$, que ignora floresta regenerada em intervalos anteriores. A Eq. 5 do artigo de referência tem a mesma formulação, então a definição usada aqui (`Perda` × (1 − `Persistente`$_(n-1)$)) difere dela e deve ser descrita nos Métodos.
   │                                                                                                                                                                                                                                                    ^

  while including `chapters/3.results.typ` at main.typ:95:1
    include "chapters/3.results.typ"

error: unexpected underscore
   ┌─ chapters/3.results.typ:46:424
   │
46 │   Figuras e valores desta seção foram regerados após a correção de dois erros nos scripts: áreas calculadas como nº de pixels × 900 m² em raster lon/lat (célula real ≈ 845 m²; as áreas estavam 6,5% acima) e `Perda regeneração = Perda × Ganho`$_(n-1)$, que ignora floresta regenerada em intervalos anteriores. A Eq. 5 do artigo de referência tem a mesma formulação, então a definição usada aqui (`Perda` × (1 − `Persistente`$_(n-1)$)) difere dela e deve ser descrita nos Métodos.
   │                                                                                                                                                                                                                                                                                                                                                                                                                                         ^

  while including `chapters/3.results.typ` at main.typ:95:1
    include "chapters/3.results.typ"
```

## Assistant

Errei ao misturar matemática do LaTeX no modo texto do Typst. Corrijo com `$...$` do Typst.

**Tool Call: dissertação/chapters/3.results.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/3.results.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ": *

// acurácia não é tão bom, melhor intersection reunion, f1 score, precision

= Resultados
== Composição da paisagem e mudança no uso e cobertura do solo
A paisagem de estudo, com 148.091 ha, passou por uma reorganização expressiva entre 1985 e 2025 (@LULC-analysis). A cobertura de formação florestal declinou de 22,79% (33.746,22 ha) para 13,72% (20.317,61 ha), uma redução de 39,8%. Quase toda a queda ocorreu no primeiro intervalo: a formação florestal passou a 16,58% em 1990 e a 14,98% em 1995, e a partir de 2000 variou entre 13,0% e 14,1% da paisagem.

A silvicultura foi a principal mudança de uso da terra. Sua área cresceu cerca de 16 vezes, de 0,54% (807,65 ha) em 1985 para 8,66% (12.821,78 ha) em 2025, com a maior parte da expansão entre 2005 e 2015. A pastagem, classe matricial da paisagem, variou entre 55,8% e 65,2% ao longo da série, com pico em 1995 e redução para 56,5% em 2025.

Somadas, as formações florestal e savânica, que representam a vegetação nativa arbórea, ocupavam 31,2% da paisagem em 1985, 21,8% em 1990 e 19,2% em 1995. Desde então a proporção se manteve entre 19,0% e 20,9%, valor que se mantém em 2025 (20,5%).

// #figtable(
  caption: [Proporção (%) de cada classe de uso e cobertura do solo na paisagem de Pontinha em anos selecionados. Demais classes (água, mineração e lavouras) não são apresentadas.],
  columns: (auto, auto, auto, auto, auto, auto),
  headers: ([*Classe*], [*1985*], [*1995*], [*2005*], [*2015*], [*2025*]),
  [Formação florestal], [22,79], [14,98], [13,49], [13,85], [13,72],
  [Formação savânica], [8,39], [4,21], [6,00], [6,46], [6,80],
  [Formação campestre], [8,95], [8,93], [9,55], [8,82], [7,64],
  [Silvicultura], [0,54], [3,03], [3,76], [7,98], [8,66],
  [Pastagem], [55,84], [65,23], [62,96], [57,91], [56,48],
  [Área urbanizada], [2,42], [2,22], [1,92], [1,97], [2,20],
) <tab-composicao>

#figure(image("images/results/LULC_analysis.png"), caption: [Evolução da composição da paisagem de Pontinha (1985–2025), em proporção da área total (%).]) <LULC-analysis>

#nota([
  A transição 1985–1990 é a maior do período: formação florestal −27%, formação savânica −37%, pastagem +13%. Antes de submeter, verificar essa transição nos mapas anuais da Coleção 11 do MapBiomas, para descartar uma descontinuidade de classificação nos primeiros anos da série. Todas as tendências calculadas sobre 1985–2025 herdam esse intervalo.
])

== Dinâmica da floresta
A perda florestal foi maior no início da série. Ela diminuiu de 109,4 km² no intervalo 1985–1990 (32% dos 337,5 km² de floresta existentes em 1985) para 12,1 km² no intervalo 2020–2025, enquanto o ganho florestal variou entre 11,7 e 28,4 km² por intervalo (@forest-dinamics). A floresta persistente, presente desde 1985, reduziu-se continuamente de 92,9% da cobertura florestal em 1990 para 58,7% em 2025, e a floresta em regeneração, que resulta de ganhos posteriores a 1985, passou de 7,1% para 41,3%, ou 84 km² em 2025.

Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).

A perda passou a atingir cada vez mais a floresta em regeneração. A fração da perda que incidiu sobre floresta em regeneração foi nula em 1990, quando toda a floresta era persistente por definição, e aumentou continuamente para 31% em 2000, 54% em 2010 e 73% em 2025. Essa inversão acompanha o aumento da participação da floresta em regeneração no estoque florestal, e portanto não indica, por si só, que a floresta regenerada seja suprimida preferencialmente. Para isso, seria necessário comparar a taxa de perda de cada categoria em relação à sua área disponível no início do intervalo. Por exemplo, no intervalo 2020–2025, a perda foi de 3,2 km² sobre 122 km² de floresta persistente (2,6%) e de 8,9 km² sobre 81 km² de floresta em regeneração (10,9%), uma taxa cerca de quatro vezes maior.

#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>

#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>


#nota([
  Figuras e valores desta seção foram regerados após a correção de dois erros nos scripts: áreas calculadas como nº de pixels × 900 m² em raster lon/lat (célula real ≈ 845 m²; as áreas estavam 6,5% acima) e Perda em regeneração $=$ Perda $times$ Ganho$_(n-1)$, que ignora floresta regenerada em intervalos anteriores. A Eq. 5 do artigo de referência tem a mesma formulação, então a definição usada aqui (Perda $times$ (1 $-$ Persistente$_(n-1)$)) difere dela e deve ser descrita nos Métodos.
])

== Estrutura das manchas florestais
O número de manchas florestais aumentou levemente, de 2.438 em 1985 para 2.510 em 2025. Já a distribuição de tamanho mudou de forma marcante. As manchas com mais de 400 ha passaram de 11 para 4, e a sua participação na área florestal caiu de 41,6% para 11,2% (@patches). A maior mancha florestal reduziu-se de 3.436 ha (1985) para 785 ha (2025), e a área ocupada pelas manchas acima de 400 ha caiu de cerca de 14.040 ha para cerca de 2.270 ha.

Em paralelo, a área florestal se deslocou para classes de menor tamanho. As manchas menores que 10 ha, que correspondem a 86–87% de todas as manchas em todos os anos, passaram de 12,6% para 21,5% da área florestal, enquanto as classes de 10–60 ha e 60–180 ha ganharam participação. Essa redistribuição indica fragmentação das manchas grandes, e não apenas perda de área.

// #figtable(
//   caption: [Número de manchas e proporção da área florestal por classe de tamanho, em 1985, 2010 e 2025.],
//   columns: (auto, auto, auto, auto, auto, auto),
//   headers: ([*Classe de área*], [*Manchas 1985*], [*Manchas 2025*], [*Área 1985 (%)*], [*Área 2010 (%)*], [*Área 2025 (%)*]),
//   [< 10 ha], [2.119], [2.170], [12,6], [22,2], [21,5],
//   [10–60 ha], [243], [277], [17,0], [31,1], [31,4],
//   [60–180 ha], [43], [47], [11,8], [25,0], [22,8],
//   [180–400 ha], [22], [12], [17,0], [11,5], [13,2],
//   [> 400 ha], [11], [4], [41,6], [10,2], [11,2]
// ) <tab-manchas>

#figure(image("images/results/patches.png"), caption: [Número de manchas florestais por classe de área (a, b) e proporção da área florestal ocupada por cada classe (c), 1985–2025. O painel b amplia as classes de maior área.]) <patches>

Quanto à forma, as manchas maiores são também mais recortadas. O índice de forma médio foi de cerca de 1,6 nas manchas menores que 10 ha, e de 6,4 a 8,1 nas manchas maiores que 400 ha. A forma ponderada pela área das manchas florestais caiu de 5,5 para 3,4, o que indica que os remanescentes grandes e complexos foram substituídos por manchas mais simples.

O isolamento das manchas menores (< 10 ha) aumentou entre 1985 e 2000. A distância média ao vizinho mais próximo passou de 141 m para 173 m em 2000 e recuou para 160 m em 2025. A proporção de manchas com vizinho a até 200 m caiu de 80,7% (1985) para 71,2% (2000) e recuperou-se parcialmente para 75,7% (2025), sem retornar ao nível inicial. Já a agregação da floresta diminuiu de forma contínua: o índice de agregação (AI) caiu de 88,1% para 83,8%, e o índice de aglutinação (CLUMPY) de 0,846 para 0,813. Com apenas nove datas, essas tendências são apenas descritivas (correlação de Spearman ρ = −0,98 e −1,00).

#nota([
  As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo. Além disso, os limites de classe de tamanho usados aqui (\<10, 10–60, 60–180, 180–400 e \>400 ha) diferem dos adotados no relatório de análise (10–50, 50–100 e 100–400 ha); os valores de forma e de ENN por classe devem ser recalculados com os limites finais.
])

== Padrões nas demais classes e na paisagem
Outras classes mostraram trajetórias próprias. A formação campestre perdeu manchas de forma acentuada (de 1.631 para 518 manchas ao longo da série), enquanto a área média de cada mancha aumentou de 8 para 25 ha em 2015, o que sugere consolidação, e não fragmentação. A silvicultura passou de 55 para 296 manchas, com formas cada vez mais compactas (AI de 88,9% para 94,4%). A formação savânica apresentou aumento de AI após 1995 (de 78,3% para 81,1%), mas sem tendência estatisticamente significativa (p > 0,3).

Na escala da paisagem, o número total de manchas caiu de 7.020 em 1985 para 5.714 em 1995 e voltou a subir para 6.434 em 2025 (+12,6% desde 1995). A agregação da paisagem aumentou entre 1995 e 2005 (AI de 89,8% para 92,0%) e voltou a cair para 90,9% em 2025, indicando que a matriz se tornou novamente mais fragmentada após 2005.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


**Tool Call: typst compile main.typ /tmp/out.pdf 2>&1 | head -20**
Status: Completed

```
error: unexpected underscore
   ┌─ chapters/3.results.typ:46:252
   │
46 │   Figuras e valores desta seção foram regerados após a correção de dois erros nos scripts: áreas calculadas como nº de pixels × 900 m² em raster lon/lat (célula real ≈ 845 m²; as áreas estavam 6,5% acima) e Perda em regeneração $=$ Perda $times$ Ganho$_(n-1)$, que ignora floresta regenerada em intervalos anteriores. A Eq. 5 do artigo de referência tem a mesma formulação, então a definição usada aqui (Perda $times$ (1 $-$ Persistente$_(n-1)$)) difere dela e deve ser descrita nos Métodos.
   │                                                                                                                                                                                                                                                             ^

  while including `chapters/3.results.typ` at main.typ:95:1
    include "chapters/3.results.typ"

error: unexpected underscore
   ┌─ chapters/3.results.typ:46:437
   │
46 │   Figuras e valores desta seção foram regerados após a correção de dois erros nos scripts: áreas calculadas como nº de pixels × 900 m² em raster lon/lat (célula real ≈ 845 m²; as áreas estavam 6,5% acima) e Perda em regeneração $=$ Perda $times$ Ganho$_(n-1)$, que ignora floresta regenerada em intervalos anteriores. A Eq. 5 do artigo de referência tem a mesma formulação, então a definição usada aqui (Perda $times$ (1 $-$ Persistente$_(n-1)$)) difere dela e deve ser descrita nos Métodos.
   │                                                                                                                                                                                                                                                                                                                                                                                                                                                      ^

  while including `chapters/3.results.typ` at main.typ:95:1
    include "chapters/3.results.typ"
```

## Assistant

O erro persiste porque o subscrito `_(n-1)` ficou fora do modo matemático. Coloco a expressão inteira dentro de um único `$...$`.

**Tool Call: dissertação/chapters/3.results.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/3.results.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ": *

// acurácia não é tão bom, melhor intersection reunion, f1 score, precision

= Resultados
== Composição da paisagem e mudança no uso e cobertura do solo
A paisagem de estudo, com 148.091 ha, passou por uma reorganização expressiva entre 1985 e 2025 (@LULC-analysis). A cobertura de formação florestal declinou de 22,79% (33.746,22 ha) para 13,72% (20.317,61 ha), uma redução de 39,8%. Quase toda a queda ocorreu no primeiro intervalo: a formação florestal passou a 16,58% em 1990 e a 14,98% em 1995, e a partir de 2000 variou entre 13,0% e 14,1% da paisagem.

A silvicultura foi a principal mudança de uso da terra. Sua área cresceu cerca de 16 vezes, de 0,54% (807,65 ha) em 1985 para 8,66% (12.821,78 ha) em 2025, com a maior parte da expansão entre 2005 e 2015. A pastagem, classe matricial da paisagem, variou entre 55,8% e 65,2% ao longo da série, com pico em 1995 e redução para 56,5% em 2025.

Somadas, as formações florestal e savânica, que representam a vegetação nativa arbórea, ocupavam 31,2% da paisagem em 1985, 21,8% em 1990 e 19,2% em 1995. Desde então a proporção se manteve entre 19,0% e 20,9%, valor que se mantém em 2025 (20,5%).

// #figtable(
  caption: [Proporção (%) de cada classe de uso e cobertura do solo na paisagem de Pontinha em anos selecionados. Demais classes (água, mineração e lavouras) não são apresentadas.],
  columns: (auto, auto, auto, auto, auto, auto),
  headers: ([*Classe*], [*1985*], [*1995*], [*2005*], [*2015*], [*2025*]),
  [Formação florestal], [22,79], [14,98], [13,49], [13,85], [13,72],
  [Formação savânica], [8,39], [4,21], [6,00], [6,46], [6,80],
  [Formação campestre], [8,95], [8,93], [9,55], [8,82], [7,64],
  [Silvicultura], [0,54], [3,03], [3,76], [7,98], [8,66],
  [Pastagem], [55,84], [65,23], [62,96], [57,91], [56,48],
  [Área urbanizada], [2,42], [2,22], [1,92], [1,97], [2,20],
) <tab-composicao>

#figure(image("images/results/LULC_analysis.png"), caption: [Evolução da composição da paisagem de Pontinha (1985–2025), em proporção da área total (%).]) <LULC-analysis>

#nota([
  A transição 1985–1990 é a maior do período: formação florestal −27%, formação savânica −37%, pastagem +13%. Antes de submeter, verificar essa transição nos mapas anuais da Coleção 11 do MapBiomas, para descartar uma descontinuidade de classificação nos primeiros anos da série. Todas as tendências calculadas sobre 1985–2025 herdam esse intervalo.
])

== Dinâmica da floresta
A perda florestal foi maior no início da série. Ela diminuiu de 109,4 km² no intervalo 1985–1990 (32% dos 337,5 km² de floresta existentes em 1985) para 12,1 km² no intervalo 2020–2025, enquanto o ganho florestal variou entre 11,7 e 28,4 km² por intervalo (@forest-dinamics). A floresta persistente, presente desde 1985, reduziu-se continuamente de 92,9% da cobertura florestal em 1990 para 58,7% em 2025, e a floresta em regeneração, que resulta de ganhos posteriores a 1985, passou de 7,1% para 41,3%, ou 84 km² em 2025.

Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).

A perda passou a atingir cada vez mais a floresta em regeneração. A fração da perda que incidiu sobre floresta em regeneração foi nula em 1990, quando toda a floresta era persistente por definição, e aumentou continuamente para 31% em 2000, 54% em 2010 e 73% em 2025. Essa inversão acompanha o aumento da participação da floresta em regeneração no estoque florestal, e portanto não indica, por si só, que a floresta regenerada seja suprimida preferencialmente. Para isso, seria necessário comparar a taxa de perda de cada categoria em relação à sua área disponível no início do intervalo. Por exemplo, no intervalo 2020–2025, a perda foi de 3,2 km² sobre 122 km² de floresta persistente (2,6%) e de 8,9 km² sobre 81 km² de floresta em regeneração (10,9%), uma taxa cerca de quatro vezes maior.

#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>

#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>


#nota([
  Figuras e valores desta seção foram regerados após a correção de dois erros nos scripts: áreas calculadas como nº de pixels × 900 m² em raster lon/lat (célula real ≈ 845 m²; as áreas estavam 6,5% acima) e $"Perda reg."_n = "Perda"_n times "Ganho"_(n-1)$, que ignora floresta regenerada em intervalos anteriores. A Eq. 5 do artigo de referência tem a mesma formulação, então a definição usada aqui ($"Perda"_n times (1 - "Persistente"_(n-1))$) difere dela e deve ser descrita nos Métodos.
])

== Estrutura das manchas florestais
O número de manchas florestais aumentou levemente, de 2.438 em 1985 para 2.510 em 2025. Já a distribuição de tamanho mudou de forma marcante. As manchas com mais de 400 ha passaram de 11 para 4, e a sua participação na área florestal caiu de 41,6% para 11,2% (@patches). A maior mancha florestal reduziu-se de 3.436 ha (1985) para 785 ha (2025), e a área ocupada pelas manchas acima de 400 ha caiu de cerca de 14.040 ha para cerca de 2.270 ha.

Em paralelo, a área florestal se deslocou para classes de menor tamanho. As manchas menores que 10 ha, que correspondem a 86–87% de todas as manchas em todos os anos, passaram de 12,6% para 21,5% da área florestal, enquanto as classes de 10–60 ha e 60–180 ha ganharam participação. Essa redistribuição indica fragmentação das manchas grandes, e não apenas perda de área.

// #figtable(
//   caption: [Número de manchas e proporção da área florestal por classe de tamanho, em 1985, 2010 e 2025.],
//   columns: (auto, auto, auto, auto, auto, auto),
//   headers: ([*Classe de área*], [*Manchas 1985*], [*Manchas 2025*], [*Área 1985 (%)*], [*Área 2010 (%)*], [*Área 2025 (%)*]),
//   [< 10 ha], [2.119], [2.170], [12,6], [22,2], [21,5],
//   [10–60 ha], [243], [277], [17,0], [31,1], [31,4],
//   [60–180 ha], [43], [47], [11,8], [25,0], [22,8],
//   [180–400 ha], [22], [12], [17,0], [11,5], [13,2],
//   [> 400 ha], [11], [4], [41,6], [10,2], [11,2]
// ) <tab-manchas>

#figure(image("images/results/patches.png"), caption: [Número de manchas florestais por classe de área (a, b) e proporção da área florestal ocupada por cada classe (c), 1985–2025. O painel b amplia as classes de maior área.]) <patches>

Quanto à forma, as manchas maiores são também mais recortadas. O índice de forma médio foi de cerca de 1,6 nas manchas menores que 10 ha, e de 6,4 a 8,1 nas manchas maiores que 400 ha. A forma ponderada pela área das manchas florestais caiu de 5,5 para 3,4, o que indica que os remanescentes grandes e complexos foram substituídos por manchas mais simples.

O isolamento das manchas menores (< 10 ha) aumentou entre 1985 e 2000. A distância média ao vizinho mais próximo passou de 141 m para 173 m em 2000 e recuou para 160 m em 2025. A proporção de manchas com vizinho a até 200 m caiu de 80,7% (1985) para 71,2% (2000) e recuperou-se parcialmente para 75,7% (2025), sem retornar ao nível inicial. Já a agregação da floresta diminuiu de forma contínua: o índice de agregação (AI) caiu de 88,1% para 83,8%, e o índice de aglutinação (CLUMPY) de 0,846 para 0,813. Com apenas nove datas, essas tendências são apenas descritivas (correlação de Spearman ρ = −0,98 e −1,00).

#nota([
  As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo. Além disso, os limites de classe de tamanho usados aqui (\<10, 10–60, 60–180, 180–400 e \>400 ha) diferem dos adotados no relatório de análise (10–50, 50–100 e 100–400 ha); os valores de forma e de ENN por classe devem ser recalculados com os limites finais.
])

== Padrões nas demais classes e na paisagem
Outras classes mostraram trajetórias próprias. A formação campestre perdeu manchas de forma acentuada (de 1.631 para 518 manchas ao longo da série), enquanto a área média de cada mancha aumentou de 8 para 25 ha em 2015, o que sugere consolidação, e não fragmentação. A silvicultura passou de 55 para 296 manchas, com formas cada vez mais compactas (AI de 88,9% para 94,4%). A formação savânica apresentou aumento de AI após 1995 (de 78,3% para 81,1%), mas sem tendência estatisticamente significativa (p > 0,3).

Na escala da paisagem, o número total de manchas caiu de 7.020 em 1985 para 5.714 em 1995 e voltou a subir para 6.434 em 2025 (+12,6% desde 1995). A agregação da paisagem aumentou entre 1995 e 2005 (AI de 89,8% para 92,0%) e voltou a cair para 90,9% em 2025, indicando que a matriz se tornou novamente mais fragmentada após 2005.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


**Tool Call: typst compile main.typ /tmp/out.pdf 2>&1 | head -20**
Status: Completed

Command executed successfully.

## Assistant

Sim, a definição se aplica aos seus scripts, e apliquei as correções. O Typst compila sem erros, e rodei os três scripts corrigidos num diretório temporário para testá-los.

## A definição de floresta persistente

Seu script já implementa a definição do artigo. `persistent_prev` começa como a floresta de 1985, e `persistent_current <- persistent_prev * forest_current` mantém só os pixels de 1985 que continuam florestais. O artigo confirma isso: "the remaining forest cover of 1986 in each subsequent year is referred to as Persistent Forest", e a floresta regenerada vem do ganho. Logo, toda floresta que não é persistente é regenerante por definição, e o erro 2 se confirma.

A Eq. 5 do artigo, `Perda regeneração = Perda × Ganho(n-1)`, tem a mesma lacuna que o seu código. Se a floresta regenerada de um intervalo sobrevive ao seguinte e é perdida depois, essa perda não entra no cálculo. A minha correção, `Perda × (1 − Persistente(n-1))`, difere da Eq. 5 do artigo, e deixei isso anotado nos Métodos e nos Resultados.

## Correções nos scripts

- **`forest_dynamics.r`:**
  - A área agora vem de `cellSize`, e não de `contagem × 0,0009`.
  - `regenerating_loss <- loss_current * (1 - persistent_prev)`.
  - Os percentuais de perda são calculados sobre a perda total.
  - Adicionei duas verificações: `estável + ganho = floresta` e `perda persistente + perda regenerante = perda total`. Ambas passam.
  - Incluí `Forest_km2` e `Regenerating_km2` no `df_fig4` e exporto um CSV.
  - `gain_prev` deixou de existir.
- **`plot_fig4.r`:** o painel inferior direito agora usa floresta persistente e floresta regenerante (total menos persistente), em vez de `persistente + ganho`.
- **`forest_transitions.r`:** as áreas por classe vêm de `terra::expanse(byValue = TRUE)`. Os totais de perda batem com os da dinâmica (109,39 km² em 1990).

## O que mudou nos resultados

| | Antes | Depois |
|---|---|---|
| Perda em 1985–1990 | 116,5 km² | 109,4 km² |
| Floresta persistente em 2025 | 91% | 58,7% |
| Floresta em regeneração em 2025 | 9% | 41,3% |
| Perda em floresta em regeneração, 2025 | 49% (figura antiga) | 73% |

## O que alterei fora dos scripts

- Substituí `forest_dynamics.png` e `forest_transitions_analysis.png` em `dissertação/chapters/images/results/` pelas versões corrigidas.
- Não regravei os `.tif` de `data/raw/forest_dynamics/` nem as figuras e CSVs de `R/main/output/`. O teste escreveu só em `/tmp`, e copiei os resultados para `output/diagnostico/`.
- Rodar os scripts de verdade vai sobrescrever `regenerating_loss_*.tif` e os CSVs de transições.
- Para rodar, use `Rscript --vanilla`, porque o `renv` do `.Rprofile` trava o comando.
- No texto, atualizei a nota dos Resultados e acrescentei um parágrafo nos Métodos sobre a área real do pixel e sobre a perda em regeneração.
- Corrigi a equação em `etc/formulas.typ`.

## Duas observações

- O painel da esquerda mostra a floresta estável de cada intervalo, não a floresta persistente acumulada. A "Estável" do artigo (Eq. 1) é cumulativa, então vale deixar clara essa diferença na legenda.
- Os percentuais de destino da perda e de origem do ganho eram só contagens de pixels, e continuam iguais. As áreas em km² nessas figuras mudaram.

Quer que eu rode os scripts de verdade, sobrescrevendo os `.tif` e os CSVs?

## User

Não seria melhor reprojetar os mapas originais do MapBiomas em [@class_reclassify.r](file:///home/jpmr/Mestrado/9.%20Trabalho%20final/R/main/scripts/class_reclassify.r), para evitar quaisquer problemas advindos de diferença de projeção no futuro?

## Assistant

<thinking>
I'm weighing whether reprojecting the original MapBiomas maps in class_reclassify.r would prevent projection problems later. A single projected source of truth would keep the dynamics, transitions, metrics, and connectivity analyses consistent, and areas could come from a simple pixel count. The caveat I'm noting is that nearest-neighbour reprojection resamples the data, so pixel counts would shift.

I'm checking whether projecting the maps once, at the start, with an explicit 30 m resolution and aligned grid would be cleaner, since metrics_morales.r already reprojects with nearest-neighbour and would otherwise resample twice. I'm also noticing that the two binary forest rasters give different 1990 totals, which I need to track down.

I'm also noting that the two binary forest rasters give different 1990 totals, which I'll need to check since the pipeline would be regenerated. The earlier metrics were computed on terra's default projection, so an explicit 30 m resolution would shift the pixel areas slightly and the thesis numbers would need recomputing.

Deciding whether to answer with a design recommendation or go ahead and edit the pipeline: the edits would mean rerunning everything and overwriting existing outputs, so I'll propose the concrete changes and wait for a go-ahead. I also want to check how terra chose the resolution before I rely on it, since I'm only inferring that now. I still need to confirm whether the extent snapping and NA padding that come with reprojection change anything.

I'm now noting that the reprojection will leave NA cells around the edges and may shift class areas slightly, though landscape metrics handle NA values and PLAND denominators exclude them. I still need to write the answer in Portuguese.


</thinking>

Sim, é melhor. Hoje a mesma série existe em dois sistemas de coordenadas, e foi isso que gerou a divergência de 6,5%:

- **Dinâmica e transições:** usam os rasters em lon/lat.
- **Métricas de paisagem:** `metrics_morales.r` reprojeta para EPSG:31983 por conta própria.
- **Conectividade:** `pc_connectivity.r` reprojeta de novo, de forma independente.

Reprojetar uma vez no `class_reclassify.r` deixa uma única fonte de verdade. Todo o resto passa a ler rasters já em metros, e áreas e distâncias não dependem mais de cada script lembrar de reprojetar.

## Como fazer

1. **Reprojetar uma vez, com grade explícita.** Use `project(r, "EPSG:31983", method = "near", res = 30)`, de preferência com todas as camadas alinhadas à mesma grade (um molde com `rast(ext, res = 30, crs = ...)`). Sem `res`, o `terra` escolhe a resolução sozinho. Pela área mínima de mancha das suas métricas (0,0831 ha), ele provavelmente escolheu ≈ 28,8 m. Isso é inferência, não conferi o raster.
2. **Usar vizinho mais próximo.** Os dados são categóricos, então só `near` serve.
3. **Reprojetar antes de reclassificar,** ou depois (dá no mesmo com `near`), mas só uma vez. Os rasters dos binários de floresta devem ser derivados dos reclassificados já projetados.
4. **Tirar o `project()` de `metrics_morales.r` e `pc_connectivity.r`.** Se eles continuarem reprojetando, os dados são reamostrados duas vezes, o que é pior do que hoje.

Com pixels de exatamente 30 m, o fator `0.0009` passa a estar correto. Mesmo assim, eu manteria `cellSize` ou `expanse` nos scripts, que continuam certos se a grade mudar.

## Custos

- **As áreas mudam um pouco.** Reamostrar de uma célula de 845 m² para 900 m² com vizinho mais próximo desloca as áreas das classes em frações de ponto percentual, e os valores atuais da tese (PLAND, NP, ENN, classes de tamanho) não seriam mais exatamente os mesmos. As métricas de paisagem, a dinâmica, as transições e o PC teriam que ser rodados de novo. A conclusão qualitativa não deve mudar, mas os números sim.
- **Aparecem células NA nas bordas.** A projeção aumenta a caixa envolvente. O `landscapemetrics` ignora NA, mas confira que o PLAND usa como denominador só as células válidas.
- **Resolução nominal.** Se o dado original é de 30 m em graus, reamostrar para 30 m em metros não cria informação. Só padroniza a grade.

## Ponto a conferir

Em `binary_forest_cover/` há `binary_forestmapbiomas_*` e `binary_forestreclass_*`. Em 1990, a soma do primeiro dá 290.525 pixels (igual à classe 1 reclassificada), mas a do segundo dá 172.169. Não sei qual é a origem do segundo, e `forest_dynamics.r` usa o primeiro. Convém esclarecer isso antes de regerar os binários a partir do raster projetado.

Quer que eu edite `class_reclassify.r` com a reprojeção e ajuste os outros três scripts para ler os rasters projetados? Eu escreveria numa pasta nova, como `data/raw/5y_reclassify_utm/`, sem sobrescrever nada, e depois compararia as áreas por classe com as atuais antes de você decidir migrar.

## User

Sim, faça isso

## Assistant

<thinking>
I'm laying out a plan: first I'll inspect the current projected raster properties, the mapbiomas_5y inputs, how the binary forest rasters were generated, and the other scripts that use rasters, and look into the binary forestreclass question. Then I'll edit class_reclassify.r to write to a new 5y_reclassify_utm directory on a fixed 30 m grid, and after that I'll start on the metrics script.

I'm going to point the metrics, dynamics, transitions and connectivity scripts at the UTM reclass folder instead of reprojecting, and have forest_dynamics derive the binary forest layer in memory from those rasters (class 1). After that I'll run a test and compare the areas by class.


</thinking>

Começo inspecionando: quais rasters de entrada existem, que resolução o `project()` escolheu hoje, e como os binários de floresta foram gerados.

**Tool Call: ls data/raw/mapbiomas_5y data/raw/mapbiomas_serie | head -30; ls scripts scripts/*/ | head -60; grep -rn "binary_forest\|5y_reclassify\|mapbiomas_5y\|project(" scripts/ --include=*.r --include=*.R | grep -v "^scripts/.*#" | cut -c1-170**
Status: Completed

```
data/raw/mapbiomas_5y:
mapbiomas_1985.tif
mapbiomas_1985.tif.aux.xml
mapbiomas_1990.tif
mapbiomas_1995.tif
mapbiomas_2000.tif
mapbiomas_2005.tif
mapbiomas_2010.tif
mapbiomas_2015.tif
mapbiomas_2020.tif
mapbiomas_2025.tif

data/raw/mapbiomas_serie:
Arquivo único
mapbiomas_1985.tif
mapbiomas_1986.tif
mapbiomas_1987.tif
mapbiomas_1988.tif
mapbiomas_1989.tif
mapbiomas_1990.tif
mapbiomas_1991.tif
mapbiomas_1992.tif
mapbiomas_1993.tif
mapbiomas_1994.tif
mapbiomas_1995.tif
mapbiomas_1996.tif
mapbiomas_1997.tif
mapbiomas_1998.tif
mapbiomas_1999.tif
mapbiomas_2000.tif
scripts:
bats and polination
circuit
class_reclassify.r
conf
forest_dynamics.r
forest_transitions.r
line_graph_area_time.r
metrics_morales.r
old
pc_connectivity.r
plot_fig1.r
plot_fig4.r
plot_patches2.r
plot_patches.r
plot_ridge.r
produce_binaries.r

scripts/bats and polination/:
bat_pollination_model.R
sdm.R

scripts/circuit/:
circuit_demo.r

scripts/conf/:
LULC_analysis.png
Rplot.png
useful_objects.r

scripts/old/:
data_Extraction.r
metrics.r
outrosplots.r
plot_labeled.r
plots.R
scripts/metrics_morales.r:6:arquivos <- list.files("data/raw/5y_reclassify/", pattern = "\\.tif$", full.names = TRUE)
scripts/metrics_morales.r:12:rasters_proj <- project(rasters_serie, "EPSG:31983", method = "near")
scripts/class_reclassify.r:11:  path = "data/raw/mapbiomas_5y/",
scripts/class_reclassify.r:17:output_dir <- "data/raw/5y_reclassify"
scripts/produce_binaries.r:4:input_dir <- "data/raw/5y_reclassify"
scripts/produce_binaries.r:5:output_dir <- "data/raw/binary_forest_cover"
scripts/produce_binaries.r:20:  binary_forest <- classify(r, cbind(forest_codes, 1), others = 0)
scripts/produce_binaries.r:23:  out_name <- paste0("binary_forest", basename(file))
scripts/produce_binaries.r:27:  writeRaster(binary_forest, out_path, datatype = "INT1U", overwrite = TRUE)
scripts/old/metrics.r:12:rasters_proj <- project(rasters_serie, "EPSG:31983", method = "near")
scripts/pc_connectivity.r:235:  "data/raw/5y_reclassify/",
scripts/pc_connectivity.r:261:r_proj <- project(r_sens, "EPSG:31983", method = "near")
scripts/pc_connectivity.r:351:  r_yr_proj <- project(r_yr, "EPSG:31983", method = "near")
scripts/forest_dynamics.r:26:  "data/raw/binary_forest_cover/binary_forestmapbiomas_1985.tif",
scripts/forest_dynamics.r:27:  "data/raw/binary_forest_cover/binary_forestmapbiomas_1990.tif",
scripts/forest_dynamics.r:28:  "data/raw/binary_forest_cover/binary_forestmapbiomas_1995.tif",
scripts/forest_dynamics.r:29:  "data/raw/binary_forest_cover/binary_forestmapbiomas_2000.tif",
scripts/forest_dynamics.r:30:  "data/raw/binary_forest_cover/binary_forestmapbiomas_2005.tif",
scripts/forest_dynamics.r:31:  "data/raw/binary_forest_cover/binary_forestmapbiomas_2010.tif",
scripts/forest_dynamics.r:32:  "data/raw/binary_forest_cover/binary_forestmapbiomas_2015.tif",
scripts/forest_dynamics.r:33:  "data/raw/binary_forest_cover/binary_forestmapbiomas_2020.tif",
scripts/forest_dynamics.r:34:  "data/raw/binary_forest_cover/binary_forestmapbiomas_2025.tif"
scripts/forest_transitions.r:73:dir_reclass  <- "data/raw/5y_reclassify"
```

**Tool Call: Rscript --vanilla -e 'library(terra); r <- rast("data/raw/5y_reclassify/reclass_mapbiomas_1990.tif"); print(r); u <- project(r, "EPSG:31983", method="near"); print(u); print(res(u)); print(expanse(u, unit="m")); print(freq(u))' 2>&1 | tail -50**
Status: Completed

```
terra 1.9.50
class       : SpatRaster
size        : 1112, 1577, 1  (nrow, ncol, nlyr)
resolution  : 0.0002694946, 0.0002694946  (x, y)
extent      : -44.66388, -44.23888, -19.42948, -19.1298  (xmin, xmax, ymin, ymax)
coord. ref. : lon/lat WGS 84 (EPSG:4326)
source      : reclass_mapbiomas_1990.tif
name        : classification_1990
min value   :                   1
max value   :                  10
class       : SpatRaster
size        : 1155, 1553, 1  (nrow, ncol, nlyr)
resolution  : 28.82571, 28.82571  (x, y)
extent      : 535285.4, 580051.7, 7851482, 7884776  (xmin, xmax, ymin, ymax)
coord. ref. : SIRGAS 2000 / UTM zone 23S (EPSG:31983)
source(s)   : memory
name        : classification_1990
min value   :                   1
max value   :                  10
[1] 28.82571 28.82571
  layer       area
1     1 1481995774
  layer value   count
1     1     1  295458
2     1     2   93646
3     1     3  174636
4     1     4   30520
5     1     5 1124635
6     1     7    1446
7     1     8   42287
8     1     9    4128
9     1    10   15497
```

## Assistant

<thinking>
The auto resolution works out to about 28.8 m, and the total area comes to roughly 1,482 km², which matches the 148,091 ha figure. Checking the cell math against that: about 1.75 million cells, each around 830 m², gets the same total.

I'm going to open produce_binaries.r and check the connectivity lines around 225-270 and 340-360. The binary_forestreclass files likely come from running it on the reclass raster with forest code 1, while binary_forestmapbiomas comes from the raw MapBiomas rasters, which would explain why their counts differ.


</thinking>

A resolução automática é 28,826 m, como eu supunha. Agora leio `produce_binaries.r` e os trechos de reprojeção do `pc_connectivity.r`.

**Tool Call: Read file `R/main/scripts/produce_binaries.r`**
Status: Completed

```9. Trabalho final/R/main/scripts/produce_binaries.r
     1	library(terra)
     2	
     3	# Define directories (adjust these paths to your system)
     4	input_dir <- "data/raw/5y_reclassify"
     5	output_dir <- "data/raw/binary_forest_cover"
     6	
     7	# Create output folder if it doesn't exist
     8	dir.create(output_dir, showWarnings = FALSE)
     9	
    10	# Get all .tif files in the directory
    11	tif_files <- list.files(input_dir, pattern = "\\.tif$", full.names = TRUE)
    12	
    13	# Define MapBiomas forest classes to become 1
    14	forest_codes <- c(3, 6) 
    15	
    16	# Loop through each file, classify, and save
    17	for (file in tif_files) {
    18	  r <- rast(file)
    19	  
    20	  binary_forest <- classify(r, cbind(forest_codes, 1), others = 0)
    21	  
    22	  # Create a new filename prefixing "binary_" to the original name
    23	  out_name <- paste0("binary_forest", basename(file))
    24	  out_path <- file.path(output_dir, out_name)
    25	  
    26	  # Save as an unsigned 8-bit integer
    27	  writeRaster(binary_forest, out_path, datatype = "INT1U", overwrite = TRUE)
    28	  
    29	  message("Processed: ", basename(file))
    30	}

```


**Tool Call: Read file `R/main/scripts/pc_connectivity.r` (lines 215-290)**
Status: Completed

```9. Trabalho final/R/main/scripts/pc_connectivity.r
   215	    }
   216	  }
   217	
   218	  list(
   219	    PC = PC_value,
   220	    dPC = dPC,
   221	    n_links = n_links,
   222	    n_subnetworks = n_components
   223	  )
   224	}
   225	
   226	# =============================================================================
   227	# 3. LOAD AND PREPARE DATA
   228	# =============================================================================
   229	
   230	message("=== Probability of Connectivity Analysis ===")
   231	message("Loading reclassified LULC rasters...")
   232	
   233	# Load reclassified rasters
   234	reclass_files <- list.files(
   235	  "data/raw/5y_reclassify/",
   236	  pattern = "\\.tif$",
   237	  full.names = TRUE
   238	)
   239	reclass_files <- sort(reclass_files)
   240	
   241	# Extract years from filenames
   242	years <- as.integer(gsub(".*_(\\d{4})\\.tif$", "\\1", basename(reclass_files)))
   243	
   244	message(sprintf("Found %d rasters for years: %s", length(years), paste(years, collapse=", ")))
   245	
   246	# =============================================================================
   247	# 4. SENSITIVITY ANALYSIS ACROSS DISPERSAL THRESHOLDS
   248	# =============================================================================
   249	
   250	message("\n--- Sensitivity Analysis ---")
   251	message(sprintf("Thresholds: %s m", paste(dispersal_thresholds, collapse=", ")))
   252	
   253	# Use the first year for sensitivity analysis
   254	sens_year_idx <- 1
   255	sens_year <- years[sens_year_idx]
   256	message(sprintf("Using year %d for sensitivity analysis...", sens_year))
   257	
   258	r_sens <- rast(reclass_files[sens_year_idx])
   259	
   260	# Project to UTM for metric distance calculations
   261	r_proj <- project(r_sens, "EPSG:31983", method = "near")
   262	
   263	# Create binary forest raster
   264	r_forest <- classify(r_proj, cbind(forest_class_id, 1), others = 0)
   265	
   266	# Get patches using landscapemetrics
   267	patches_sens <- get_patches(r_forest, directions = patch_directions)[[1]][[1]]
   268	
   269	# Extract patch attributes
   270	patch_areas_raw <- lsm_p_area(r_forest, directions = patch_directions)
   271	patch_ids_all <- patch_areas_raw$id
   272	patch_areas_all <- patch_areas_raw$value  # in hectares
   273	
   274	# Filter by minimum area
   275	keep_idx <- patch_areas_all >= min_patch_area_ha
   276	patch_ids <- patch_ids_all[keep_idx]
   277	patch_areas <- patch_areas_all[keep_idx]
   278	n_patches <- length(patch_ids)
   279	
   280	message(sprintf("Total patches: %d, After filtering (>= %g ha): %d",
   281	                length(patch_ids_all), min_patch_area_ha, n_patches))
   282	
   283	# Calculate pairwise centroid distances (approximation for edge-to-edge)
   284	# For large landscapes, centroid distances are a common and efficient approximation
   285	message("Computing pairwise centroid distances...")
   286	
   287	# Get patch centroids from the patch raster
   288	patch_raster <- patches_sens
   289	centroids <- data.frame(id = integer(), x = numeric(), y = numeric())
   290	for (pid in patch_ids) {

```


**Tool Call: Read file `R/main/scripts/pc_connectivity.r` (lines 335-375)**
Status: Completed

```9. Trabalho final/R/main/scripts/pc_connectivity.r
   335	# =============================================================================
   336	
   337	message(sprintf("\n--- Temporal PC Analysis (focal threshold: %d m) ---", focal_threshold))
   338	
   339	k_focal <- calc_decay_constant(focal_threshold, p_threshold)
   340	message(sprintf("Decay constant k = %.6f", k_focal))
   341	
   342	df_timeseries <- data.frame()
   343	df_node_contributions <- data.frame()
   344	
   345	for (yr_idx in seq_along(years)) {
   346	  yr <- years[yr_idx]
   347	  message(sprintf("  Processing year %d ...", yr))
   348	
   349	  # Load, project, binarize
   350	  r_yr <- rast(reclass_files[yr_idx])
   351	  r_yr_proj <- project(r_yr, "EPSG:31983", method = "near")
   352	  r_yr_forest <- classify(r_yr_proj, cbind(forest_class_id, 1), others = 0)
   353	
   354	  # Get patches
   355	  patches_yr <- get_patches(r_yr_forest, directions = patch_directions)[[1]][[1]]
   356	
   357	  # Get patch areas
   358	  pa_yr <- lsm_p_area(r_yr_forest, directions = patch_directions)
   359	  ids_yr <- pa_yr$id
   360	  areas_yr <- pa_yr$value
   361	
   362	  # Filter by minimum area
   363	  keep_yr <- areas_yr >= min_patch_area_ha
   364	  ids_filtered <- ids_yr[keep_yr]
   365	  areas_filtered <- areas_yr[keep_yr]
   366	
   367	  # Get centroids
   368	  centroids_yr <- data.frame(id = integer(), x = numeric(), y = numeric())
   369	  for (pid in ids_filtered) {
   370	    cells <- which(values(patches_yr) == pid)
   371	    if (length(cells) == 0) next
   372	    xy <- xyFromCell(patches_yr, cells)
   373	    centroids_yr <- rbind(centroids_yr, data.frame(
   374	      id = pid,
   375	      x = mean(xy[, 1]),

```


## Assistant

<thinking>
I'm checking which input produced the binary forest layers. Running the reclassification with forest codes 3 and 6 would give campestre plus perene, which isn't forest, yet the forest count of 290525 matches class 1. So the binary must have come from the raw MapBiomas data instead.

The raw MapBiomas codes 3 and 6 are the forest classes, so the forest binaries should come from the raw layer, with forest_codes c(3,6) referring to raw codes. The forestreclass binaries, by contrast, would have picked up campestre and perene from the reclassified rasters, which makes them wrong. I'll confirm that by counting reclass values 3 and 6 in the 1990 unprojected layer, and then switch the pipeline to build the binary from the reclassified data using class ID 1.

Now I'm turning to the design of the new class_reclassify.r: it will read the raw files, reclassify them, and then project everything onto a common UTM grid at 30 m with nearest-neighbour resampling. To keep the years aligned, I'm planning to build a single template raster from the first input and reproject every layer onto it.

I'm settling on a template for the grid: project the first raw layer to the UTM CRS at 30 m with nearest-neighbour resampling, and use that as the shared geometry for every year. I'm also considering snapping the extent to multiples of 30 m so the grid lines up cleanly, and asserting that all the raw inputs share the same geometry.

Writing the template extent code...

I'm planning the output paths now: the reclassified UTM rasters will keep the `reclass_mapbiomas_YYYY.tif` naming under a new `5y_reclassify_utm` folder, and the binary forest layers will go to a separate `binary_forest_cover_utm` folder, with `forest_class_id` set to 1 and the forest codes kept consistent with the earlier fix.

I'm switching the metrics script to read the reprojected 5-year layers directly and dropping the extra projection step. I'll keep the output as a new CSV so the earlier results aren't overwritten.

I'm checking whether the layer-date join in the metrics script is causing duplicate columns, since the existing CSV seems to have worked despite the repeated joins. I'll leave that part alone and write the output to a new file, so I can compare it against the earlier results.

Next I'm going to check whether landscapemetrics is available in the project's renv library, since it isn't installed in this environment and the metrics script depends on it. If it isn't there, I'll compute the class areas and patch counts directly with terra so I can still validate the numbers.

Next I'm checking how forest_dynamics.r should get its binary layer. Rather than reading separate binary files, I'm considering deriving it in memory from the UTM reclassified rasters by setting class 1 to forest, and I need to confirm how terra's classify treats NA cells when the other values are set to 0.

Checking how terra's classify handles NA cells when the non-forest values should become 0, since I want the forest layer built in memory without losing the NA footprint.

I'm now planning how the forest-dynamics script should get its binary layer, and I'll derive it in memory from the UTM reclassified rasters by setting class 1 to forest, so the separate binary files aren't needed. The output directories need to change as well: the dynamics rasters and CSV go to a new UTM folder so earlier results aren't overwritten, and the transitions outputs go to their own `output/utm30` directory.

Now I'm checking whether the metrics script's CSV join is clean, and I'll write the corrected output to a new file.

Next I'll check the layer count and paths in the new file, then read the top of forest_dynamics.r to make the edits. After that I'll look for landscapemetrics in the renv library and confirm how forest_class_id is set in pc_connectivity.r.

Os binários de floresta vêm dos rasters brutos e reclassificados, que usam códigos diferentes; vou confirmar isso e passar a derivar o binário do raster reclassificado projetado, pela classe 1.


</thinking>

**Tool Call: grep -n "forest_class_id\|patch_directions" scripts/pc_connectivity.r | head; ls renv/library/*/*/ 2>/dev/null | grep -i -E "landscapemetrics|^terra$"; Rscript --vanilla -e 'library(terra); r <- rast("data/raw/5y_reclassify/reclass_mapbiomas_1990.tif"); cat("reclass==3 + ==6:", sum(values(r)==3, na.rm=TRUE) + sum(values(r)==6, na.rm=TRUE), "\n"); cat("NA cells:", sum(is.na(values(r))), " total:", ncell(r), "\n")' 2>&1 | tail -3; sed -n 1,25p data/raw/../../scripts/conf/useful_objects.r | head -5**
Status: Completed

```
90:forest_class_id <- 1
93:patch_directions <- 8
264:r_forest <- classify(r_proj, cbind(forest_class_id, 1), others = 0)
267:patches_sens <- get_patches(r_forest, directions = patch_directions)[[1]][[1]]
270:patch_areas_raw <- lsm_p_area(r_forest, directions = patch_directions)
352:  r_yr_forest <- classify(r_yr_proj, cbind(forest_class_id, 1), others = 0)
355:  patches_yr <- get_patches(r_yr_forest, directions = patch_directions)[[1]][[1]]
358:  pa_yr <- lsm_p_area(r_yr_forest, directions = patch_directions)
terra 1.9.50
reclass==3 + ==6: 172169
NA cells: 0  total: 1753624
library(terra)
#useful_objects
#class ID - name
id_names <- c("1" = "Formação florestal",
              "2" = "Formação savânica",
```

## Assistant

<thinking>
I've worked out the mismatch: `binary_forestreclass_*` came from running produce_binaries.r on the reclassified directory with forest codes 3 and 6. Those are raw MapBiomas codes, but the reclassified IDs mean something different (3 is campestre, 6 is perennial crop), so that output is wrong. The `binary_forestmapbiomas` files were built from the raw data, which is the correct source.

I'm now seeing that the reclass IDs need `forest_codes = 1` instead of the raw codes, and the script should read from the UTM directory. I'm also noting that class 2 (savanna) stays outside the forest merge. For the reclassify script, I'm planning to project the output onto a fixed 30 m grid in EPSG:31983, aligned to multiples of 30, and write it to a new UTM directory under the same filenames.

I'm planning the reclassify script's output so it's projected onto a fixed 30 m grid in EPSG:31983, using the first raster's projected extent snapped to multiples of 30 as the template. Nearest-neighbor resampling will leave NA at the rotated corners, which I'll need to keep in mind for the landscape area totals.

Next I'm checking that every year's raster shares the same grid, then confirming the raw files are in lon/lat with matching extents and that the 1990 reclass values run from 1 to 10. For the derived binaries, I'm planning produce_binaries.r to read the UTM directory with forest_codes set to 1, writing to a new binary_forest_cover_utm folder.

I'm settling on the cleaner route: have forest_dynamics.r binarize class 1 straight from the reclassified UTM rasters, which skips the produce_binaries step and its code-mismatch hazard. I'll still fix produce_binaries.r to point at the UTM directory with code 1, writing to a new folder.

I'm settling on the cleaner route for the outputs: forest_dynamics.r will binarize the reclassified UTM rasters in memory, with class 1 as forest, so it doesn't depend on produce_binaries.r. I'll still correct produce_binaries.r to read the UTM directory with code 1, but it's no longer needed for the dynamics. For the outputs, I'm writing to a new forest_dynamics_utm directory so nothing existing gets overwritten, and I need to check that forest_transitions won't clobber the existing CSVs.

I'm checking the output paths in metrics_morales.r so the new run doesn't overwrite its existing CSVs, and I'm planning to give those outputs _utm names. The plot script saves its figure under a name that could collide with the original, so I'm weighing whether to leave it alone.

I'm checking where pc_connectivity.r writes its outputs, since the files under output/ look like they would be overwritten. I'm considering a shared output-directory variable for the UTM run rather than adding suffixes to each file. I'm also planning to drop the projection step in the metrics script and add a check that the inputs are no longer in lon/lat.

Next I'm checking the input rasters for identical extents and CRS before writing the reclassify script, so the UTM template stays consistent across years.

I'm working out how to project the template extent into EPSG:31983 and snap it to the 30 m grid, and I'm weighing whether terra's projection of a bare extent is reliable enough or whether projecting the whole first raster is the safer way to get its bounds.

Settling on the extent: I'll take the projected extent of the first raster by projecting the whole raster into EPSG:31983 and reading its extent, since that picks up the curvature of the edges better than projecting only the four corners.

O `binary_forestreclass_*` saiu errado, porque foi gerado com os códigos originais do MapBiomas sobre rasters reclassificados, enquanto o `binary_forestmapbiomas_*` está correto. Vou corrigir `produce_binaries.r` e antes verifico quais saídas cada script grava.


</thinking>

**Tool Call: grep -n "output/\|write\.\|ggsave\|saveRDS\|write_csv\|writeRaster" scripts/pc_connectivity.r scripts/metrics_morales.r | cut -c1-150; Rscript --vanilla -e 'library(terra); f <- list.files("data/raw/mapbiomas_5y", pattern="tif$", full.names=TRUE); for (x in f) { r <- rast(x); cat(basename(x), crs(r, describe=TRUE)$code, paste(round(as.vector(ext(r)),5), collapse=" "), paste(dim(r), collapse="x"), "\n") }' 2>&1 | tail -10**
Status: Completed

```
scripts/pc_connectivity.r:28:#   - output/metricas_paisagem_morales_2026.csv             (patch-level metrics)
scripts/pc_connectivity.r:31:#   - output/pc_timeseries.csv          (landscape-level PC per year × threshold)
scripts/pc_connectivity.r:32:#   - output/pc_sensitivity.csv         (PC across dispersal thresholds)
scripts/pc_connectivity.r:33:#   - output/pc_node_contributions.csv  (node-level dPC per year at focal threshold)
scripts/pc_connectivity.r:34:#   - output/pc_sensitivity_plot.png    (sensitivity analysis figure)
scripts/pc_connectivity.r:35:#   - output/pc_timeseries_plot.png     (PC temporal series at focal threshold)
scripts/pc_connectivity.r:330:write.csv(df_sensitivity, file.path(output_dir, "pc_sensitivity.csv"), row.names = FALSE)
scripts/pc_connectivity.r:331:message("Sensitivity analysis saved to output/pc_sensitivity.csv")
scripts/pc_connectivity.r:424:write.csv(df_timeseries, file.path(output_dir, "pc_timeseries.csv"), row.names = FALSE)
scripts/pc_connectivity.r:425:write.csv(df_node_contributions, file.path(output_dir, "pc_node_contributions.csv"), row.names = FALSE)
scripts/pc_connectivity.r:427:message("Temporal series saved to output/pc_timeseries.csv")
scripts/pc_connectivity.r:428:message("Node contributions saved to output/pc_node_contributions.csv")
scripts/pc_connectivity.r:451:ggsave(
scripts/pc_connectivity.r:479:ggsave(
scripts/pc_connectivity.r:504:  ggsave(
scripts/pc_connectivity.r:534:  ggsave(
scripts/pc_connectivity.r:554:  write.csv(summary_table, file.path(output_dir, "pc_summary.csv"), row.names = FALSE)
scripts/metrics_morales.r:59:write_csv(resultados, "data/raw/resultado_brutos.csv")
scripts/metrics_morales.r:70:write_csv(resultados_limpos, "output/resultados_limpos.csv", col_names = FALSE, append = FALSE)
terra 1.9.50
mapbiomas_1985.tif 4326 -44.66388 -44.23888 -19.42948 -19.1298 1112x1577x1
mapbiomas_1990.tif 4326 -44.66388 -44.23888 -19.42948 -19.1298 1112x1577x1
mapbiomas_1995.tif 4326 -44.66388 -44.23888 -19.42948 -19.1298 1112x1577x1
mapbiomas_2000.tif 4326 -44.66388 -44.23888 -19.42948 -19.1298 1112x1577x1
mapbiomas_2005.tif 4326 -44.66388 -44.23888 -19.42948 -19.1298 1112x1577x1
mapbiomas_2010.tif 4326 -44.66388 -44.23888 -19.42948 -19.1298 1112x1577x1
mapbiomas_2015.tif 4326 -44.66388 -44.23888 -19.42948 -19.1298 1112x1577x1
mapbiomas_2020.tif 4326 -44.66388 -44.23888 -19.42948 -19.1298 1112x1577x1
mapbiomas_2025.tif 4326 -44.66388 -44.23888 -19.42948 -19.1298 1112x1577x1
```

## Assistant

<thinking>
I'm checking the binary forest layers: the reclass-based one used codes 3 and 6 on reclass IDs, which gives the wrong crop-type result, so I'm setting it aside. The MapBiomas-derived layers use 3 and 6 on the raw classes, and their counts match reclass equal to 1, so I'm assuming the reclass step maps both of those to 1.

I'm seeing that the produce_binaries script gives the wrong result on the reclass directory, since codes 3 and 6 are reclass IDs there, so it needs forest_class_id set to 1 and should read from the UTM reclass directory. For the reclassify script, I'm planning to classify at native resolution first, then project onto a 30 m UTM 23S template with the extent snapped to 30 m multiples, using nearest-neighbour resampling and writing to data/raw/5y_reclassify_utm/.

I'm updating the scripts now: the reclassify output will go to the UTM directory with the same filenames, and the binary-forest script will read from there with the forest code set to 1. I'm also planning a small diagnostic script to compare class areas before and after the projection, since the NA corners should drop out of the metrics denominators anyway.

I'm moving on to the forest-dynamics script: its input paths need to point at the UTM directory, and its output should go to a separate folder so the earlier results aren't overwritten. The pixel-area calculation still holds on the projected grid, so only the paths and comments need changing.

I'm updating metrics_morales.r to read from the UTM directory and drop the projection step, with outputs going to UTM-specific files. I'm also planning to add a check that confirms the CRS and resolution before the metrics run, and to keep the existing variable name so the rest of the script stays unchanged.

I'm looking at the rest of metrics_morales.r to see how rasters_proj is used further down, so I can swap in the UTM inputs without breaking anything. I'm also checking whether landscapemetrics is installed anywhere in the renv library, since the earlier listing didn't show it and that affects whether I can run these metrics at all.

I'm thinking about whether landscapemetrics is available in the renv library, since the earlier listing didn't show it and I'd like to check that before relying on it to validate metrics_morales.

Todas as entradas do MapBiomas estão na mesma grade sem NA, mas `produce_binaries.r` usa códigos originais (3 e 6) sobre o diretório reclassificado, o que explica os 172.169 pixels em `binary_forestreclass_*`. Vou checar se o `landscapemetrics` está no `renv` para validar as métricas.


</thinking>

**Tool Call: find renv/library -maxdepth 4 -type d -name landscapemetrics | head; find renv/library -maxdepth 4 -type d | head -5; sed -n 80,100p scripts/pc_connectivity.r; grep -n "output_dir" scripts/pc_connectivity.r | head -3; sed -n 70,200p scripts/metrics_morales.r**
Status: Completed

```
renv/library
renv/library/linux-fedora-44
renv/library/linux-fedora-44/R-4.5
renv/library/linux-fedora-44/R-4.5/x86_64-pc-linux-gnu
renv/library/linux-fedora-44/R-4.5/x86_64-pc-linux-gnu/renv
# p_threshold: probability of dispersal at the threshold distance
#   - Morales & Valente (2026) use a standard 0.05 (5%) cutoff
#   - Adjust this when empirical data becomes available
# -----------------------------------------------------------------------
p_threshold <- 0.05  # Probability at threshold distance (PLACEHOLDER)

# Minimum patch area filter (hectares) - as in Morales & Valente (2026)
min_patch_area_ha <- 1

# Forest class ID in the reclassified rasters
forest_class_id <- 1

# Directions for patch delineation (Queen's rule = 8 neighbors)
patch_directions <- 8

# Output directory
output_dir <- "output"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# =============================================================================
# 2. HELPER FUNCTIONS
96:output_dir <- "output"
97:dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
330:write.csv(df_sensitivity, file.path(output_dir, "pc_sensitivity.csv"), row.names = FALSE)
write_csv(resultados_limpos, "output/resultados_limpos.csv", col_names = FALSE, append = FALSE)
```

## Assistant

<thinking>
Without landscapemetrics available in this sandbox, I'll rely on terra alone, using freq and expanse, to compare class areas. For the reclassification script, I'm weighing whether to keep outputs in the old folder or write to a new one, since the user asked not to overwrite anything and wanted a new `5y_reclassify_utm` directory.

I'm settling the template grid: projecting the first raster to UTM at 30 m, then applying that same template to all nine rasters with nearest-neighbour resampling so they line up. The plan is to classify first in geographic space, then project, writing the results into the new `5y_reclassify_utm` folder. Cells falling outside the rotated extent will come out as NA, which I need to account for in the PLAND denominators.

I'm checking whether the binary forest outputs should also be written from the UTM reclassified rasters. The existing script reads forest codes 3 and 6 from the reclassified folder, which would pick up the wrong classes, so I'll point it at the new UTM directory and use class 1 for forest instead.

I'm updating the binary forest output so it comes from the UTM reclassified rasters, naming files `binary_forest_<year>.tif` with the year pulled out by regex to avoid clashing with the old buggy outputs. I'll point the forest dynamics script at a new `forest_dynamics_utm` output folder, keeping the cell-size area calculation since it holds for the 30 m UTM grid too. Last, I'm switching the transitions script's reclassified directory over to the new UTM one.

I'm planning to point the transitions script at the new UTM reclassified and dynamics folders, and to send its outputs to an `output/utm` subfolder so the existing CSVs and figures aren't overwritten. The same applies to the forest dynamics metrics and the fig4 plot, which I'll redirect there too. Rather than adding a switch, I'll hardcode the paths in each script and let the user delete the old folders once the results check out.

I'm now checking the metrics script: it should read from the new `5y_reclassify_utm` folder and drop the projection step, with outputs going to `_utm` filenames. I also notice it joins the layer dates twice, which could produce conflicting `date` columns when I relocate it, so I need to look at that join more closely.

I'm moving on to the metrics script, where the two layer-date joins look redundant and could clash, so I'll collapse them into one. Then I'll point the PC connectivity script at the UTM folder and drop its reprojection calls, writing its outputs under `output/utm` so the existing files stay untouched.

Writing the UTM version of the reclassification script now, with the output directory set to `output/utm`.

Writing the UTM template: I'm snapping the projected extent of the first raster to a 30 m grid and building the template from that.

I'm building the UTM template by snapping the projected extent of the first raster to multiples of 30 m, so the grid is reproducible. Next I'll classify in geographic space and project each result onto that template with nearest-neighbour resampling, then write the outputs under `reclass_<basename>` names in the new folder.

Os 9 rasters de entrada estão em EPSG:4326 com grade igual, e o `binary_forestreclass_*` está errado porque o `produce_binaries.r` aplica os códigos 3 e 6 do MapBiomas bruto aos IDs já reclassificados, gerando as 172.169 células. Vou escrever o `class_reclassify.r` com grade explícita de 30 m, em pasta nova.


</thinking>

**Tool Call: R/main/scripts/class\_reclassify.r**
Status: Completed

Diff: 9. Trabalho final/R/main/scripts/class_reclassify.r
```
library(terra)
library(readxl)

# =============================================================================
# Reclassify MapBiomas rasters AND project them once to a metric CRS.
#
# Why: the MapBiomas rasters are in lon/lat (EPSG:4326), where a "30 m" pixel
# covers ~845 m2 at this latitude (not 900 m2), and different scripts used to
# project them independently (terra picked a ~28.83 m resolution by default).
# Doing the projection here, once and on an explicit grid, makes every
# downstream script (metrics, forest dynamics, transitions, connectivity) work
# on exactly the same cells, with exact areas and distances in metres.
#
# Output: data/raw/5y_reclassify_utm/reclass_mapbiomas_<year>.tif
# (the old geographic rasters in data/raw/5y_reclassify/ are NOT overwritten)
# =============================================================================

target_crs <- "EPSG:31983"  # SIRGAS 2000 / UTM zone 23S
target_res <- 30            # metres (nominal MapBiomas/Landsat resolution)

# 1. Load the reclassification table from the xlsx file
reclass_df <- read_xlsx("data/raw/Mapbiomas classes reclassification.xlsx")
reclass_matrix <- as.matrix(reclass_df[, c("Mapbiomas 11 ID", "Novo ID")])

# 2. Path to MapBiomas TIF files
tif_files <- sort(list.files(
  path = "data/raw/mapbiomas_5y/",
  pattern = "\\.tif$",
  full.names = TRUE
))

# 3. Build ONE template grid shared by every year.
# The extent is the bounding box of the projected study area, snapped outwards
# to multiples of the resolution so that the grid is reproducible.
r_first <- rast(tif_files[1])
e <- ext(project(r_first, target_crs))
template <- rast(
  xmin = floor(e$xmin / target_res) * target_res,
  xmax = ceiling(e$xmax / target_res) * target_res,
  ymin = floor(e$ymin / target_res) * target_res,
  ymax = ceiling(e$ymax / target_res) * target_res,
  resolution = target_res,
  crs = target_crs
)

# 4. Loop through, reclassify, project (nearest neighbour: categorical data)
output_dir <- "data/raw/5y_reclassify_utm"
dir.create(output_dir, showWarnings = FALSE)

for (file in tif_files) {
  r <- rast(file)
  stopifnot(same.crs(r, r_first), isTRUE(all.equal(as.vector(ext(r)), as.vector(ext(r_first)))))

  # Reclassify in the original grid, then resample once onto the template
  r_reclass <- classify(r, reclass_matrix)
  r_utm <- project(r_reclass, template, method = "near")

  out_path <- file.path(output_dir, paste0("reclass_", basename(file)))
  writeRaster(
    r_utm,
    filename = out_path,
    gdal = c("COMPRESS=LZW"),
    datatype = "INT2U", # Adjust datatype according to your max class value
    overwrite = TRUE
  )
  message("Processed: ", basename(out_path))
}

# 5. Sanity checks: every layer must share CRS, resolution and extent
check <- rast(list.files(output_dir, pattern = "\\.tif$", full.names = TRUE))
message(sprintf(
  "OK: %d layers, CRS %s, resolution %s m, cell area %.1f m2",
  nlyr(check), crs(check, describe = TRUE)$code,
  paste(res(check), collapse = " x "), prod(res(check))
))

```


**Tool Call: R/main/scripts/produce\_binaries.r**
Status: Completed

Diff: 9. Trabalho final/R/main/scripts/produce_binaries.r
```
library(terra)

# Binary forest rasters derived from the RECLASSIFIED + PROJECTED maps
# (see class_reclassify.r). In the reclassified maps, forest formation is class 1.
# (The previous version applied the raw MapBiomas codes c(3, 6) to the reclassified
# maps, where 3 = grassland and 6 = perennial crop; those outputs
# 'binary_forestreclass_*' were wrong and should not be used.)
input_dir <- "data/raw/5y_reclassify_utm"
output_dir <- "data/raw/binary_forest_cover_utm"

dir.create(output_dir, showWarnings = FALSE)

# Reclassified class ID(s) that become 1 (forest)
forest_ids <- 1

tif_files <- sort(list.files(input_dir, pattern = "\\.tif$", full.names = TRUE))

for (file in tif_files) {
  r <- rast(file)
  year <- gsub(".*_(\\d{4})\\.tif$", "\\1", basename(file))

  binary_forest <- classify(r, cbind(forest_ids, 1), others = 0)

  out_path <- file.path(output_dir, paste0("binary_forest_", year, ".tif"))
  writeRaster(binary_forest, out_path, datatype = "INT1U", overwrite = TRUE)

  message("Processed: ", basename(file))
}

```


## Assistant

<thinking>
I'm double-checking the earlier claim about the old binary forest reclass in produce_binaries. Counting class 3 in the original data, I get 172169 with class 6 at zero, so the forest reclass is just grassland, which is consistent with what I found.

I'm checking the raw MapBiomas forest codes, 3 and 6, which I think were used to build the binary forest map from the original files. The count of 290525 for that map should match the class 1 count in the reclassified grid, and my inference is that it does. I'll confirm that when I run the test.


</thinking>

Os dois scripts novos só escrevem em pastas novas. Rodo o `class_reclassify.r` e o `produce_binaries.r`.

**Tool Call: Rscript --vanilla scripts/class_reclassify.r 2>&1 | tail -15 && Rscript --vanilla scripts/produce_binaries.r 2>&1 | tail -3**
Status: Completed

```
terra 1.9.50
Processed: reclass_mapbiomas_1985.tif
Processed: reclass_mapbiomas_1990.tif
Processed: reclass_mapbiomas_1995.tif
Processed: reclass_mapbiomas_2000.tif
Processed: reclass_mapbiomas_2005.tif
Processed: reclass_mapbiomas_2010.tif
Processed: reclass_mapbiomas_2015.tif
Processed: reclass_mapbiomas_2020.tif
Processed: reclass_mapbiomas_2025.tif
OK: 9 layers, CRS 31983, resolution 30 x 30 m, cell area 900.0 m2
Processed: reclass_mapbiomas_2015.tif
Processed: reclass_mapbiomas_2020.tif
Processed: reclass_mapbiomas_2025.tif
```

## Assistant

<thinking>
The readxl library loaded fine, so I'm moving on to the comparison script. It needs to check area totals by class across the old geographic version, the new 30 m UTM version, and the metrics CSV, along with any NA cells. I also want to confirm the old binary map matches class 1 of the reclassified one.


</thinking>

Agora comparo as áreas por classe entre a versão geográfica (área real por célula), a nova UTM e as métricas atuais da tese.

**Tool Call: R/main/output/diagnostico/compara\_projecao.R**
Status: Completed

Diff: 9. Trabalho final/R/main/output/diagnostico/compara_projecao.R
```
# Compara areas por classe: (A) raster geografico original com area real por celula,
# (B) novo raster UTM 30 m, (C) metricas atuais (resultado_brutos.csv, UTM ~28.83 m).
library(terra)
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")
yrs <- seq(1985, 2025, 5)

area_by_class <- function(f) {
  r <- rast(f)
  e <- expanse(r, unit = "ha", byValue = TRUE)
  setNames(e$area, e$value)
}
res <- list()
for (y in yrs) {
  a <- area_by_class(sprintf("data/raw/5y_reclassify/reclass_mapbiomas_%d.tif", y))
  b <- area_by_class(sprintf("data/raw/5y_reclassify_utm/reclass_mapbiomas_%d.tif", y))
  ids <- as.character(1:10)
  A <- a[ids]; B <- b[ids]; A[is.na(A)] <- 0; B[is.na(B)] <- 0
  res[[as.character(y)]] <- data.frame(year = y, class = 1:10, geo_ha = as.numeric(A), utm_ha = as.numeric(B))
}
d <- do.call(rbind, res)

m <- read.csv("data/raw/resultado_brutos.csv")
m <- m[m$level == "class" & m$metric == "ca", c("date", "class", "value")]
names(m) <- c("year", "class", "metrics_ha")
d <- merge(d, m, by = c("year", "class"), all.x = TRUE)
d$utm_vs_geo_pct <- 100 * (d$utm_ha - d$geo_ha) / d$geo_ha
d$utm_vs_metrics_pct <- 100 * (d$utm_ha - d$metrics_ha) / d$metrics_ha
write.csv(d, "output/diagnostico/compara_projecao.csv", row.names = FALSE)

cat("\n== Area total (ha) por ano ==\n")
print(aggregate(cbind(geo_ha, utm_ha, metrics_ha) ~ year, d, sum))

cat("\n== Diferenca % UTM 30 m vs geografico (area real), classes grandes ==\n")
print(round(reshape(d[d$class %in% c(1, 2, 3, 4, 5), c("year", "class", "utm_vs_geo_pct")],
                    idvar = "year", timevar = "class", direction = "wide"), 2), row.names = FALSE)
cat("\n== Diferenca % UTM 30 m vs metricas atuais (28.83 m) ==\n")
print(round(reshape(d[d$class %in% c(1, 2, 3, 4, 5), c("year", "class", "utm_vs_metrics_pct")],
                    idvar = "year", timevar = "class", direction = "wide"), 2), row.names = FALSE)

cat("\n== Celulas NA e identidade dos binarios ==\n")
u <- rast("data/raw/5y_reclassify_utm/reclass_mapbiomas_1990.tif")
cat("NA cells UTM 1990:", global(is.na(u), "sum")[1, 1], "de", ncell(u), "\n")
cat("class 1 antigo binario == reclass==1 (pixel a pixel, 1990):",
    all(values(rast("data/raw/binary_forest_cover/binary_forestmapbiomas_1990.tif")) ==
        values(rast("data/raw/5y_reclassify/reclass_mapbiomas_1990.tif") == 1)), "\n")

```


**Tool Call: Rscript --vanilla output/diagnostico/compara_projecao.R 2>&1 | tail -70**
Status: Completed

```
terra 1.9.50

== Area total (ha) por ano ==
  year   geo_ha   utm_ha metrics_ha
1 1985 148193.8 148200.4   148091.3
2 1990 148193.8 148200.4   148091.3
3 1995 148193.8 148200.4   148091.3
4 2000 148193.8 148200.4   148091.3
5 2005 148193.8 148200.4   148091.3
6 2010 148193.8 148200.4   148091.3
7 2015 148193.8 148200.4   148091.3
8 2020 148193.8 148200.4   148091.3
9 2025 148193.8 148200.4   148091.3

== Diferenca % UTM 30 m vs geografico (area real), classes grandes ==
 year utm_vs_geo_pct.1 utm_vs_geo_pct.2 utm_vs_geo_pct.3 utm_vs_geo_pct.4
 1985            -0.09            -0.06             0.09             0.14
 1990            -0.13            -0.02             0.11            -0.24
 1995            -0.15            -0.17             0.05            -0.17
 2000            -0.26             0.00             0.15            -0.07
 2005            -0.20            -0.25             0.11            -0.15
 2010            -0.22            -0.01             0.15            -0.16
 2015            -0.21            -0.08             0.02            -0.04
 2020            -0.21            -0.04             0.04            -0.07
 2025            -0.21            -0.03             0.05            -0.07
 utm_vs_geo_pct.5
             0.04
             0.04
             0.06
             0.05
             0.07
             0.06
             0.07
             0.07
             0.07

== Diferenca % UTM 30 m vs metricas atuais (28.83 m) ==
 year utm_vs_metrics_pct.1 utm_vs_metrics_pct.2 utm_vs_metrics_pct.3
 1985                -0.07                 0.00                 0.20
 1990                -0.13                -0.01                 0.36
 1995                -0.14                -0.07                 0.20
 2000                -0.28                 0.07                 0.28
 2005                -0.28                -0.22                 0.24
 2010                -0.26                -0.02                 0.29
 2015                -0.23                -0.02                 0.27
 2020                -0.26                 0.06                 0.24
 2025                -0.25                 0.00                 0.22
 utm_vs_metrics_pct.4 utm_vs_metrics_pct.5
                -0.16                 0.13
                -0.20                 0.10
                -0.21                 0.12
                -0.07                 0.13
                 0.03                 0.15
                 0.02                 0.14
                 0.20                 0.11
                 0.09                 0.13
                 0.06                 0.14

== Celulas NA e identidade dos binarios ==
NA cells UTM 1990: 12873 de 1658340
class 1 antigo binario == reclass==1 (pixel a pixel, 1990): TRUE
```

## Assistant

<thinking>
I'm checking the area totals across the three sources: the geo figure is about 148,194 ha, the UTM grid comes to about 148,200 ha once padding cells are excluded, and the metrics sum to about 148,091 ha. The differences from the geo total are small, under half a percent, so I'm treating them as acceptable.

Next I'm updating the downstream scripts to read the UTM rasters. In the metrics script I'll point the input at the reclassified UTM file and drop the projection step, and I'll give its outputs new names so the existing results aren't overwritten. The analysis script will need its input path changed to match once the migration is done.

I'm making the remaining script edits: pointing the plotting step's output at a UTM subfolder with its own file path, and switching the connectivity script to read the UTM rasters and write to an output/utm directory. I'm leaving the old/metrics.r file alone since it's in the archive folder.

As diferenças por classe ficaram abaixo de 0,4%, e o binário antigo é idêntico à classe 1 pixel a pixel. Agora ajusto os scripts seguintes para gravarem em caminhos novos.


</thinking>

**Tool Call: R/main/scripts/metrics\_morales.r**
Status: Completed

Diff: 9. Trabalho final/R/main/scripts/metrics_morales.r
```
library(terra)
library(landscapemetrics)
library(tidyverse)

# 1. Listar e carregar a série histórica do MapBiomas (1985-2025)
# Os rasters já estão reclassificados E projetados (EPSG:31983, 30 m, mesma grade
# para todos os anos) por class_reclassify.r; não reprojetar aqui.
arquivos <- sort(list.files("data/raw/5y_reclassify_utm/", pattern = "\\.tif$", full.names = TRUE))
rasters_serie <- rast(arquivos)

# O landscapemetrics exige sistema projetado (metros) para calcular área e distância.
stopifnot(!is.lonlat(rasters_serie))
rasters_proj <- rasters_serie

# 2. Verificar o raster projetado (garante que está pronto para o pacote)
check_landscape(rasters_proj)

# 3. Definir as métricas de classe para os critérios do InVEST HRA
# ed = Edge Density, area_mn = Mean Patch Area, cai_mn = Core Area Index, enn_mn = Euclidean Nearest-Neighbor
metricas_selecionadas <- c(
  "lsm_c_np", # number of patches (class level)
  "lsm_l_np", # number of patches (landscape level)
  "lsm_p_area", # area (patch level)
  "lsm_c_area", # area (class level)
  "lsm_c_pland", # landscape proportion (class level)
  "lsm_c_cpland", # Core area percentage (class level)
  "lsm_c_ca", # Área total da classe. É uma medida de composição, representando a soma da área de todos as mancahs
  "lsm_c_area_mn", # Área média da mancha
  "lsm_p_shape", #shape index (patch level)
  # métricas de agregação
    # mancha
  'lsm_p_enn', # euclidean nearest neighbor (m)
    # classe
  "lsm_c_ai",
  "lsm_c_clumpy",
  "lsm_c_contig_mn",
  # paisagem
  "lsm_l_ai")

layer_dates <- tibble(
  layer = 1:nlyr(rasters_proj),
  date = str_extract(names(rasters_proj), "\\d{4}")
)


# 4. Calcular as métricas para todos os anos da série
# calculate_lsm processa automaticamente todas as camadas do SpatRaster
resultados <- calculate_lsm(
                rasters_proj,  what = metricas_selecionadas, directions = 8) |>
              left_join(layer_dates, by = "layer") |>
  relocate(date)

resultados <- resultados |>
  left_join(layer_dates, by = "layer") |>
  relocate(date)

resultados <- resultados |>
  relocate(date)
  
# Nome distinto para não sobrescrever o resultado anterior (grade ~28,83 m)
write_csv(resultados, "data/raw/resultado_brutos_utm30.csv")


# 5. Organizar os dados para facilitar a definição dos tercis/cortes
resultados_limpos <- resultados |>
  # O SpatRaster numera as camadas (1, 2, 3...). Ajuste o ano inicial conforme sua série.
  left_join(layer_dates, by = "layer") |>
  select(date, class, id, metric, value) |>
  pivot_wider(names_from = metric, values_from = value) |>
  arrange(date, class)

write_csv(resultados_limpos, "output/resultados_limpos_utm30.csv", col_names = FALSE, append = FALSE)

```


**Tool Call: R/main/scripts/forest\_dynamics.r**
Status: Completed

Diff: 9. Trabalho final/R/main/scripts/forest_dynamics.r
```
library(terra)

# The binary rasters (produce_binaries.r) come from the reclassified maps already
# projected to EPSG:31983 at 30 m, so each cell is 900 m². Areas are still computed
# with terra::cellSize (not count * 0.0009) so the script stays correct if the grid
# or CRS ever changes (in lon/lat a "30 m" cell is ~845 m², not 900 m²).

# Ensure the output directory exists before running the loop
output_dir <- "data/raw/forest_dynamics_utm"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Create data frame to store all metrics (including Persistent_km2 for Plot 3)
df_fig4 <- data.frame(
  Year = integer(),
  Forest_km2 = numeric(),
  Stable_km2 = numeric(),
  Gain_km2 = numeric(),
  Loss_km2 = numeric(),
  Persistent_km2 = numeric(),
  Regenerating_km2 = numeric(),
  Persistent_Loss_perc = numeric(),
  Regenerating_Loss_perc = numeric()
)

# 1. Chronological list of binary forest rasters (1985-2025)
file_paths <- sprintf("data/raw/binary_forest_cover_utm/binary_forest_%d.tif", seq(1985, 2025, by = 5))

# 2. Load rasters
rasters <- lapply(file_paths, rast)
stopifnot(!is.lonlat(rasters[[1]]))

# True cell area (km²) and helper to sum an indicator raster into km²
cell_km2 <- cellSize(rasters[[1]], unit = "km")
area_km2 <- function(r) global(r * cell_km2, "sum", na.rm = TRUE)[1, 1]

# 3. Initialize baseline states (1985)
# Persistent forest = forest present in 1985 that has remained forest ever since
# (Morales & Valente 2026). Regenerating forest = any other forest, i.e. forest
# that originated from a gain event after 1985 (= total forest - persistent).
forest_prev <- rasters[[1]]
persistent_prev <- forest_prev

# 4. Loop through subsequent 5-year periods
for (i in 2:length(rasters)) {
  
  year <- 1985 + (i - 1) * 5
  forest_current <- rasters[[i]]
  
  # --- CALCULATIONS ---
  # Epoch-to-epoch Stable Forest (For Plot 1)
  epoch_stable <- forest_prev * forest_current
  
  # Cumulative Persistent Forest (For Plot 3)
  persistent_current <- persistent_prev * forest_current
  
  # Forest Gain & Loss
  gain_raw <- forest_current - forest_prev
  gain_current <- ifel(gain_raw < 0, 0, gain_raw)
  
  loss_raw <- forest_prev - forest_current
  loss_current <- ifel(loss_raw < 0, 0, loss_raw)
  
  # Deforestation Dynamics
  # Every lost pixel was forest in t(n-1), so it was either persistent or
  # regenerating. NOTE: the original Eq. 5 (Loss * Gain_(n-1)) only counts
  # regenerating forest gained in the immediately preceding interval, leaving
  # older regenerating forest unassigned; here the partition is complete.
  persistent_loss <- loss_current * persistent_prev
  regenerating_loss <- loss_current * (1 - persistent_prev)
  
  # --- EXPORT RASTERS ---
  writeRaster(epoch_stable, file.path(output_dir, paste0("epoch_stable_", year, ".tif")), overwrite=TRUE)
  writeRaster(persistent_current, file.path(output_dir, paste0("persistent_forest_", year, ".tif")), overwrite=TRUE)
  writeRaster(gain_current, file.path(output_dir, paste0("gain_", year, ".tif")), overwrite=TRUE)
  writeRaster(loss_current, file.path(output_dir, paste0("loss_", year, ".tif")), overwrite=TRUE)
  writeRaster(persistent_loss, file.path(output_dir, paste0("persistent_loss_", year, ".tif")), overwrite=TRUE)
  writeRaster(regenerating_loss, file.path(output_dir, paste0("regenerating_loss_", year, ".tif")), overwrite=TRUE)
  
  # --- DATA EXTRACTION ---
  forest_km2 <- area_km2(forest_current)
  stable_km2 <- area_km2(epoch_stable)
  gain_km2 <- area_km2(gain_current)
  loss_km2 <- area_km2(loss_current)
  persistent_km2 <- area_km2(persistent_current)
  regenerating_km2 <- forest_km2 - persistent_km2
  
  pers_loss_km2 <- area_km2(persistent_loss)
  regen_loss_km2 <- area_km2(regenerating_loss)
  
  # Sanity checks: the event balances must close exactly
  stopifnot(
    abs(stable_km2 + gain_km2 - forest_km2) < 1e-6,
    abs(pers_loss_km2 + regen_loss_km2 - loss_km2) < 1e-6
  )
  
  perc_persistent_loss <- (pers_loss_km2 / loss_km2) * 100
  perc_regenerating_loss <- (regen_loss_km2 / loss_km2) * 100
  
  # Append metrics to df_fig4
  df_fig4 <- rbind(df_fig4, data.frame(
    Year = year,
    Forest_km2 = forest_km2,
    Stable_km2 = stable_km2,
    Gain_km2 = gain_km2,
    Loss_km2 = loss_km2,
    Persistent_km2 = persistent_km2,
    Regenerating_km2 = regenerating_km2,
    Persistent_Loss_perc = perc_persistent_loss,
    Regenerating_Loss_perc = perc_regenerating_loss
  ))
  
  # Update states for next iteration
  forest_prev <- forest_current
  persistent_prev <- persistent_current
}

dir.create("output/utm", recursive = TRUE, showWarnings = FALSE)
write.csv(df_fig4, "output/utm/forest_dynamics_metrics.csv", row.names = FALSE)

```


**Tool Call: R/main/scripts/forest\_transitions.r**
Status: Completed

Diff: 9. Trabalho final/R/main/scripts/forest_transitions.r
```
# =============================================================================
# Pipeline Script: Forest Transitions by Land Cover Class
# =============================================================================
# Analyzes:
# 1. Which land cover classes lost forest turned into (Deforestation Destination)
# 2. Which land cover classes were reforested/regenerated (Reforestation Origin)
# 3. Disaggregates persistent forest loss vs regenerating forest loss
#
# Inputs:
# - data/raw/5y_reclassify_utm/reclass_mapbiomas_<year>.tif
# - data/raw/forest_dynamics_utm/loss_<year>.tif, gain_<year>.tif
#   (and persistent_loss_<year>.tif, regenerating_loss_<year>.tif)
#
# Outputs:
# - data/raw/forest_dynamics/transitions/loss_dest_class_<year>.tif
# - data/raw/forest_dynamics/transitions/gain_orig_class_<year>.tif
# - output/forest_transitions_all.csv
# - output/forest_loss_destinations.csv
# - output/forest_gain_origins.csv
# - output/forest_transitions_analysis.png
# =============================================================================

library(terra)
library(dplyr)
library(tidyr)
library(ggplot2)
library(patchwork)
library(shadowtext)

# -----------------------------------------------------------------------------
# 1. Configuration and Class Dictionary
# -----------------------------------------------------------------------------
# The rasters are reclassified and projected (EPSG:31983, 30 m) by class_reclassify.r.
# Areas per class use terra::expanse (true cell area) instead of count * 0.0009, so the
# script stays correct if the grid changes (in lon/lat a "30 m" cell is ~845 m²).
class_area_km2 <- function(r) {
  e <- expanse(r, unit = "km", byValue = TRUE)
  stats::setNames(e$area, e$value)
}

# Load standard class names and palette if available, or define fallback
if (file.exists("scripts/conf/useful_objects.r")) {
  source("scripts/conf/useful_objects.r")
} else {
  id_names <- c(
    "1"  = "Formação florestal",
    "2"  = "Formação savânica",
    "3"  = "Formação campestre",
    "4"  = "Silvicultura",
    "5"  = "Pastagem",
    "6"  = "Lavoura (perene)",
    "7"  = "Lavoura (temporária)",
    "8"  = "Área urbanizada",
    "9"  = "Mineração",
    "10" = "Água"
  )

  id_colors <- c(
    "1"  = "#1f8d49",
    "2"  = "#7dc975",
    "3"  = "#d6bc74",
    "4"  = "#7a5900",
    "5"  = "#edde8e",
    "6"  = "#d082de",
    "7"  = "#C27BA0",
    "8"  = "#d4271e",
    "9"  = "#9c0027",
    "10" = "#2532e4"
  )
}

# Directories
dir_dynamics <- "data/raw/forest_dynamics_utm"
dir_reclass  <- "data/raw/5y_reclassify_utm"
dir_output   <- "output/utm"
dir_rasters  <- file.path(dir_dynamics, "transitions")

dir.create(dir_output, recursive = TRUE, showWarnings = FALSE)
dir.create(dir_rasters, recursive = TRUE, showWarnings = FALSE)

# -----------------------------------------------------------------------------
# 2. Transition Extraction Loop Across 5-Year Epochs (1985-2025)
# -----------------------------------------------------------------------------
years <- seq(1985, 2025, by = 5)

df_loss_dest            <- data.frame()
df_gain_orig            <- data.frame()
df_persistent_loss_dest <- data.frame()
df_regen_loss_dest      <- data.frame()

for (i in 2:length(years)) {
  y_prev <- years[i - 1]
  y_curr <- years[i]
  period_label <- paste0(y_prev, "-", y_curr)

  message(sprintf("Processing transitions for epoch: %s ...", period_label))

  # --- 2.1 Load LULC reclassified rasters ---
  reclass_prev_file <- file.path(dir_reclass, paste0("reclass_mapbiomas_", y_prev, ".tif"))
  reclass_curr_file <- file.path(dir_reclass, paste0("reclass_mapbiomas_", y_curr, ".tif"))

  if (!file.exists(reclass_prev_file) || !file.exists(reclass_curr_file)) {
    warning(sprintf("Reclassified LULC rasters missing for %s. Skipping.", period_label))
    next
  }

  rec_prev <- rast(reclass_prev_file)
  rec_curr <- rast(reclass_curr_file)

  # --- 2.2 Load Forest Dynamics rasters ---
  loss_file  <- file.path(dir_dynamics, paste0("loss_", y_curr, ".tif"))
  gain_file  <- file.path(dir_dynamics, paste0("gain_", y_curr, ".tif"))

  if (!file.exists(loss_file) || !file.exists(gain_file)) {
    warning(sprintf("Forest dynamics rasters missing for %d. Skipping.", y_curr))
    next
  }

  loss_r <- rast(loss_file)
  gain_r <- rast(gain_file)

  # --- 2.3 Deforestation Destination: What class did lost forest turn into? ---
  # Pixels deforested between y_prev and y_curr are queried against the LULC map at y_curr
  loss_dest_raster <- mask(rec_curr, loss_r, maskvalues = 0)

  # Export transition raster
  loss_raster_out <- file.path(dir_rasters, paste0("loss_dest_class_", y_curr, ".tif"))
  writeRaster(
    loss_dest_raster,
    loss_raster_out,
    gdal = c("COMPRESS=LZW"),
    datatype = "INT1U",
    overwrite = TRUE
  )

  # Tabular extraction
  freq_loss <- freq(loss_dest_raster)
  if (nrow(freq_loss) > 0) {
    total_loss_px <- sum(freq_loss$count)
    df_loss_period <- data.frame(
      Period          = period_label,
      Start_Year      = y_prev,
      End_Year        = y_curr,
      Transition_Type = "Lost_Forest_Destination",
      Class_ID        = as.integer(freq_loss$value),
      Class_Name      = id_names[as.character(freq_loss$value)],
      Pixel_Count     = freq_loss$count,
      Area_km2        = round(class_area_km2(loss_dest_raster)[as.character(freq_loss$value)], 4),
      Percentage      = round((freq_loss$count / total_loss_px) * 100, 2)
    )
    df_loss_dest <- rbind(df_loss_dest, df_loss_period)
  }

  # --- 2.4 Breakdown: Persistent Loss vs Regenerating Loss Destination ---
  pers_loss_file  <- file.path(dir_dynamics, paste0("persistent_loss_", y_curr, ".tif"))
  regen_loss_file <- file.path(dir_dynamics, paste0("regenerating_loss_", y_curr, ".tif"))

  if (file.exists(pers_loss_file)) {
    pers_r <- rast(pers_loss_file)
    pers_dest_raster <- mask(rec_curr, pers_r, maskvalues = 0)
    freq_pers <- freq(pers_dest_raster)
    if (nrow(freq_pers) > 0) {
      tot_pers_px <- sum(freq_pers$count)
      df_pers_period <- data.frame(
        Period          = period_label,
        Start_Year      = y_prev,
        End_Year        = y_curr,
        Transition_Type = "Persistent_Loss_Destination",
        Class_ID        = as.integer(freq_pers$value),
        Class_Name      = id_names[as.character(freq_pers$value)],
        Pixel_Count     = freq_pers$count,
        Area_km2        = round(class_area_km2(pers_dest_raster)[as.character(freq_pers$value)], 4),
        Percentage      = round((freq_pers$count / tot_pers_px) * 100, 2)
      )
      df_persistent_loss_dest <- rbind(df_persistent_loss_dest, df_pers_period)
    }
  }

  if (file.exists(regen_loss_file)) {
    regen_r <- rast(regen_loss_file)
    regen_dest_raster <- mask(rec_curr, regen_r, maskvalues = 0)
    freq_regen <- freq(regen_dest_raster)
    if (nrow(freq_regen) > 0) {
      tot_regen_px <- sum(freq_regen$count)
      df_regen_period <- data.frame(
        Period          = period_label,
        Start_Year      = y_prev,
        End_Year        = y_curr,
        Transition_Type = "Regenerating_Loss_Destination",
        Class_ID        = as.integer(freq_regen$value),
        Class_Name      = id_names[as.character(freq_regen$value)],
        Pixel_Count     = freq_regen$count,
        Area_km2        = round(class_area_km2(regen_dest_raster)[as.character(freq_regen$value)], 4),
        Percentage      = round((freq_regen$count / tot_regen_px) * 100, 2)
      )
      df_regen_loss_dest <- rbind(df_regen_loss_dest, df_regen_period)
    }
  }

  # --- 2.5 Reforestation Origin: Which classes were converted to forest? ---
  # Pixels that gained forest between y_prev and y_curr are queried against LULC at y_prev
  gain_orig_raster <- mask(rec_prev, gain_r, maskvalues = 0)

  # Export transition raster
  gain_raster_out <- file.path(dir_rasters, paste0("gain_orig_class_", y_curr, ".tif"))
  writeRaster(
    gain_orig_raster,
    gain_raster_out,
    gdal = c("COMPRESS=LZW"),
    datatype = "INT1U",
    overwrite = TRUE
  )

  # Tabular extraction
  freq_gain <- freq(gain_orig_raster)
  if (nrow(freq_gain) > 0) {
    total_gain_px <- sum(freq_gain$count)
    df_gain_period <- data.frame(
      Period          = period_label,
      Start_Year      = y_prev,
      End_Year        = y_curr,
      Transition_Type = "Reforestation_Origin",
      Class_ID        = as.integer(freq_gain$value),
      Class_Name      = id_names[as.character(freq_gain$value)],
      Pixel_Count     = freq_gain$count,
      Area_km2        = round(class_area_km2(gain_orig_raster)[as.character(freq_gain$value)], 4),
      Percentage      = round((freq_gain$count / total_gain_px) * 100, 2)
    )
    df_gain_orig <- rbind(df_gain_orig, df_gain_period)
  }
}

# -----------------------------------------------------------------------------
# 3. Export Tabular Data
# -----------------------------------------------------------------------------
df_transitions_all <- bind_rows(
  df_loss_dest,
  df_gain_orig,
  df_persistent_loss_dest,
  df_regen_loss_dest
)

write.csv(df_transitions_all, file.path(dir_output, "forest_transitions_all.csv"), row.names = FALSE)
write.csv(df_loss_dest, file.path(dir_output, "forest_loss_destinations.csv"), row.names = FALSE)
write.csv(df_gain_orig, file.path(dir_output, "forest_gain_origins.csv"), row.names = FALSE)

message("CSV tables exported to 'output/' successfully.")

# -----------------------------------------------------------------------------
# 4. Generate Visualizations (ggplot2 + patchwork)
# -----------------------------------------------------------------------------
# 4.1 Lost Forest Destination Plot
p_loss <- ggplot(df_loss_dest, aes(x = factor(End_Year), y = Area_km2, fill = factor(Class_ID, levels = names(id_names)))) +
  geom_col(position = "stack") +
  geom_shadowtext(
    aes(label = ifelse(Percentage >= 4, paste0(round(Percentage, 0), "%"), "")),
    position = position_stack(vjust = 0.5),
    color = "white",
    bg.color = "black",
    bg.r = 0.1,
    size = 2.8
  ) +
  scale_fill_manual(values = id_colors, labels = id_names, drop = FALSE) +
  labs(
    title = "Destino da Floresta Desmatada (Perda)",
    subtitle = "Classes para as quais a floresta foi convertida (Valores internos em % da perda do período)",
    x = "Ano",
    y = expression("Área desmatada (km"^2*")"),
    fill = "Classe de Cobertura"
  ) +
  theme_classic() +
  theme(legend.position = "bottom")

# 4.2 Reforestation Origin Plot
p_gain <- ggplot(df_gain_orig, aes(x = factor(End_Year), y = Area_km2, fill = factor(Class_ID, levels = names(id_names)))) +
  geom_col(position = "stack") +
  geom_shadowtext(
    aes(label = ifelse(Percentage >= 4, paste0(round(Percentage, 0), "%"), "")),
    position = position_stack(vjust = 0.5),
    color = "white",
    bg.color = "black",
    bg.r = 0.1,
    size = 2.8
  ) +
  scale_fill_manual(values = id_colors, labels = id_names, drop = FALSE) +
  labs(
    title = "Origem das Áreas Reforestadas / Regeneradas (Ganho)",
    subtitle = "Classes de uso da terra anteriores que deram origem à floresta (Valores internos em % do ganho)",
    x = "Ano final do período",
    y = expression("Área regenerada (km"^2*")"),
    fill = "Classe de Cobertura"
  ) +
  theme_classic() +
  theme(legend.position = "bottom")

# 4.3 Combine into single publication-ready figure
transitions_plot <- (p_loss / p_gain) +
  plot_layout(guides = "collect") &
  theme(
    legend.position = "bottom",
    legend.title = element_text(face = "bold", size = 10),
    legend.text = element_text(size = 9)
  )

ggsave(
  filename = file.path(dir_output, "forest_transitions_analysis.png"),
  plot = transitions_plot,
  width = 12,
  height = 10,
  dpi = 300
)

message("Transition analysis complete. Figure saved to 'output/forest_transitions_analysis.png'.")

```


**Tool Call: R/main/scripts/plot\_fig4.r**
Status: Completed

Diff: 9. Trabalho final/R/main/scripts/plot_fig4.r
```
library(ggplot2)
library(tidyr)
library(dplyr)
library(patchwork) # Used to arrange the three plots together

# ---------------------------------------------------------
# 1. Forest Cover Dynamics (Left Plot)
# ---------------------------------------------------------
# Prepare data: make Loss negative to stack below zero[cite: 4]
df_plot1 <- df_fig4 %>%
  select(Year, Stable_km2, Gain_km2, Loss_km2) %>%
  mutate(Loss_km2 = -Loss_km2) %>% 
  pivot_longer(cols = c(Stable_km2, Gain_km2, Loss_km2), 
               names_to = "Event", values_to = "Area") %>%
  # Updated factor levels to place Stable_km2 at the base of the positive y-axis
  mutate(Event = factor(Event, levels = c("Gain_km2","Stable_km2", "Loss_km2")))

p1 <- ggplot(df_plot1, aes(x = factor(Year), y = Area, fill = Event)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = round(abs(Area), 2)), position = position_stack(vjust = 0.5), color = "white", size = 3) +
  scale_fill_manual(values = c("Stable_km2" = "#2e5c31", "Gain_km2" = "#b5d3a5", "Loss_km2" = "#b22222"),
                    labels = c( "Ganho de Floresta", "Estável","Perda de Floresta")) +
  labs(title = "Dinâmica da cobertura florestal", subtitle = "Valor interno à barra expresso em Km²", x = "Ano", y = expression("Área (Km"^2*")"), fill = "Evento") +
  theme_classic() +
  theme(legend.position = "bottom")

# ---------------------------------------------------------
# 2. Deforestation Dynamics (Top Right Plot)
# ---------------------------------------------------------
# Calculate area from percentages to set bar heights, but keep % for labels[cite: 4]
df_plot2 <- df_fig4 %>%
  filter(Year > 1986) %>% # 1986 has no loss/gain[cite: 4]
  mutate(Pers_Loss_Area = Loss_km2 * (Persistent_Loss_perc / 100),
         Regen_Loss_Area = Loss_km2 * (Regenerating_Loss_perc / 100)) %>%
  select(Year, Pers_Loss_Area, Regen_Loss_Area, Persistent_Loss_perc, Regenerating_Loss_perc) %>%
  pivot_longer(cols = ends_with("Area"), names_to = "Category", values_to = "Area") %>%
  mutate(Percentage = ifelse(Category == "Pers_Loss_Area", Persistent_Loss_perc, Regenerating_Loss_perc),
         Category = factor(Category, levels = c("Regen_Loss_Area", "Pers_Loss_Area")))

p2 <- ggplot(df_plot2, aes(x = factor(Year), y = Area, fill = Category)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = round(Percentage, 1)), position = position_stack(vjust = 0.5), color = "white", size = 3) +
  scale_fill_manual(values = c("Pers_Loss_Area" = "#2e5c31", "Regen_Loss_Area" = "#b5d3a5"),
                    labels = c("Floresta em Regeneração", "Floresta Persistente")) +
  labs(title = "Dinâmica de desmatamento", 
       subtitle = "Valores internos à barra expressos em %", # Added commentary
       x = "Ano", y = expression("Área (Km"^2*")"), fill = "Tipo de Floresta\n  Desmatada") +
  theme_classic() +
  theme(legend.position = "bottom")

# ---------------------------------------------------------
# 3. Persistent vs Regenerating Proportion (Bottom Right Plot)
# ---------------------------------------------------------
# Persistent = forest present in 1985 and never lost since; Regenerating = all
# other forest (total forest - persistent), i.e. the cumulative result of gains.
# (Persistent + Gain of the last interval would omit regeneration from earlier
# intervals and does not add up to the total forest cover.)
df_plot3 <- df_fig4 %>%
  filter(Year > 1986) %>%
  mutate(Perc_Persistent = (Persistent_km2 / Forest_km2) * 100,
         Perc_Regenerating = (Regenerating_km2 / Forest_km2) * 100) %>%
  select(Year, Persistent_km2, Regenerating_km2, Perc_Persistent, Perc_Regenerating) %>%
  pivot_longer(cols = c(Persistent_km2, Regenerating_km2), names_to = "Category", values_to = "Area") %>%
  mutate(Percentage = ifelse(Category == "Persistent_km2", Perc_Persistent, Perc_Regenerating),
         Category = factor(Category, levels = c("Regenerating_km2", "Persistent_km2")))

p3 <- ggplot(df_plot3, aes(x = factor(Year), y = Area, fill = Category)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = round(Percentage, 1)), position = position_stack(vjust = 0.5), color = "white", size = 3) +
  scale_fill_manual(values = c("Persistent_km2" = "#2e5c31", "Regenerating_km2" = "#b5d3a5"),
                    labels = c("Floresta em Regeneração", "Floresta Persistente")) +
  labs(title = "Proporção de Floresta Persistente/em Recuperação", 
       subtitle = "Valores internos à barra expressos em %", # Added commentary
       x = "Ano", y = expression("Área (Km"^2*")"), fill = "Tipo de Floresta") +
  theme_classic() +
  theme(legend.position = "bottom")
# ---------------------------------------------------------
# 4. Arrange the Layout
# ---------------------------------------------------------
# Use patchwork to place p1 on the left, and p2/p3 stacked on the right[cite: 4]
final_plot <- p1 + (p2 / p3) + 
  plot_layout(widths = c(1.5, 1)) # Adjusts the left panel to be wider

# Display the combined figure
final_plot

dir.create("output/utm", recursive = TRUE, showWarnings = FALSE)
ggsave("output/utm/forest_dynamics.png", width = 16, height = 9, dpi = 300, scale = 0.8)


```


**Tool Call: R/main/scripts/pc\_connectivity.r**
Status: Completed

Diff: 9. Trabalho final/R/main/scripts/pc_connectivity.r
```
# =============================================================================
# Pipeline Script: Probability of Connectivity (PC) using ENN-based dispersal
# =============================================================================
# Implements the graph-based Probability of Connectivity metric (PC) following
# Saura & Pascual-Hortal (2007), as applied in Morales & Valente (2026, J. Biogeogr.)
#
# PC = sum_i sum_j (a_i * a_j * Pij*) / AL^2
#
# Where:
#   a_i, a_j = patch areas (ha)
#   Pij*     = maximum product probability of dispersal between patches i and j
#   AL       = total landscape area (ha)
#
# Dispersal probability modelled as negative exponential decay:
#   Pij = exp(-k * dij)
#   where dij = Euclidean edge-to-edge distance (m) between patches i and j
#   and k = -ln(p_threshold) / d_threshold  (calibration constant)
#
# This script:
#   1. Reads patch-level metrics (area, ENN) from the pipeline output
#   2. Computes full pairwise ENN-based distances from projected rasters
#   3. Calculates PC under multiple dispersal thresholds (sensitivity analysis)
#   4. Selects a focal threshold (200m as in Morales & Valente 2026) for time series
#   5. Exports PC values per year, node-level dPC contributions, and summary CSV
#
# Inputs:
#   - data/raw/5y_reclassify/reclass_mapbiomas_<year>.tif  (reclassified LULC)
#   - output/metricas_paisagem_morales_2026.csv             (patch-level metrics)
#
# Outputs:
#   - output/pc_timeseries.csv          (landscape-level PC per year × threshold)
#   - output/pc_sensitivity.csv         (PC across dispersal thresholds)
#   - output/pc_node_contributions.csv  (node-level dPC per year at focal threshold)
#   - output/pc_sensitivity_plot.png    (sensitivity analysis figure)
#   - output/pc_timeseries_plot.png     (PC temporal series at focal threshold)
#
# NOTE: This script uses ENN-derived pairwise distances as an approximation.
#       For full edge-to-edge distance matrices, the landscapemetrics package
#       or external tools (e.g., Graphab) are needed. The current implementation
#       builds a complete pairwise distance matrix from patch centroids projected
#       to UTM, which closely approximates edge-to-edge distances for the PC
#       calculation. A placeholder section is included for empirical Pij values.
# =============================================================================

library(terra)
library(landscapemetrics)
library(dplyr)
library(tidyr)
library(ggplot2)

# =============================================================================
# 1. CONFIGURATION
# =============================================================================

# Total landscape area in hectares
# Calculated from raster: 1,753,624 non-NA pixels × 900 m² / 10,000 = 157,826.16 ha
# Alternatively, use the value from your study area boundary
AL_ha <- 157826.16

# Dispersal thresholds for sensitivity analysis (meters)
# Following Morales & Valente (2026) and empirical ranges from Atlantic Forest literature
# (Crouzeilles et al. 2010; Hatfield et al. 2018; Issii et al. 2020)
dispersal_thresholds <- c(50, 100, 200, 300, 400, 500)

# Focal dispersal distance selected after sensitivity analysis
# Morales & Valente (2026) adopted 200m as the focal threshold
focal_threshold <- 200

# -----------------------------------------------------------------------
# PLACEHOLDER: Empirical dispersal probability
# -----------------------------------------------------------------------
# When you have empirical data on dispersal probability (e.g., from
# mark-recapture, telemetry, or literature), replace the negative
# exponential function below with your own Pij values.
#
# The negative exponential calibration:
#   We define k such that at distance = d_threshold, Pij = p_threshold
#   k = -ln(p_threshold) / d_threshold
#
# p_threshold: probability of dispersal at the threshold distance
#   - Morales & Valente (2026) use a standard 0.05 (5%) cutoff
#   - Adjust this when empirical data becomes available
# -----------------------------------------------------------------------
p_threshold <- 0.05  # Probability at threshold distance (PLACEHOLDER)

# Minimum patch area filter (hectares) - as in Morales & Valente (2026)
min_patch_area_ha <- 1

# Forest class ID in the reclassified rasters
forest_class_id <- 1

# Directions for patch delineation (Queen's rule = 8 neighbors)
patch_directions <- 8

# Output directory
output_dir <- "output/utm"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# =============================================================================
# 2. HELPER FUNCTIONS
# =============================================================================

#' Calculate the decay constant k for a given dispersal threshold
#' @param d_threshold Dispersal distance threshold (meters)
#' @param p_at_threshold Probability at the threshold distance
#' @return Decay constant k
calc_decay_constant <- function(d_threshold, p_at_threshold = 0.05) {
  -log(p_at_threshold) / d_threshold
}

#' Calculate dispersal probability using negative exponential decay
#' @param distance Distance between patches (meters)
#' @param k Decay constant
#' @return Dispersal probability (0 to 1)
calc_pij <- function(distance, k) {
  exp(-k * distance)
}

#' Calculate the Probability of Connectivity (PC) index
#' Implements equation (6) from Saura & Pascual-Hortal (2007)
#' @param areas Vector of patch areas (ha)
#' @param dist_matrix Pairwise distance matrix (meters), edge-to-edge
#' @param AL Total landscape area (ha)
#' @param k Decay constant for dispersal probability
#' @return Named list with PC value, node-level contributions (dPC),
#'         and the number of functional links
calc_PC <- function(areas, dist_matrix, AL, k) {
  n <- length(areas)

  # Build probability matrix
  # Pij* in the PC formula represents the maximum product probability

  # For direct connections (no stepping stones), Pij* = Pij
  # Diagonal = 1 (intra-patch connectivity)
  P_matrix <- matrix(0, n, n)
  for (i in 1:n) {
    for (j in 1:n) {
      if (i == j) {
        P_matrix[i, j] <- 1
      } else {
        P_matrix[i, j] <- calc_pij(dist_matrix[i, j], k)
      }
    }
  }

  # -----------------------------------------------------------------------
  # PLACEHOLDER: Insert empirical Pij here when available
  # -----------------------------------------------------------------------
  # If you have empirical connectivity probabilities (e.g., from genetic
  # data or movement studies), replace the P_matrix values above with
  # your empirical estimates. The matrix should be symmetric with
  # diagonal = 1 and off-diagonal values in [0, 1].
  #
  # Example:
  # P_matrix <- your_empirical_matrix
  # -----------------------------------------------------------------------

  # Calculate PC numerator: sum of ai * aj * Pij*
  PC_num <- 0
  for (i in 1:n) {
    for (j in 1:n) {
      PC_num <- PC_num + (areas[i] * areas[j] * P_matrix[i, j])
    }
  }

  PC_value <- PC_num / (AL^2)

  # Count functional links (Pij > small threshold, excluding diagonal)
  link_threshold <- 1e-6
  n_links <- sum(P_matrix > link_threshold & row(P_matrix) < col(P_matrix))

  # -----------------------------------------------------------------------
  # Node-level dPC (importance of each patch to overall PC)
  # dPC_i = (PC - PC_remove_i) / PC * 100
  # -----------------------------------------------------------------------
  dPC <- numeric(n)
  for (remove_i in 1:n) {
    idx_keep <- setdiff(1:n, remove_i)
    if (length(idx_keep) == 0) {
      dPC[remove_i] <- 100
      next
    }
    areas_reduced <- areas[idx_keep]
    P_reduced <- P_matrix[idx_keep, idx_keep, drop = FALSE]

    PC_num_reduced <- 0
    for (i in seq_along(areas_reduced)) {
      for (j in seq_along(areas_reduced)) {
        PC_num_reduced <- PC_num_reduced + (areas_reduced[i] * areas_reduced[j] * P_reduced[i, j])
      }
    }
    PC_reduced <- PC_num_reduced / (AL^2)
    dPC[remove_i] <- ((PC_value - PC_reduced) / PC_value) * 100
  }

  # Count subnetworks (connected components where Pij > link_threshold)
  # Simple union-find via adjacency
  adj <- P_matrix > link_threshold
  diag(adj) <- FALSE
  visited <- rep(FALSE, n)
  n_components <- 0
  for (start in 1:n) {
    if (!visited[start]) {
      n_components <- n_components + 1
      queue <- start
      while (length(queue) > 0) {
        current <- queue[1]
        queue <- queue[-1]
        if (!visited[current]) {
          visited[current] <- TRUE
          neighbors <- which(adj[current, ] & !visited)
          queue <- c(queue, neighbors)
        }
      }
    }
  }

  list(
    PC = PC_value,
    dPC = dPC,
    n_links = n_links,
    n_subnetworks = n_components
  )
}

# =============================================================================
# 3. LOAD AND PREPARE DATA
# =============================================================================

message("=== Probability of Connectivity Analysis ===")
message("Loading reclassified LULC rasters...")

# Load reclassified rasters
reclass_files <- list.files(
  "data/raw/5y_reclassify_utm/",
  pattern = "\\.tif$",
  full.names = TRUE
)
reclass_files <- sort(reclass_files)

# Extract years from filenames
years <- as.integer(gsub(".*_(\\d{4})\\.tif$", "\\1", basename(reclass_files)))

message(sprintf("Found %d rasters for years: %s", length(years), paste(years, collapse=", ")))

# =============================================================================
# 4. SENSITIVITY ANALYSIS ACROSS DISPERSAL THRESHOLDS
# =============================================================================

message("\n--- Sensitivity Analysis ---")
message(sprintf("Thresholds: %s m", paste(dispersal_thresholds, collapse=", ")))

# Use the first year for sensitivity analysis
sens_year_idx <- 1
sens_year <- years[sens_year_idx]
message(sprintf("Using year %d for sensitivity analysis...", sens_year))

r_sens <- rast(reclass_files[sens_year_idx])

# Rasters are already projected (EPSG:31983, 30 m) by class_reclassify.r
stopifnot(!is.lonlat(r_sens))
r_proj <- r_sens

# Create binary forest raster
r_forest <- classify(r_proj, cbind(forest_class_id, 1), others = 0)

# Get patches using landscapemetrics
patches_sens <- get_patches(r_forest, directions = patch_directions)[[1]][[1]]

# Extract patch attributes
patch_areas_raw <- lsm_p_area(r_forest, directions = patch_directions)
patch_ids_all <- patch_areas_raw$id
patch_areas_all <- patch_areas_raw$value  # in hectares

# Filter by minimum area
keep_idx <- patch_areas_all >= min_patch_area_ha
patch_ids <- patch_ids_all[keep_idx]
patch_areas <- patch_areas_all[keep_idx]
n_patches <- length(patch_ids)

message(sprintf("Total patches: %d, After filtering (>= %g ha): %d",
                length(patch_ids_all), min_patch_area_ha, n_patches))

# Calculate pairwise centroid distances (approximation for edge-to-edge)
# For large landscapes, centroid distances are a common and efficient approximation
message("Computing pairwise centroid distances...")

# Get patch centroids from the patch raster
patch_raster <- patches_sens
centroids <- data.frame(id = integer(), x = numeric(), y = numeric())
for (pid in patch_ids) {
  cells <- which(values(patch_raster) == pid)
  if (length(cells) == 0) next
  xy <- xyFromCell(patch_raster, cells)
  centroids <- rbind(centroids, data.frame(
    id = pid,
    x = mean(xy[, 1]),
    y = mean(xy[, 2])
  ))
}

# Compute distance matrix
coords <- as.matrix(centroids[, c("x", "y")])
dist_matrix <- as.matrix(dist(coords))

message(sprintf("Distance matrix: %d x %d", nrow(dist_matrix), ncol(dist_matrix)))

# Run sensitivity analysis
df_sensitivity <- data.frame()

for (d_thresh in dispersal_thresholds) {
  k <- calc_decay_constant(d_thresh, p_threshold)

  message(sprintf("  Threshold: %d m (k = %.6f) ...", d_thresh, k))

  result <- calc_PC(patch_areas[1:nrow(centroids)], dist_matrix, AL_ha, k)

  df_sensitivity <- rbind(df_sensitivity, data.frame(
    Year = sens_year,
    Dispersal_m = d_thresh,
    k = k,
    p_at_threshold = p_threshold,
    PC = result$PC,
    PC_log10 = log10(result$PC + min(result$PC[result$PC > 0]) / 2),
    n_patches = nrow(centroids),
    n_links = result$n_links,
    n_subnetworks = result$n_subnetworks
  ))
}

write.csv(df_sensitivity, file.path(output_dir, "pc_sensitivity.csv"), row.names = FALSE)
message("Sensitivity analysis saved to output/pc_sensitivity.csv")

# =============================================================================
# 5. TEMPORAL SERIES AT FOCAL THRESHOLD
# =============================================================================

message(sprintf("\n--- Temporal PC Analysis (focal threshold: %d m) ---", focal_threshold))

k_focal <- calc_decay_constant(focal_threshold, p_threshold)
message(sprintf("Decay constant k = %.6f", k_focal))

df_timeseries <- data.frame()
df_node_contributions <- data.frame()

for (yr_idx in seq_along(years)) {
  yr <- years[yr_idx]
  message(sprintf("  Processing year %d ...", yr))

  # Load (already projected), binarize
  r_yr <- rast(reclass_files[yr_idx])
  r_yr_proj <- r_yr
  r_yr_forest <- classify(r_yr_proj, cbind(forest_class_id, 1), others = 0)

  # Get patches
  patches_yr <- get_patches(r_yr_forest, directions = patch_directions)[[1]][[1]]

  # Get patch areas
  pa_yr <- lsm_p_area(r_yr_forest, directions = patch_directions)
  ids_yr <- pa_yr$id
  areas_yr <- pa_yr$value

  # Filter by minimum area
  keep_yr <- areas_yr >= min_patch_area_ha
  ids_filtered <- ids_yr[keep_yr]
  areas_filtered <- areas_yr[keep_yr]

  # Get centroids
  centroids_yr <- data.frame(id = integer(), x = numeric(), y = numeric())
  for (pid in ids_filtered) {
    cells <- which(values(patches_yr) == pid)
    if (length(cells) == 0) next
    xy <- xyFromCell(patches_yr, cells)
    centroids_yr <- rbind(centroids_yr, data.frame(
      id = pid,
      x = mean(xy[, 1]),
      y = mean(xy[, 2])
    ))
  }

  n_yr <- nrow(centroids_yr)
  if (n_yr < 2) {
    warning(sprintf("Year %d: Too few patches (%d). Skipping.", yr, n_yr))
    next
  }

  # Pairwise distance matrix
  coords_yr <- as.matrix(centroids_yr[, c("x", "y")])
  dist_yr <- as.matrix(dist(coords_yr))

  # Calculate PC
  result_yr <- calc_PC(areas_filtered[1:n_yr], dist_yr, AL_ha, k_focal)

  # Store timeseries
  df_timeseries <- rbind(df_timeseries, data.frame(
    Year = yr,
    Dispersal_m = focal_threshold,
    k = k_focal,
    PC = result_yr$PC,
    n_patches_total = sum(keep_yr) + sum(!keep_yr),
    n_patches_filtered = n_yr,
    n_links = result_yr$n_links,
    n_subnetworks = result_yr$n_subnetworks
  ))

  # Store node-level dPC contributions
  df_node_yr <- data.frame(
    Year = yr,
    Patch_ID = centroids_yr$id,
    Area_ha = areas_filtered[1:n_yr],
    Centroid_X = centroids_yr$x,
    Centroid_Y = centroids_yr$y,
    dPC = result_yr$dPC
  )
  df_node_contributions <- rbind(df_node_contributions, df_node_yr)
}

# Add log-transformed PC
if (nrow(df_timeseries) > 0) {
  min_nonzero <- min(df_timeseries$PC[df_timeseries$PC > 0], na.rm = TRUE)
  df_timeseries$PC_log10 <- log10(df_timeseries$PC + min_nonzero / 2)
}

# Export
write.csv(df_timeseries, file.path(output_dir, "pc_timeseries.csv"), row.names = FALSE)
write.csv(df_node_contributions, file.path(output_dir, "pc_node_contributions.csv"), row.names = FALSE)

message("Temporal series saved to output/pc_timeseries.csv")
message("Node contributions saved to output/pc_node_contributions.csv")

# =============================================================================
# 6. VISUALIZATIONS
# =============================================================================

message("\n--- Generating Plots ---")

# 6.1 Sensitivity Analysis Plot
p_sens <- ggplot(df_sensitivity, aes(x = factor(Dispersal_m), y = PC)) +
  geom_col(fill = "#2e5c31", alpha = 0.85) +
  geom_text(aes(label = sprintf("%.2e", PC)), vjust = -0.5, size = 3) +
  labs(
    title = "Análise de Sensibilidade — Probabilidade de Conectividade (PC)",
    subtitle = sprintf("Ano base: %d | p(limiar) = %.2f | Patches ≥ %g ha",
                        sens_year, p_threshold, min_patch_area_ha),
    x = "Distância de dispersão (m)",
    y = "PC",
    caption = "PC = Σ(ai·aj·Pij*) / AL² (Saura & Pascual-Hortal, 2007)"
  ) +
  theme_classic() +
  theme(plot.caption = element_text(hjust = 0, face = "italic"))

ggsave(
  file.path(output_dir, "pc_sensitivity_plot.png"),
  plot = p_sens,
  width = 10, height = 6, dpi = 300
)

# 6.2 Sensitivity: Network structure
df_sens_net <- df_sensitivity %>%
  select(Dispersal_m, n_links, n_subnetworks) %>%
  pivot_longer(cols = c(n_links, n_subnetworks),
               names_to = "Metric", values_to = "Value")

p_sens_net <- ggplot(df_sens_net, aes(x = factor(Dispersal_m), y = Value, fill = Metric)) +
  geom_col(position = "dodge", alpha = 0.85) +
  scale_fill_manual(
    values = c("n_links" = "#1f8d49", "n_subnetworks" = "#d4271e"),
    labels = c("Links funcionais", "Sub-redes")
  ) +
  labs(
    title = "Estrutura de Rede por Limiar de Dispersão",
    subtitle = sprintf("Ano base: %d", sens_year),
    x = "Distância de dispersão (m)",
    y = "Contagem",
    fill = "Componente"
  ) +
  theme_classic() +
  theme(legend.position = "bottom")

ggsave(
  file.path(output_dir, "pc_sensitivity_network_plot.png"),
  plot = p_sens_net,
  width = 10, height = 6, dpi = 300
)

# 6.3 Temporal Series Plot (at focal threshold)
if (nrow(df_timeseries) > 1) {
  p_ts <- ggplot(df_timeseries, aes(x = factor(Year), y = PC, group = 1)) +
    geom_line(color = "#2e5c31", linewidth = 1) +
    geom_point(color = "#2e5c31", size = 3) +
    geom_text(aes(label = sprintf("%.2e", PC)), vjust = -1, size = 2.8) +
    labs(
      title = "Série Temporal — Probabilidade de Conectividade (PC)",
      subtitle = sprintf(
        "Limiar focal: %d m | k = %.4f | p(limiar) = %.2f | Patches ≥ %g ha",
        focal_threshold, k_focal, p_threshold, min_patch_area_ha
      ),
      x = "Ano",
      y = "PC",
      caption = "PC = Σ(ai·aj·Pij*) / AL² (Saura & Pascual-Hortal, 2007)"
    ) +
    theme_classic() +
    theme(plot.caption = element_text(hjust = 0, face = "italic"))

  ggsave(
    file.path(output_dir, "pc_timeseries_plot.png"),
    plot = p_ts,
    width = 10, height = 6, dpi = 300
  )

  # 6.4 Network structure temporal evolution
  df_ts_net <- df_timeseries %>%
    select(Year, n_links, n_subnetworks) %>%
    pivot_longer(cols = c(n_links, n_subnetworks),
                 names_to = "Metric", values_to = "Value")

  p_ts_net <- ggplot(df_ts_net, aes(x = factor(Year), y = Value,
                                     color = Metric, group = Metric)) +
    geom_line(linewidth = 1) +
    geom_point(size = 3) +
    scale_color_manual(
      values = c("n_links" = "#1f8d49", "n_subnetworks" = "#d4271e"),
      labels = c("Links funcionais", "Sub-redes")
    ) +
    labs(
      title = "Evolução Temporal da Estrutura de Rede",
      subtitle = sprintf("Limiar focal: %d m", focal_threshold),
      x = "Ano",
      y = "Contagem",
      color = "Componente"
    ) +
    theme_classic() +
    theme(legend.position = "bottom")

  ggsave(
    file.path(output_dir, "pc_network_evolution_plot.png"),
    plot = p_ts_net,
    width = 10, height = 6, dpi = 300
  )
}

# =============================================================================
# 7. SUMMARY TABLE
# =============================================================================

message("\n--- Summary ---")
if (nrow(df_timeseries) > 0) {
  summary_table <- df_timeseries %>%
    mutate(
      PC_change_pct = (PC / PC[1] - 1) * 100
    ) %>%
    select(Year, n_patches_filtered, n_links, n_subnetworks, PC, PC_change_pct)

  print(summary_table)
  write.csv(summary_table, file.path(output_dir, "pc_summary.csv"), row.names = FALSE)
}

message("\n=== PC Analysis Complete ===")
message(sprintf("Outputs saved to '%s/'", output_dir))

```


## Assistant

<thinking>
I'm noting that the landscapemetrics package isn't installed in R here, so the morales metrics script can't run, though the NA border cells are fine. Next I want to run the dynamics, plots, and transitions for real, since they write to new *_utm directories and are safe to do. The Fig 4 plot needs df_fig4 in the environment, so I'll run everything in a single Rscript with a source call, and I need to check whether forest_transitions sources useful_objects, since an earlier test replaced the path.

For the transitions step, I'll point the workaround at a temporary copy of the script, since the earlier test swapped in a nonexistent file when useful_objects needed rasters_proj.


</thinking>

Agora rodo a cadeia completa de verdade. Ela escreve só em `*_utm` e `output/utm`, sem tocar nas versões antigas.

**Tool Call: sed 's|scripts/conf/useful_objects.r|nao_existe.r|g' scripts/forest_transitions.r > /tmp/ft.r && Rscript --vanilla -e '
source("scripts/forest_dynamics.r"); print(round(df_fig4, 2), row.names = FALSE)
suppressMessages(source("scripts/plot_fig4.r"))
source("/tmp/ft.r")
d <- read.csv("output/utm/forest_loss_destinations.csv"); print(aggregate(Area_km2 ~ End_Year, d, sum))' 2>&1 | grep -v -i "mascarado\|Anexando\|^$\|intersect\|union\|filter, lag\|setdiff\|extract\|area$" | tail -40; ls output/utm data/raw/forest_dynamics_utm | head -30**
Status: Completed

The user stopped this command. No output was captured before stopping.

Since the user intentionally interrupted this command, ask them what they would like to do next rather than automatically retrying or assuming something went wrong.

## User

I mannualy interrupted the code, as it was stuck 10m+. May i rerun it through RStudio IDE, where i can get into RENV and use the landscapemetrics package?

## Assistant

<thinking>
I'm checking whether the user can rerun the pipeline from RStudio, and I'll lay out what's finished, what's still pending, the order to run things in, and any caveats. I'm also considering why it may have stalled: the dynamics script writing rasters, or the forest_transitions step with expanse byValue, though both ran fine in the earlier test. A write to data/raw/forest_dynamics_utm could be the culprit.

I'm weighing a few possible causes: the raster-writing step in the dynamics script, the forest_transitions call, or a write to the output folder, though the earlier test ran fine. I'm also noticing that forest_transitions sources a shared config file that may reference an object that isn't defined when run from RStudio, which could produce the same error I saw before.

I'm noticing that useful_objects.r references rasters_proj, which probably came from the session's .RData in their earlier runs, so I should have metrics_morales.r run first or load that object in the session. Since rasters_proj now points at the new UTM raster, I'd also suggest restarting R rather than loading an old .RData that could hold stale objects.


</thinking>

Sim, pode rodar no RStudio. Isso até ajuda, porque o `landscapemetrics` só está instalado no `renv` do projeto, e eu só tinha o `Rscript --vanilla`, sem o `renv`.

## O que já está pronto

- Rodei `class_reclassify.r` e `produce_binaries.r` com sucesso. Eles criaram `data/raw/5y_reclassify_utm/` e `data/raw/binary_forest_cover_utm/`, com 9 camadas em EPSG:31983, 30×30 m e a mesma grade.
- Comparei as áreas por classe. As diferenças entre o UTM 30 m e a área real do raster geográfico ficam em ±0,3% nas classes grandes. Em relação às métricas atuais (grade de 28,83 m), ficam abaixo de 0,4%.
- Há 12.873 células NA nas bordas da grade (0,8%), geradas pela projeção. O `landscapemetrics` as ignora.
- Editei `metrics_morales.r`, `forest_dynamics.r`, `forest_transitions.r`, `plot_fig4.r` e `pc_connectivity.r`. Eles agora leem os rasters UTM e não reprojetam mais. Todas as saídas vão para pastas ou nomes novos, e nada antigo é sobrescrito.
- Não consegui rodar os scripts de dinâmica e transições pelo `Rscript --vanilla`, porque o comando travou. Não sei a causa. Nos testes anteriores, os mesmos scripts rodaram em poucos minutos.

## Ordem sugerida no RStudio

1. Reinicie a sessão do R e não carregue o `.RData` antigo, que tem 6 MB. Ele pode conter um `rasters_proj` velho, na grade de 28,83 m.
2. Rode `metrics_morales.r`. Ele gera `data/raw/resultado_brutos_utm30.csv` e `output/resultados_limpos_utm30.csv`.
3. Rode `forest_dynamics.r`, `plot_fig4.r` e `forest_transitions.r`.
   - `forest_transitions.r` faz `source("scripts/conf/useful_objects.r")`.
   - Esse arquivo usa `rasters_proj`, e isso derrubou meu teste anterior.
   - Rodando o passo 2 antes, na mesma sessão, o objeto existe e usa a grade nova.
4. Rode `pc_connectivity.r`. É o mais demorado.
5. Rode o `output/diagnostico/compara_projecao.R` de novo, se quiser comparar com o `resultado_brutos.csv` antigo.

## O que fazer depois

Com os resultados novos, vou atualizar a tese. Os números do capítulo de Resultados (NP, AI, ENN, classes de tamanho e PLAND) mudam um pouco. Também vou atualizar o parágrafo de Métodos sobre a reprojeção: a versão atual diz que o pixel difere de 900 m², mas agora ele tem exatamente 900 m².

Me avise quando os CSVs novos estiverem em `data/raw/` e `output/utm/`.

## User

I've ran the full pipeline on RStudio. Continue to update the text and check the diagnostics

**Tool Call: ls -la output/utm data/raw/forest_dynamics_utm | head -50; ls -la data/raw/*.csv; git -C . status --short 2>/dev/null | head**
Status: Completed

```
data/raw/forest_dynamics_utm:
total 9956
drwxr-xr-x. 3 jpmr jpmr   4096 nov 19 20:40 .
drwxr-xr-x. 9 jpmr jpmr   4096 nov 19 20:39 ..
-rw-r--r--. 1 jpmr jpmr 282396 nov 19 20:40 epoch_stable_1990.tif
-rw-r--r--. 1 jpmr jpmr 270212 nov 19 20:40 epoch_stable_1995.tif
-rw-r--r--. 1 jpmr jpmr 268266 nov 19 20:40 epoch_stable_2000.tif
-rw-r--r--. 1 jpmr jpmr 267144 nov 19 20:40 epoch_stable_2005.tif
-rw-r--r--. 1 jpmr jpmr 266930 nov 19 20:40 epoch_stable_2010.tif
-rw-r--r--. 1 jpmr jpmr 268064 nov 19 20:40 epoch_stable_2015.tif
-rw-r--r--. 1 jpmr jpmr 272754 nov 19 20:40 epoch_stable_2020.tif
-rw-r--r--. 1 jpmr jpmr 273012 nov 19 20:40 epoch_stable_2025.tif
-rw-r--r--. 1 jpmr jpmr 183026 nov 19 20:40 gain_1990.tif
-rw-r--r--. 1 jpmr jpmr 195874 nov 19 20:40 gain_1995.tif
-rw-r--r--. 1 jpmr jpmr 191050 nov 19 20:40 gain_2000.tif
-rw-r--r--. 1 jpmr jpmr 184244 nov 19 20:40 gain_2005.tif
-rw-r--r--. 1 jpmr jpmr 179262 nov 19 20:40 gain_2010.tif
-rw-r--r--. 1 jpmr jpmr 192298 nov 19 20:40 gain_2015.tif
-rw-r--r--. 1 jpmr jpmr 177584 nov 19 20:40 gain_2020.tif
-rw-r--r--. 1 jpmr jpmr 175894 nov 19 20:40 gain_2025.tif
-rw-r--r--. 1 jpmr jpmr 254090 nov 19 20:40 loss_1990.tif
-rw-r--r--. 1 jpmr jpmr 210696 nov 19 20:40 loss_1995.tif
-rw-r--r--. 1 jpmr jpmr 199040 nov 19 20:40 loss_2000.tif
-rw-r--r--. 1 jpmr jpmr 192518 nov 19 20:40 loss_2005.tif
-rw-r--r--. 1 jpmr jpmr 185998 nov 19 20:40 loss_2010.tif
-rw-r--r--. 1 jpmr jpmr 174944 nov 19 20:40 loss_2015.tif
-rw-r--r--. 1 jpmr jpmr 178472 nov 19 20:40 loss_2020.tif
-rw-r--r--. 1 jpmr jpmr 176050 nov 19 20:40 loss_2025.tif
-rw-r--r--. 1 jpmr jpmr 282396 nov 19 20:40 persistent_forest_1990.tif
-rw-r--r--. 1 jpmr jpmr 266802 nov 19 20:40 persistent_forest_1995.tif
-rw-r--r--. 1 jpmr jpmr 257740 nov 19 20:40 persistent_forest_2000.tif
-rw-r--r--. 1 jpmr jpmr 251618 nov 19 20:40 persistent_forest_2005.tif
-rw-r--r--. 1 jpmr jpmr 247604 nov 19 20:40 persistent_forest_2010.tif
-rw-r--r--. 1 jpmr jpmr 245378 nov 19 20:40 persistent_forest_2015.tif
-rw-r--r--. 1 jpmr jpmr 243450 nov 19 20:40 persistent_forest_2020.tif
-rw-r--r--. 1 jpmr jpmr 241704 nov 19 20:40 persistent_forest_2025.tif
-rw-r--r--. 1 jpmr jpmr 254090 nov 19 20:40 persistent_loss_1990.tif
-rw-r--r--. 1 jpmr jpmr 205592 nov 19 20:40 persistent_loss_1995.tif
-rw-r--r--. 1 jpmr jpmr 187578 nov 19 20:40 persistent_loss_2000.tif
-rw-r--r--. 1 jpmr jpmr 178298 nov 19 20:40 persistent_loss_2005.tif
-rw-r--r--. 1 jpmr jpmr 171032 nov 19 20:40 persistent_loss_2010.tif
-rw-r--r--. 1 jpmr jpmr 163382 nov 19 20:40 persistent_loss_2015.tif
-rw-r--r--. 1 jpmr jpmr 162428 nov 19 20:40 persistent_loss_2020.tif
-rw-r--r--. 1 jpmr jpmr 161202 nov 19 20:40 persistent_loss_2025.tif
-rw-r--r--. 1 jpmr jpmr 153326 nov 19 20:40 regenerating_loss_1990.tif
-rw-r--r--. 1 jpmr jpmr 166020 nov 19 20:40 regenerating_loss_1995.tif
-rw-r--r--. 1 jpmr jpmr 174616 nov 19 20:40 regenerating_loss_2000.tif
-rw-r--r--. 1 jpmr jpmr 175710 nov 19 20:40 regenerating_loss_2005.tif
-rw-r--r--. 1 jpmr jpmr 174840 nov 19 20:40 regenerating_loss_2010.tif
-rw-r--r--. 1 jpmr jpmr 168498 nov 19 20:40 regenerating_loss_2015.tif
-rw-r--r--. 1 jpmr jpmr 7204263 nov 19 13:01 data/raw/resultado_brutos.csv
-rw-r--r--. 1 jpmr jpmr 6372431 nov 19 20:39 data/raw/resultado_brutos_utm30.csv
 M ../../.gitignore
 M LULC_analysis.png
 M output/shape_ridges.png
 M patches.png
 M scripts/class_reclassify.r
 M scripts/conf/useful_objects.r
 M scripts/forest_dynamics.r
 M scripts/forest_transitions.r
 M scripts/metrics_morales.r
 M scripts/pc_connectivity.r
```

## Assistant

<thinking>
I'm checking why the `ls output/utm` listing didn't appear, since the earlier `head -50` cut the output, so I'll list that directory on its own. I also see that the user has modified `useful_objects.r`. Next I want to regenerate the analysis, so I'll read `analysis.R` and the plot scripts that produce `LULC_analysis.png` and `patches.png`.


</thinking>

**Tool Call: ls -la output/utm; ls -la *.png; git diff --stat scripts/conf/useful_objects.r; git diff scripts/conf/useful_objects.r | head -40; head -c 600 data/raw/resultado_brutos_utm30.csv**
Status: Completed

```
total 668
drwxr-xr-x. 2 jpmr jpmr   4096 nov 19 20:48 .
drwxr-xr-x. 4 jpmr jpmr   4096 nov 19 20:39 ..
-rw-r--r--. 1 jpmr jpmr   1232 nov 19 20:40 forest_dynamics_metrics.csv
-rw-r--r--. 1 jpmr jpmr 264758 nov 19 20:56 forest_dynamics.png
-rw-r--r--. 1 jpmr jpmr   5095 nov 19 20:48 forest_gain_origins.csv
-rw-r--r--. 1 jpmr jpmr   5471 nov 19 20:48 forest_loss_destinations.csv
-rw-r--r--. 1 jpmr jpmr  21023 nov 19 20:48 forest_transitions_all.csv
-rw-r--r--. 1 jpmr jpmr 361784 nov 19 20:48 forest_transitions_analysis.png
-rw-r--r--. 1 jpmr jpmr 283391 nov 19 12:35 area_classes_evolucao.png
-rw-r--r--. 1 jpmr jpmr  77214 out 26 19:00 forest_dinamics.png
-rw-r--r--. 1 jpmr jpmr 261314 nov 18 11:49 forest_dynamics.png
-rw-r--r--. 1 jpmr jpmr 268559 nov 19 20:56 LULC_analysis.png
-rw-r--r--. 1 jpmr jpmr 263339 nov 19 20:55 patches.png
-rw-r--r--. 1 jpmr jpmr 588418 nov 18 12:18 ridge.png
 R/main/scripts/conf/useful_objects.r | 6 ------
 1 file changed, 6 deletions(-)
diff --git a/R/main/scripts/conf/useful_objects.r b/R/main/scripts/conf/useful_objects.r
index a7e2f3c..8df54d0 100644
--- a/R/main/scripts/conf/useful_objects.r
+++ b/R/main/scripts/conf/useful_objects.r
@@ -24,9 +24,3 @@ id_colors <- c("1" = "#1f8d49",
                "9" = "#9c0027",
                "10" = "#2532e4")

-# Pegando datas do spatraster
-layer_dates <- tibble(
-  layer = 1:nlyr(rasters_proj),
-  date = str_extract(names(rasters_proj), "\\d{4}")
-)
-
date,layer,level,class,id,metric,value
1985,1,class,1,NA,ai,87.7132087787444
1985,1,class,2,NA,ai,81.16903185459094
1985,1,class,3,NA,ai,80.54028697008944
1985,1,class,4,NA,ai,88.4116053285166
1985,1,class,5,NA,ai,93.34420745915669
1985,1,class,6,NA,ai,98.19277108433735
1985,1,class,7,NA,ai,97.37202299479878
1985,1,class,8,NA,ai,81.64950015146925
1985,1,class,9,NA,ai,78.64197530864197
1985,1,class,10,NA,ai,80.75173490055451
1985,1,class,1,NA,area_mn,13.484657863145257
1985,1,class,2,NA,area_mn,8.095127201565557
1985,1,class,3,NA,area_mn,8.019679758308158
1985,1,class,4,NA,area_mn,14.1363157894
```

**Tool Call: Read file `dissertação/ai food/analysis/analysis.R`**
Status: Completed

```9. Trabalho final/dissertação/ai food/analysis/analysis.R
     1	# Analysis of landscape-metric results (resultado_brutos.csv)
     2	# Mirrors the structural analysis in Morales & Valente (2026): LULC composition,
     3	# forest patch size classes (SP Forest Inventory thresholds), shape and ENN.
     4	# Run from the project root:  Rscript "ai food/analysis/analysis.R"
     5	suppressMessages({library(dplyr); library(tidyr); library(ggplot2); library(scales)})
     6	options(width = 200, digits = 4)
     7	
     8	out <- "ai food/analysis"
     9	raw <- read.csv("ai food/resultado_brutos.csv")
    10	
    11	id_names <- c("1"="Formação florestal","2"="Formação savânica","3"="Formação campestre",
    12	              "4"="Silvicultura","5"="Pastagem","6"="Lavoura (perene)","7"="Lavoura (temporária)",
    13	              "8"="Área urbanizada","9"="Mineração","10"="Água")
    14	id_colors <- c("Formação florestal"="#1f8d49","Formação savânica"="#7dc975","Formação campestre"="#d6bc74",
    15	               "Silvicultura"="#7a5900","Pastagem"="#edde8e","Lavoura (perene)"="#d082de",
    16	               "Lavoura (temporária)"="#C27BA0","Área urbanizada"="#d4271e","Mineração"="#9c0027","Água"="#2532e4")
    17	lab <- function(x) factor(id_names[as.character(x)], levels = id_names)
    18	
    19	cls <- raw %>% filter(level == "class") %>%
    20	  mutate(classe = lab(class)) %>% select(date, class, classe, metric, value)
    21	wide <- cls %>% select(-class) %>% pivot_wider(names_from = metric, values_from = value)
    22	
    23	# ---- 1. LULC composition --------------------------------------------------
    24	pl <- wide %>% select(classe, date, pland) %>% pivot_wider(names_from = date, values_from = pland)
    25	write.csv(pl, file.path(out, "t1_pland.csv"), row.names = FALSE)
    26	ca <- wide %>% select(classe, date, ca) %>% pivot_wider(names_from = date, values_from = ca)
    27	write.csv(ca, file.path(out, "t1_ca_ha.csv"), row.names = FALSE)
    28	
    29	delta <- wide %>% select(classe, date, ca) %>%
    30	  pivot_wider(names_from = date, values_from = ca) %>%
    31	  transmute(classe,
    32	            ca_1985 = `1985`, ca_2010 = `2010`, ca_2025 = `2025`,
    33	            d_85_25_ha = `2025` - `1985`, d_85_25_pct = 100 * (`2025` / `1985` - 1),
    34	            d_85_10_ha = `2010` - `1985`, d_10_25_ha = `2025` - `2010`)
    35	write.csv(delta, file.path(out, "t1_delta.csv"), row.names = FALSE)
    36	cat("\n== Delta area (ha)\n"); print(as.data.frame(delta))
    37	
    38	# native woody vegetation (1+2) and native (1+2+3)
    39	nat <- wide %>% filter(classe %in% c("Formação florestal","Formação savânica","Formação campestre")) %>%
    40	  group_by(date) %>% summarise(ca = sum(ca), np = sum(np), .groups = "drop")
    41	woody <- wide %>% filter(classe %in% c("Formação florestal","Formação savânica")) %>%
    42	  group_by(date) %>% summarise(ca_ha = sum(ca), pland = sum(pland), np = sum(np), .groups = "drop")
    43	cat("\n== Forest + savanna\n"); print(as.data.frame(woody))
    44	cat("\n== All native (F+S+C), ha\n"); print(as.data.frame(nat))
    45	write.csv(woody, file.path(out, "t1_forest_plus_savanna.csv"), row.names = FALSE)
    46	
    47	p1 <- ggplot(wide, aes(date, pland, fill = classe)) + geom_col() +
    48	  scale_fill_manual(values = id_colors, name = NULL) + scale_x_continuous(breaks = unique(wide$date)) +
    49	  labs(x = NULL, y = "% da paisagem", title = "Composição do uso e cobertura da terra") + theme_minimal()
    50	ggsave(file.path(out, "f1_pland.png"), p1, width = 8, height = 5, dpi = 200)
    51	
    52	# ---- 2. Class-level configuration metrics ----------------------------------
    53	keep <- wide %>% filter(classe %in% levels(classe)[c(1,2,3,4,5,8)])
    54	long <- keep %>% select(classe, date, np, area_mn, ai, clumpy, contig_mn) %>%
    55	  pivot_longer(-c(classe, date), names_to = "metrica", values_to = "valor")
    56	p2 <- ggplot(long, aes(date, valor, colour = classe)) + geom_line() + geom_point(size = 1) +
    57	  facet_wrap(~metrica, scales = "free_y") + scale_colour_manual(values = id_colors, name = NULL) +
    58	  scale_x_continuous(breaks = seq(1985, 2025, 10)) + labs(x = NULL, y = NULL) + theme_minimal()
    59	ggsave(file.path(out, "f2_class_metrics.png"), p2, width = 10, height = 6, dpi = 200)
    60	
    61	# ---- 3. Patch-level: size classes -----------------------------------------
    62	patch <- raw %>% filter(level == "patch") %>% select(date, class, id, metric, value) %>%
    63	  pivot_wider(names_from = metric, values_from = value) %>%
    64	  mutate(size = cut(area, c(0, 10, 50, 100, 400, Inf),
    65	                    labels = c("<10 ha", "10-50 ha", "50-100 ha", "100-400 ha", ">400 ha"), right = FALSE))
    66	
    67	size_tab <- function(cl) {
    68	  p <- patch %>% filter(class == cl)
    69	  tot <- p %>% group_by(date) %>% summarise(n_tot = n(), a_tot = sum(area), .groups = "drop")
    70	  p %>% group_by(date, size, .drop = FALSE) %>%
    71	    summarise(n = n(), area_ha = sum(area), shape_mean = mean(shape), shape_med = median(shape),
    72	              enn_mean = mean(enn, na.rm = TRUE), enn_med = median(enn, na.rm = TRUE), .groups = "drop") %>%
    73	    left_join(tot, by = "date") %>%
    74	    mutate(pct_patches = 100 * n / n_tot, pct_area = 100 * area_ha / a_tot)
    75	}
    76	sz1 <- size_tab(1); sz2 <- size_tab(2)
    77	write.csv(sz1, file.path(out, "t2_forest_size_classes.csv"), row.names = FALSE)
    78	write.csv(sz2, file.path(out, "t2_savanna_size_classes.csv"), row.names = FALSE)
    79	
    80	show <- function(t, v) t %>% select(size, date, all_of(v)) %>% pivot_wider(names_from = date, values_from = all_of(v)) %>% as.data.frame()
    81	for (v in c("n", "pct_patches", "pct_area", "area_ha", "shape_mean", "enn_mean", "enn_med")) {
    82	  cat("\n== Forest:", v, "\n"); print(show(sz1, v))
    83	}
    84	for (v in c("n", "pct_area")) { cat("\n== Savanna:", v, "\n"); print(show(sz2, v)) }
    85	
    86	# whole-patch stats (all patches of a class)
    87	pst <- function(cl) patch %>% filter(class == cl) %>% group_by(date) %>%
    88	  summarise(np = n(), area_mean = mean(area), area_med = median(area), area_max = max(area),
    89	            lpi = 100 * max(area) / 148091, shape_mean = mean(shape), shape_med = median(shape),
    90	            enn_mean = mean(enn, na.rm = TRUE), enn_med = median(enn, na.rm = TRUE),
    91	            top10_share = 100 * sum(sort(area, decreasing = TRUE)[1:10]) / sum(area), .groups = "drop")
    92	cat("\n== Forest patch stats\n"); print(as.data.frame(pst(1)))
    93	cat("\n== Savanna patch stats\n"); print(as.data.frame(pst(2)))
    94	write.csv(pst(1), file.path(out, "t3_forest_patch_stats.csv"), row.names = FALSE)
    95	
    96	# area-weighted shape (large patches dominate forest area)
    97	cat("\n== Forest area-weighted shape\n")
    98	print(patch %>% filter(class == 1) %>% group_by(date) %>% summarise(shape_aw = weighted.mean(shape, area)) %>% as.data.frame())
    99	
   100	# largest-patch distance fractions: proportion of forest patches with ENN < thresholds
   101	cat("\n== Forest: % of patches with ENN <= 100/200/500 m\n")
   102	print(patch %>% filter(class == 1) %>% group_by(date) %>%
   103	  summarise(le100 = 100 * mean(enn <= 100), le200 = 100 * mean(enn <= 200), le500 = 100 * mean(enn <= 500),
   104	            .groups = "drop") %>% as.data.frame())
   105	
   106	# area share of forest in patches <10ha that are within 200 m of a neighbour
   107	# ---- 4. Figures for size classes ------------------------------------------
   108	fig_sz <- function(t, title, fn) {
   109	  d <- t %>% select(date, size, n, pct_area, shape_mean, enn_mean) %>%
   110	    pivot_longer(c(n, pct_area, shape_mean, enn_mean), names_to = "m", values_to = "v") %>%
   111	    mutate(m = recode(m, n = "N de fragmentos", pct_area = "% da área", shape_mean = "SHAPE médio", enn_mean = "ENN médio (m)"))
   112	  g <- ggplot(d, aes(date, v, colour = size)) + geom_line() + geom_point(size = 1) +
   113	    facet_wrap(~m, scales = "free_y") + scale_colour_viridis_d(name = NULL) +
   114	    scale_x_continuous(breaks = seq(1985, 2025, 10)) + labs(x = NULL, y = NULL, title = title) + theme_minimal()
   115	  ggsave(file.path(out, fn), g, width = 10, height = 6, dpi = 200)
   116	}
   117	fig_sz(sz1, "Formação florestal: classes de tamanho de fragmento", "f3_forest_size.png")
   118	fig_sz(sz2, "Formação savânica: classes de tamanho de fragmento", "f4_savanna_size.png")
   119	
   120	# ---- 5. Monotonic trend tests (n = 9, descriptive only) ---------------------
   121	tr <- function(x, y) { s <- suppressWarnings(cor.test(x, y, method = "spearman")); c(rho = unname(s$estimate), p = s$p.value) }
   122	tt <- wide %>% filter(classe %in% levels(classe)[1:5]) %>%
   123	  pivot_longer(c(np, area_mn, ai, clumpy, pland), names_to = "metrica", values_to = "v") %>%
   124	  group_by(classe, metrica) %>% summarise(rho = tr(date, v)["rho"], p = tr(date, v)["p"], .groups = "drop")
   125	cat("\n== Spearman trend (date vs metric), n=9\n"); print(as.data.frame(tt %>% filter(classe %in% c("Formação florestal","Formação savânica"))))
   126	# also trend after 1990 (removing the 1985 step) for forest
   127	tt2 <- wide %>% filter(classe == "Formação florestal", date >= 1990) %>%
   128	  pivot_longer(c(np, area_mn, ai, clumpy, pland), names_to = "metrica", values_to = "v") %>%
   129	  group_by(metrica) %>% summarise(rho = tr(date, v)["rho"], p = tr(date, v)["p"], .groups = "drop")
   130	cat("\n== Forest trend 1990-2025 only\n"); print(as.data.frame(tt2))
   131	
   132	# ---- 6. 5-year change rates for forest -------------------------------------
   133	cat("\n== Forest: 5-year change in ca (ha) and %\n")
   134	print(wide %>% filter(classe == "Formação florestal") %>% arrange(date) %>%
   135	  transmute(date, ca, d_ha = ca - lag(ca), d_pct = 100 * (ca / lag(ca) - 1), np, d_np = np - lag(np)) %>% as.data.frame())
   136	cat("\n== Pasture and silviculture 5-year change (ha)\n")
   137	print(wide %>% filter(classe %in% c("Pastagem", "Silvicultura")) %>% arrange(classe, date) %>% group_by(classe) %>%
   138	  transmute(date, ca, d_ha = ca - lag(ca)) %>% as.data.frame())

```


## Assistant

<thinking>
The analysis uses its own size thresholds (10, 50, 100, 400), but the patches.png figure uses (10, 60, 180, 400) per the user's methods, and the thesis table followed the figure's thresholds. So the numbers need regenerating. I'm guessing the new patches.png came from plot_patches2.r, so next I'll look at the new figures (LULC_analysis.png, patches.png, forest_dynamics.png, forest_transitions) and rerun the analysis computations in R.

I'll run the analysis in R on the new CSV, but first I want to check the data's integrity and look at the new figures. I'm planning to put the new analysis in its own folder with the thesis's size thresholds (10, 60, 180, 400), and to compute the total area from the data instead of using the hardcoded 148091.


</thinking>

Os resultados estão em `data/raw/` e `output/utm/`. Antes de reescrever o texto, vejo as figuras novas e faço os diagnósticos de integridade do CSV.

**Tool Call: Read file `R/main/patches.png`**
Status: Completed

`Image`

**Tool Call: Read file `R/main/LULC_analysis.png`**
Status: Completed

`Image`

**Tool Call: Read file `R/main/output/utm/forest_dynamics.png`**
Status: Completed

`Image`

**Tool Call: Read file `R/main/output/utm/forest_transitions_analysis.png`**
Status: Completed

`Image`

## Assistant

<thinking>
I'm moving on to diagnostics: checking the CSV's integrity and the numbers. I'll write a new analysis script in the utm30 folder that reads the raw results, uses the thesis thresholds (10, 60, 180, 400), and computes the total area from the data. It will write to its own output folder, run via Rscript with --vanilla, and use absolute paths.

I'm now planning the integrity checks: confirming that per-year CA sums, PLAND values, and patch areas reconcile with each other and with NP, and that PLAND is calculated against the total CA. I also want to compare against the old CSV, then compute the class-level thresholds, shape and ENN figures, and the landscape metrics the text needs.

As figuras novas já usam o UTM de 30 m; agora faço os diagnósticos do CSV novo e recalculo os números do texto com os limites de classe de tamanho da tese (10, 60, 180 e 400 ha).


</thinking>

**Tool Call: Create directory \`9. Trabalho final/dissertação/ai food/analysis\_utm30\`**
Status: Completed

Created directory 9. Trabalho final/dissertação/ai food/analysis_utm30

## Assistant

<thinking>
I'm writing a new analysis script aimed at what the thesis needs: the thresholds at 10, 60, 180 and 400, total area computed from the data, and integrity diagnostics. I'll also have it read forest_dynamics_metrics.csv and compare the forest CA against the dynamics forest area from the metrics CSV.

Escrevo agora o script de análise do CSV novo, com as classes de tamanho da tese e os diagnósticos de integridade.


</thinking>

**Tool Call: dissertação/ai food/analysis\_utm30/analysis\_utm30.R**
Status: Completed

Diff: 9. Trabalho final/dissertação/ai food/analysis_utm30/analysis_utm30.R
```
# Analise dos resultados recalculados sobre os rasters UTM 30 m (resultado_brutos_utm30.csv)
# Classes de tamanho = as da tese: <10, 10-60, 60-180, 180-400, >400 ha.
# Rodar:  Rscript --vanilla "ai food/analysis_utm30/analysis_utm30.R"   (a partir de dissertação/)
suppressMessages({library(dplyr); library(tidyr)})
options(width = 220, digits = 5)
root <- "/home/jpmr/Mestrado/9. Trabalho final"
out  <- file.path(root, "dissertação/ai food/analysis_utm30")
raw  <- read.csv(file.path(root, "R/main/data/raw/resultado_brutos_utm30.csv"))
old  <- read.csv(file.path(root, "R/main/data/raw/resultado_brutos.csv"))
dyn  <- read.csv(file.path(root, "R/main/output/utm/forest_dynamics_metrics.csv"))

id_names <- c("1"="Formacao florestal","2"="Formacao savanica","3"="Formacao campestre","4"="Silvicultura",
              "5"="Pastagem","6"="Lavoura perene","7"="Lavoura temporaria","8"="Area urbanizada","9"="Mineracao","10"="Agua")

## ---- 0. Integridade --------------------------------------------------------
cat("\n===== 0. INTEGRIDADE =====\n")
cat("niveis:", paste(unique(raw$level), collapse = ", "), " | anos:", paste(unique(raw$date), collapse = " "), "\n")
cls <- raw %>% filter(level == "class")
tot <- cls %>% filter(metric == "ca") %>% group_by(date) %>% summarise(total_ha = sum(value), .groups = "drop")
cat("area total (ha) por ano:\n"); print(as.data.frame(tot))
cat("sum(pland) por ano:\n")
print(cls %>% filter(metric == "pland") %>% group_by(date) %>% summarise(s = sum(value)) %>% as.data.frame())
pt <- raw %>% filter(level == "patch")
chk <- pt %>% filter(metric == "area") %>% group_by(date, class) %>% summarise(n = n(), a = sum(value), .groups = "drop") %>%
  left_join(cls %>% filter(metric == "ca") %>% select(date, class, ca = value), by = c("date", "class")) %>%
  left_join(cls %>% filter(metric == "np") %>% select(date, class, np = value), by = c("date", "class"))
cat("max |sum(area patches) - ca| (ha):", max(abs(chk$a - chk$ca)), " | patches != np:", sum(chk$n != chk$np), "\n")
cat("celula minima de patch (ha):", min(pt$value[pt$metric == "area"]), "(esperado 0.09 = 900 m2)\n")
cat("ENN minimo (m):", min(pt$value[pt$metric == "enn"], na.rm = TRUE), "(esperado 60 = 2 pixels)\n")
cat("ENN valores discretos mais comuns:\n"); print(head(sort(table(round(pt$value[pt$metric == "enn"], 2)), decreasing = TRUE), 6))
A <- mean(tot$total_ha)

## ---- 1. Composicao --------------------------------------------------------
wide <- cls %>% select(date, class, metric, value) %>% pivot_wider(names_from = metric, values_from = value)
cat("\n===== 1. PLAND (%) =====\n")
print(wide %>% select(date, class, pland) %>% mutate(class = id_names[as.character(class)]) %>%
        pivot_wider(names_from = date, values_from = pland) %>% as.data.frame(), digits = 3)
cat("\nCA (ha):\n")
print(wide %>% select(date, class, ca) %>% mutate(class = id_names[as.character(class)]) %>%
        pivot_wider(names_from = date, values_from = ca) %>% as.data.frame(), digits = 6)
cat("\nForest + savanna (ha, %):\n")
print(wide %>% filter(class %in% 1:2) %>% group_by(date) %>% summarise(ha = sum(ca), pct = sum(pland)) %>% as.data.frame())

## ---- 2. Configuracao classe florestal --------------------------------------
cat("\n===== 2. FLORESTA: metricas de classe =====\n")
print(wide %>% filter(class == 1) %>% select(date, np, area_mn, ai, clumpy, contig_mn, cpland) %>% as.data.frame())
cat("\nOutras classes (np, area_mn, ai):\n")
for (k in c(2, 3, 4, 8, 10)) { cat("--", id_names[as.character(k)], "\n")
  print(wide %>% filter(class == k) %>% select(date, ca, np, area_mn, ai) %>% as.data.frame()) }
cat("\nPaisagem (np, ai):\n")
print(raw %>% filter(level == "landscape") %>% select(date, metric, value) %>% pivot_wider(names_from = metric, values_from = value) %>% as.data.frame())

## ---- 3. Classes de tamanho --------------------------------------------------
cat("\n===== 3. CLASSES DE TAMANHO (floresta) =====\n")
patch <- pt %>% select(date, class, id, metric, value) %>% pivot_wider(names_from = metric, values_from = value) %>%
  mutate(size = cut(area, c(0, 10, 60, 180, 400, Inf), labels = c("<10", "10-60", "60-180", "180-400", ">400"), right = FALSE))
sz <- function(cl) { p <- patch %>% filter(class == cl)
  tt <- p %>% group_by(date) %>% summarise(n_tot = n(), a_tot = sum(area), .groups = "drop")
  p %>% group_by(date, size, .drop = FALSE) %>%
    summarise(n = n(), area_ha = sum(area), shape_mean = mean(shape), enn_mean = mean(enn, na.rm = TRUE), .groups = "drop") %>%
    left_join(tt, by = "date") %>% mutate(pct_patches = 100 * n / n_tot, pct_area = 100 * area_ha / a_tot) }
s1 <- sz(1); write.csv(s1, file.path(out, "t_forest_size_classes.csv"), row.names = FALSE)
sh <- function(v) s1 %>% select(size, date, all_of(v)) %>% pivot_wider(names_from = date, values_from = all_of(v)) %>% as.data.frame()
for (v in c("n", "pct_patches", "pct_area", "area_ha", "shape_mean", "enn_mean")) { cat("\n--", v, "\n"); print(sh(v), digits = 4) }
cat("\nForest patch stats:\n")
print(patch %>% filter(class == 1) %>% group_by(date) %>%
  summarise(np = n(), area_max = max(area), lpi = 100 * max(area) / A, top10 = 100 * sum(sort(area, decreasing = TRUE)[1:10]) / sum(area),
            shape_aw = weighted.mean(shape, area), shape_mean = mean(shape),
            enn_mean_lt10 = mean(enn[area < 10], na.rm = TRUE),
            le100 = 100 * mean(enn <= 100, na.rm = TRUE), le200 = 100 * mean(enn <= 200, na.rm = TRUE), .groups = "drop") %>% as.data.frame())
cat("\nSHAPE medio por classe de tamanho, >400 ha: ", paste(round(s1$shape_mean[s1$size == ">400"], 2), collapse = " "), "\n")

## ---- 4. Spearman -----------------------------------------------------------
cat("\n===== 4. SPEARMAN floresta (n=9) =====\n")
tr <- function(x, y) unname(suppressWarnings(cor.test(x, y, method = "spearman"))$estimate)
f <- wide %>% filter(class == 1)
print(sapply(c("np", "area_mn", "ai", "clumpy"), function(m) c(all = tr(f$date, f[[m]]), from1990 = tr(f$date[f$date >= 1990], f[[m]][f$date >= 1990]))))

## ---- 5. Comparacao com a versao anterior (grade ~28.8 m) --------------------
cat("\n===== 5. NOVO (UTM 30 m) vs ANTERIOR (28.8 m), floresta =====\n")
g <- function(d, nm) d %>% filter(level == "class", class == 1, metric %in% c("ca", "np", "ai", "clumpy", "area_mn")) %>%
  select(date, metric, value) %>% pivot_wider(names_from = metric, values_from = value) %>% rename_with(~paste0(.x, "_", nm), -date)
print(left_join(g(old, "old"), g(raw, "new"), by = "date") %>%
        mutate(d_ca_pct = 100 * (ca_new / ca_old - 1), d_np_pct = 100 * (np_new / np_old - 1), d_ai = ai_new - ai_old) %>%
        select(date, ca_old, ca_new, d_ca_pct, np_old, np_new, d_np_pct, ai_old, ai_new, d_ai) %>% as.data.frame())

## ---- 6. Dinamica vs metricas (devem fechar) ---------------------------------
cat("\n===== 6. DINAMICA x METRICAS: area florestal =====\n")
fm <- wide %>% filter(class == 1) %>% select(date, ca_ha = ca)
print(inner_join(dyn %>% transmute(date = Year, forest_km2_dyn = Forest_km2), fm, by = "date") %>%
        mutate(forest_km2_metrics = ca_ha / 100, diff_km2 = forest_km2_dyn - forest_km2_metrics) %>% as.data.frame())
cat("\nDinamica (km2) e % :\n"); print(round(dyn, 2), row.names = FALSE)

```


**Tool Call: Rscript --vanilla "ai food/analysis_utm30/analysis_utm30.R" > "ai food/analysis_utm30/saida.txt" 2>&1; wc -l "ai food/analysis_utm30/saida.txt"; sed -n 1,95p "ai food/analysis_utm30/saida.txt"**
Status: Completed

```
254 ai food/analysis_utm30/saida.txt

===== 0. INTEGRIDADE =====
niveis: class, landscape, patch  | anos: 1985 1990 1995 2000 2005 2010 2015 2020 2025
area total (ha) por ano:
  date total_ha
1 1985   148092
2 1990   148092
3 1995   148092
4 2000   148092
5 2005   148092
6 2010   148092
7 2015   148092
8 2020   148092
9 2025   148092
sum(pland) por ano:
  date   s
1 1985 100
2 1990 100
3 1995 100
4 2000 100
5 2005 100
6 2010 100
7 2015 100
8 2020 100
9 2025 100
max |sum(area patches) - ca| (ha): 0  | patches != np: 0
celula minima de patch (ha): 0.09 (esperado 0.09 = 900 m2)
ENN minimo (m): 60 (esperado 60 = 2 pixels)
ENN valores discretos mais comuns:

    60  67.08     90  84.85  94.87 108.17
 10461   6917   2637   2471   2226   2038

===== 1. PLAND (%) =====
                class     1985    1990   1995    2000    2005     2010    2015   2020   2025
1  Formacao florestal 22.75488 16.5442 14.944 14.0866 13.4466 12.94794 13.8118 13.700 13.675
2   Formacao savanica  8.37981  5.2498  4.204  5.3235  5.9790  6.00936  6.4532  7.138  6.796
3  Formacao campestre  8.96238  9.8268  8.942  9.1688  9.5627  9.39454  8.8421  8.383  7.652
4        Silvicultura  0.54410  1.7078  3.021  3.1900  3.7595  5.87292  7.9917  8.708  8.657
5            Pastagem 55.87149 63.1198 65.265 64.2349 63.0048 61.21612 57.9308 56.418 56.523
6      Lavoura perene  0.00565      NA     NA  0.0159  0.0253  0.00219  0.0604  0.360  0.618
7  Lavoura temporaria  0.11365  0.0783  0.145  0.4781  0.9416  1.24062  1.7298  1.974  2.442
8     Area urbanizada  2.41950  2.3751  2.225  2.2832  1.9241  1.98375  1.9768  2.044  2.203
9           Mineracao  0.02589  0.2329  0.398  0.5093  0.6459  0.65750  0.6565  0.652  0.703
10               Agua  0.92266  0.8654  0.858  0.7096  0.7106  0.67507  0.5470  0.623  0.731

CA (ha):
                class     1985     1990     1995     2000     2005     2010     2015     2020     2025
1  Formacao florestal 33698.16 24500.70 22131.00 20861.19 19913.31 19174.86 20454.21 20288.88 20251.89
2   Formacao savanica 12409.83  7774.47  6225.30  7883.64  8854.47  8899.38  9556.65 10571.49 10063.62
3  Formacao campestre 13272.57 14552.73 13241.97 13578.21 14161.59 13912.56 13094.46 12414.87 11332.35
4        Silvicultura   805.77  2529.09  4473.45  4724.10  5567.49  8697.33 11835.00 12895.38 12820.68
5            Pastagem 82741.23 93475.35 96651.72 95126.76 93305.16 90656.19 85790.88 83550.51 83705.49
6      Lavoura perene     8.37       NA       NA    23.58    37.44     3.24    89.46   532.53   915.66
7  Lavoura temporaria   168.30   115.92   214.02   708.03  1394.37  1837.26  2561.67  2923.02  3616.11
8     Area urbanizada  3583.08  3517.29  3294.54  3381.30  2849.40  2937.78  2927.43  3026.88  3262.05
9           Mineracao    38.34   344.88   589.14   754.29   956.52   973.71   972.27   965.34  1041.12
10               Agua  1366.38  1281.60  1270.89  1050.93  1052.28   999.72   810.00   923.13  1083.06

Forest + savanna (ha, %):
  date    ha    pct
1 1985 46108 31.135
2 1990 32275 21.794
3 1995 28356 19.148
4 2000 28745 19.410
5 2005 28768 19.426
6 2010 28074 18.957
7 2015 30011 20.265
8 2020 30860 20.839
9 2025 30316 20.471

===== 2. FLORESTA: metricas de classe =====
  date   np area_mn     ai  clumpy contig_mn  cpland
1 1985 2499 13.4847 87.713 0.84094   0.54466 15.7268
2 1990 2319 10.5652 86.286 0.83568   0.54948 10.8790
3 1995 2319  9.5433 85.484 0.82933   0.55068  9.5449
4 2000 2331  8.9495 84.713 0.82206   0.54283  8.7473
5 2005 2346  8.4882 84.060 0.81583   0.54496  8.1193
6 2010 2440  7.8585 83.355 0.80879   0.54032  7.6168
7 2015 2534  8.0719 83.434 0.80779   0.53573  8.1730
8 2020 2587  7.8426 83.287 0.80634   0.53255  8.0659
9 2025 2559  7.9140 83.249 0.80596   0.53667  8.0409

Outras classes (np, area_mn, ai):
-- Formacao savanica
  date      ca   np area_mn     ai
1 1985 12409.8 1533  8.0951 81.169
2 1990  7774.5 1328  5.8543 78.550
3 1995  6225.3 1122  5.5484 77.639
4 2000  7883.6 1248  6.3170 79.275
5 2005  8854.5 1326  6.6776 79.816
6 2010  8899.4 1296  6.8668 80.120
7 2015  9556.6 1383  6.9101 80.005
8 2020 10571.5 1436  7.3618 80.791
9 2025 10063.6 1343  7.4934 80.511
```

## Assistant

<thinking>
The total area now comes to 148,092 ha, which I'm accepting even though the grid reaches past the North American borders. Next I'm checking the forest patch count for 2025: it's 2,559, up from the earlier 2,510, and the size-class breakdown sums to the same figure. The smallest patch area of 0.09 and minimum ENN of 60 look consistent, and the ENN values of about 67.08 match the expected distance calculation.

Next I'm going through the rest of the figures to see whether anything else needs a second look.


</thinking>

**Tool Call: Read file `dissertação/ai food/analysis_utm30/saida.txt` (lines 96-254)**
Status: Completed

```9. Trabalho final/dissertação/ai food/analysis_utm30/saida.txt
    96	-- Formacao campestre 
    97	  date    ca   np area_mn     ai
    98	1 1985 13273 1655  8.0197 80.540
    99	2 1990 14553 1179 12.3433 84.185
   100	3 1995 13242  933 14.1929 85.003
   101	4 2000 13578  791 17.1659 86.529
   102	5 2005 14162  722 19.6144 87.889
   103	6 2010 13913  622 22.3675 88.631
   104	7 2015 13094  532 24.6136 88.930
   105	8 2020 12415  532 23.3362 88.419
   106	9 2025 11332  524 21.6266 87.522
   107	-- Silvicultura 
   108	  date       ca  np area_mn     ai
   109	1 1985   805.77  57  14.136 88.412
   110	2 1990  2529.09 138  18.327 90.932
   111	3 1995  4473.45 120  37.279 93.656
   112	4 2000  4724.10 117  40.377 93.824
   113	5 2005  5567.49 127  43.839 94.125
   114	6 2010  8697.33 204  42.634 94.061
   115	7 2015 11835.00 280  42.268 93.960
   116	8 2020 12895.38 279  46.220 94.195
   117	9 2025 12820.68 293  43.757 94.142
   118	-- Area urbanizada 
   119	  date     ca  np area_mn     ai
   120	1 1985 3583.1 438  8.1805 81.650
   121	2 1990 3517.3 415  8.4754 83.110
   122	3 1995 3294.5 361  9.1261 84.855
   123	4 2000 3381.3 366  9.2385 85.226
   124	5 2005 2849.4 266 10.7120 87.267
   125	6 2010 2937.8 230 12.7730 88.247
   126	7 2015 2927.4 210 13.9401 88.827
   127	8 2020 3026.9 195 15.5225 89.319
   128	9 2025 3262.0 186 17.5379 89.612
   129	-- Agua 
   130	  date      ca  np area_mn     ai
   131	1 1985 1366.38 412  3.3165 80.752
   132	2 1990 1281.60 427  3.0014 79.346
   133	3 1995 1270.89 487  2.6096 77.703
   134	4 2000 1050.93 505  2.0810 75.891
   135	5 2005 1052.28 498  2.1130 75.793
   136	6 2010  999.72 486  2.0570 75.251
   137	7 2015  810.00 394  2.0558 73.919
   138	8 2020  923.13 485  1.9034 74.324
   139	9 2025 1083.06 604  1.7931 75.038
   140	
   141	Paisagem (np, ai):
   142	  date     ai   np
   143	1 1985 89.470 7165
   144	2 1990 91.090 6298
   145	3 1995 91.703 5828
   146	4 2000 91.665 5908
   147	5 2005 91.707 5829
   148	6 2010 91.551 5957
   149	7 2015 91.029 6175
   150	8 2020 90.726 6499
   151	9 2025 90.583 6544
   152	
   153	===== 3. CLASSES DE TAMANHO (floresta) =====
   154	
   155	-- n 
   156	     size 1985 1990 1995 2000 2005 2010 2015 2020 2025
   157	1     <10 2187 2026 2013 2018 2032 2131 2204 2263 2226
   158	2   10-60  240  231  239  252  252  250  265  262  271
   159	3  60-180   40   42   49   42   47   47   49   47   47
   160	4 180-400   20   13   14   15   11    9   13   11   11
   161	5    >400   12    7    4    4    4    3    3    4    4
   162	
   163	-- pct_patches 
   164	     size    1985    1990    1995    2000    2005    2010    2015    2020    2025
   165	1     <10 87.5150 87.3652 86.8047 86.5723 86.6155 87.3361 86.9771 87.4758 86.9871
   166	2   10-60  9.6038  9.9612 10.3062 10.8108 10.7417 10.2459 10.4578 10.1276 10.5901
   167	3  60-180  1.6006  1.8111  2.1130  1.8018  2.0034  1.9262  1.9337  1.8168  1.8367
   168	4 180-400  0.8003  0.5606  0.6037  0.6435  0.4689  0.3689  0.5130  0.4252  0.4299
   169	5    >400  0.4802  0.3019  0.1725  0.1716  0.1705  0.1230  0.1184  0.1546  0.1563
   170	
   171	-- pct_area 
   172	     size  1985  1990  1995  2000  2005  2010   2015  2020  2025
   173	1     <10 12.99 16.52 17.79 18.71 20.36 22.04 21.020 21.81 21.84
   174	2   10-60 17.33 21.50 24.35 28.28 29.20 31.10 30.699 31.03 31.26
   175	3  60-180 11.11 17.97 22.04 20.19 23.48 24.95 23.576 22.92 23.58
   176	4 180-400 14.95 13.92 16.57 18.59 14.17 11.79 15.209 12.32 12.23
   177	5    >400 43.63 30.09 19.26 14.23 12.78 10.12  9.495 11.92 11.09
   178	
   179	-- area_ha 
   180	     size  1985 1990 1995 2000 2005 2010 2015 2020 2025
   181	1     <10  4377 4049 3937 3904 4054 4227 4300 4425 4423
   182	2   10-60  5838 5267 5388 5900 5816 5963 6279 6295 6331
   183	3  60-180  3743 4403 4877 4211 4676 4784 4822 4649 4775
   184	4 180-400  5038 3410 3667 3878 2822 2261 3111 2500 2477
   185	5    >400 14702 7372 4263 2968 2544 1940 1942 2419 2245
   186	
   187	-- shape_mean 
   188	     size  1985  1990  1995  2000  2005  2010  2015  2020  2025
   189	1     <10 1.613 1.610 1.601 1.611 1.614 1.611 1.621 1.628 1.636
   190	2   10-60 2.641 2.583 2.531 2.549 2.496 2.569 2.618 2.625 2.598
   191	3  60-180 3.725 3.425 3.412 3.603 3.547 3.834 3.733 3.738 3.863
   192	4 180-400 4.714 4.091 4.234 4.680 4.730 4.475 4.635 3.902 4.031
   193	5    >400 7.195 7.227 7.698 6.356 7.334 7.455 6.969 7.571 6.784
   194	
   195	-- enn_mean 
   196	     size   1985   1990   1995   2000   2005   2010   2015   2020   2025
   197	1     <10 139.30 168.03 168.36 171.50 169.92 168.40 160.49 156.26 158.97
   198	2   10-60  96.96 115.43 119.61 117.49 123.16 116.60 109.41 115.87 112.66
   199	3  60-180  66.76  78.61  86.97  95.83  83.57  92.12  80.39  83.65  84.73
   200	4 180-400  62.10  78.35  73.83  71.12  64.99  78.24  73.73  70.45  73.81
   201	5    >400  60.59  60.00  60.00  60.00  60.00  60.00  60.00  60.00  60.00
   202	
   203	Forest patch stats:
   204	  date   np area_max     lpi  top10 shape_aw shape_mean enn_mean_lt10  le100  le200
   205	1 1985 2499  3483.27 2.35210 40.513   5.5509     1.7975        139.30 58.383 81.192
   206	2 1990 2319  1962.99 1.32552 34.101   4.6166     1.7706        168.03 49.763 74.860
   207	3 1995 2319  1387.17 0.93669 27.934   3.9950     1.7613        168.36 46.917 73.868
   208	4 2000 2331  1237.50 0.83563 23.362   3.6827     1.7765        171.50 47.705 72.415
   209	5 2005 2346  1049.94 0.70898 21.265   3.7025     1.7715        169.92 46.121 73.615
   210	6 2010 2440   788.67 0.53255 19.917   3.5147     1.7699        168.40 46.352 73.648
   211	7 2015 2534   790.56 0.53383 18.705   3.5162     1.7879        160.49 49.211 76.835
   212	8 2020 2587   781.11 0.52745 19.310   3.5569     1.7862        156.26 49.208 76.923
   213	9 2025 2559   789.84 0.53334 18.389   3.4126     1.7973        158.97 49.433 76.788
   214	
   215	SHAPE medio por classe de tamanho, >400 ha:  7.19 7.23 7.7 6.36 7.33 7.45 6.97 7.57 6.78 
   216	
   217	===== 4. SPEARMAN floresta (n=9) =====
   218	              np  area_mn       ai clumpy
   219	all      0.72804 -0.91667 -0.98333     -1
   220	from1990 0.97008 -0.88095 -0.97619     -1
   221	
   222	===== 5. NOVO (UTM 30 m) vs ANTERIOR (28.8 m), floresta =====
   223	  date ca_old ca_new d_ca_pct np_old np_new d_np_pct ai_old ai_new     d_ai
   224	1 1985  33746  33698 -0.14241   2438   2499   2.5021 88.129 87.713 -0.41567
   225	2 1990  24550  24501 -0.20180   2272   2319   2.0687 86.752 86.286 -0.46552
   226	3 1995  22179  22131 -0.21586   2278   2319   1.7998 85.996 85.484 -0.51206
   227	4 2000  20936  20861 -0.35606   2293   2331   1.6572 85.267 84.713 -0.55471
   228	5 2005  19984  19913 -0.35455   2299   2346   2.0444 84.633 84.060 -0.57301
   229	6 2010  19238  19175 -0.32861   2378   2440   2.6072 83.943 83.355 -0.58780
   230	7 2015  20516  20454 -0.29974   2488   2534   1.8489 84.025 83.434 -0.59100
   231	8 2020  20357  20289 -0.33380   2539   2587   1.8905 83.863 83.287 -0.57612
   232	9 2025  20318  20252 -0.32347   2510   2559   1.9522 83.836 83.249 -0.58670
   233	
   234	===== 6. DINAMICA x METRICAS: area florestal =====
   235	  date forest_km2_dyn ca_ha forest_km2_metrics diff_km2
   236	1 1990         245.19 24501             245.01  0.17849
   237	2 1995         221.47 22131             221.31  0.16068
   238	3 2000         208.76 20861             208.61  0.15096
   239	4 2005         199.28 19913             199.13  0.14362
   240	5 2010         191.89 19175             191.75  0.13812
   241	6 2015         204.69 20454             204.54  0.14725
   242	7 2020         203.03 20289             202.89  0.14594
   243	8 2025         202.66 20252             202.52  0.14556
   244	
   245	Dinamica (km2) e % :
   246	 Year Forest_km2 Stable_km2 Gain_km2 Loss_km2 Persistent_km2 Regenerating_km2 Persistent_Loss_perc Regenerating_Loss_perc
   247	 1990     245.19     227.78    17.41   109.45         227.78            17.41               100.00                   0.00
   248	 1995     221.47     193.09    28.38    52.09         181.26            40.21                89.29                  10.71
   249	 2000     208.76     185.05    23.71    36.42         156.31            52.45                68.50                  31.50
   250	 2005     199.28     181.09    18.19    27.68         140.60            58.68                56.77                  43.23
   251	 2010     191.89     177.94    13.94    21.33         130.91            60.97                45.40                  54.60
   252	 2015     204.69     180.32    24.37    11.57         126.37            78.32                39.26                  60.74
   253	 2020     203.03     190.40    12.63    14.29         122.11            80.92                29.83                  70.17
   254	 2025     202.66     190.91    11.76    12.13         118.87            83.79                26.70                  73.30

```


## Assistant

<thinking>
I'm checking the dataset's integrity first, and the total area comes out at about 148,092 hectares, close enough to the grid figure to be fine. Next I'm comparing the dynamics forest area against the metrics values, which differ by roughly 0.14 to 0.18 square kilometres, and I want to understand why.

The 245.19 km² figure is about 24,519 ha, so the dynamics raster is off by 18 ha, roughly 0.07%. I suspect the cause is how terra computes cell area on a projected raster: by default it returns the ellipsoidal area (about 900.7 m² per cell here), while the metrics use a planar 900 m². I'm considering whether to switch to planar area or just use 0.0009 km² per cell for consistency.

I'm going to switch the expanse call to planar area by setting transform to FALSE, matching how landscapemetrics computes it, and then check whether the dynamics figures line up with the metrics.

I'm going to run a quick check with planar area to confirm that the transform setting explains the gap, then update the scripts if it does.

Now I'm reviewing the patch statistics against the earlier figures: the count of patches above 400 ha dropped from 12 to 4, and the largest patch shrank from about 3,483 ha to 790 ha. I'm also noting the shifts in the near-neighbour distance metrics and the 60 m floor on that ENN value for 1985.

Still checking the grid sensitivity and the trend comparisons, with the pasture and silviculture jumps worth a closer look.

I'm checking the transition percentages against the text, and the pasture and silviculture shares still line up with what I wrote. Next I'm recalculating the persistent loss for 2020 to 2025 from the 26.70% rate and the 12.13 km² base, which gives about 3.24 km².

I'm working out the persistent and regeneration loss rates for 2020 to 2025 from the dynamics table, and the figures don't quite match what the text says. Recalculating from the loss areas and the persistence percentages should give the exact values to correct.

I'm checking the transition figures against the dynamics table: forest in 1985 is about 337 km², and the 109.45 km² lost is roughly 32% of that, which I can keep. The persistent and regeneration shares, around 58.7% and 41.3%, also hold. The gain range should read 11.8 to 28.4 km², and the 2020 to 2025 loss is 12.1 km², so I'm correcting the earlier 11.7 and the 109.4 figures.

I'm now going through the composition table for the land-cover shares across 1985 to 2025, checking the forest, savanna, grassland, silviculture, pasture and urban percentages against the figures I'm rewriting.

Now I'm checking the forest and silviculture percentages against their hectare figures, and the tallies come out consistent with what I wrote.

I'm checking the forest and savanna shares against the hectare totals, and the 1985 to 1995 drops and the pasture rise match the figures I wrote. The 1995 forest-plus-savanna share comes out at 19.1%, so I'm correcting the earlier 19.2, and the later range reads 19.0% to 20.8%.

I'm now going through the patch-size table, checking the counts and areas for the patches over 400 hectares and the share of patches under 10 hectares against the figures I'm rewriting.

Now I'm checking the patch-size table: the 10–60 and 60–180 classes each rise, and the share of patches under 10 hectares sits near 87% in both years.

Now I'm checking the patch-size figures: the ENN for patches under 10 hectares goes from 139 to about 159, with a 2000 peak near 171, and the share within 200 metres falls from 81.2 to 72.4 before recovering to 76.8. The shape index for the larger patches sits between 6.4 and 7.7, and the area-weighted value drops from 5.6 to 3.4.

I'm going through the remaining class-level figures: the campestre patch count falling from 1,655 to 524 with its mean area peaking near 25 hectares in 2015, the silviculture patch count rising from 57 to 293 with its aggregation index moving from about 88 to 94, and the savanna aggregation index going from a 1995 low of 77.6 to 80.5.

Now I'm working out whether the savanna trend is significant, so I'll run a Spearman test on those values, and then I'm moving on to the landscape totals: patch count down from 7,165 in 1985 to 6,544 in 2025, with the aggregation index rising to a peak around 2005 before easing back.

I'm now updating the Discussion figures to match the corrected numbers, moving the shape index from 88.1 to 83.8 to 87.7 to 83.2, the share of patches over 400 hectares from 41.6 to 11.2 to 43.6 to 11.1, and the 2025 near-neighbour distance to 159 metres, with the share within 200 metres at 76.8%.

Now I'm checking the Discussion figures against the corrected values: the shape index and the share of large patches, the Spearman coefficient, and the persistent-loss rates that move from 10.9 to 11.0 and 2.6 to 2.7.

I'm checking whether the pixel size is the cause of the gap, so I'll test the cell-size transform first, then look at the savanna trend's significance and the loss rates. I also want to confirm that the stable and gain classes add up to the forest total, and then I'll work out how the grid-sensitivity results should be written up.

I'm wrapping up this stretch of the check, so the corrected figures are ready to be written into the text.

Diagnóstico concluído: há uma diferença residual de 0,07% (cerca de 0,15 km²) entre a dinâmica e as métricas, provavelmente por causa do fator de escala UTM no cálculo de área. Vou testar essa hipótese.


</thinking>

**Tool Call: R/main/output/diagnostico/checa\_cellsize.R**
Status: Completed

Diff: 9. Trabalho final/R/main/output/diagnostico/checa_cellsize.R
```
library(terra)
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")
r <- rast("data/raw/binary_forest_cover_utm/binary_forest_2025.tif")
cat("lonlat:", is.lonlat(r), " res:", res(r), "\n")
cs_ell <- global(cellSize(r, unit = "m"), c("min", "mean", "max"))
cs_pl  <- global(cellSize(r, unit = "m", transform = FALSE), c("min", "mean", "max"))
cat("cellSize default (elipsoidal) m2:\n"); print(cs_ell)
cat("cellSize transform=FALSE (planar) m2:\n"); print(cs_pl)
n <- global(r, "sum", na.rm = TRUE)[1, 1]
cat("n celulas floresta 2025:", n, "\n")
cat("km2 elipsoidal:", global(r * cellSize(r, unit = "km"), "sum", na.rm = TRUE)[1, 1], "\n")
cat("km2 planar    :", global(r * cellSize(r, unit = "km", transform = FALSE), "sum", na.rm = TRUE)[1, 1], "\n")
cat("n * 0.0009    :", n * 0.0009, "\n")
e <- expanse(r, unit = "km", byValue = TRUE); print(e)
e2 <- expanse(r, unit = "km", byValue = TRUE, transform = FALSE); print(e2)

# taxas de perda 2020-2025 e Spearman da savana
d <- read.csv("output/utm/forest_dynamics_metrics.csv")
l <- d[d$Year == 2025, ]; p <- d[d$Year == 2020, ]
pl <- l$Loss_km2 * l$Persistent_Loss_perc / 100; rl <- l$Loss_km2 - pl
cat(sprintf("\nperda pers 2025: %.2f km2 / persist 2020 %.2f = %.2f%% ; perda reg %.2f / reg 2020 %.2f = %.2f%%\n",
            pl, p$Persistent_km2, 100 * pl / p$Persistent_km2, rl, p$Regenerating_km2, 100 * rl / p$Regenerating_km2))
m <- read.csv("data/raw/resultado_brutos_utm30.csv")
s <- m[m$level == "class" & m$class == 2 & m$metric %in% c("ai", "np", "area_mn"), ]
for (mt in c("ai", "np", "area_mn")) { x <- s[s$metric == mt, ]; t <- suppressWarnings(cor.test(x$date, x$value, method = "spearman"))
  cat(sprintf("savana %s: rho=%.2f p=%.3f\n", mt, t$estimate, t$p.value)) }

```


**Tool Call: Rscript --vanilla output/diagnostico/checa_cellsize.R 2>&1 | tail -45**
Status: Completed

```
terra 1.9.50
lonlat: FALSE  res: 30 30
cellSize default (elipsoidal) m2:
          min     mean      max
area 900.5778 900.6426 900.6924
cellSize transform=FALSE (planar) m2:
     min mean max
area 900  900 900
n celulas floresta 2025: 225021
km2 elipsoidal: 202.6645
km2 planar    : 202.5189
n * 0.0009    : 202.5189
  layer value      area
1     1     0 1290.9310
2     1     1  202.6668
  layer value      area
1     1     0 1289.9871
2     1     1  202.5189

perda pers 2025: 3.24 km2 / persist 2020 122.11 = 2.65% ; perda reg 8.89 / reg 2020 80.92 = 10.99%
savana ai: rho=0.35 p=0.359
savana np: rho=0.17 p=0.678
savana area_mn: rho=0.38 p=0.312
```

## Assistant

<thinking>
I'm comparing the 0.07% gap between the forest dynamics area and the metrics area, which comes from the UTM scale factor. The grid uses a planar area of 900, while the ellipsoidal default gives about 900.64. I'm weighing which one to use, leaning toward the planar grid area that landscapemetrics and MapBiomas use.

I'm leaning toward switching the forest dynamics calculation to planar areas with `transform = FALSE` so it matches the metrics exactly, and I'd apply the same change to the expanse call in forest transitions. I'm not sure whether rerunning is needed for the figure, since the earlier run hung, so I'm weighing whether to recompute the numbers directly or ask for a rerun.

I'm weighing whether to rerun the forest dynamics and transitions scripts after switching to planar areas, since the figures show two decimals and may drift from the table. The one-decimal text values barely move, so I'm considering computing the planar numbers directly from the raster counts with a quick script instead of waiting on a full rerun.

O diagnóstico achou uma diferença de 0,07%: `cellSize()` usa área elipsoidal (900,64 m²) e o `landscapemetrics` usa grade plana (900 m²). Vou corrigir isso nos dois scripts com `transform = FALSE`.


</thinking>

**Tool Call: R/main/scripts/forest\_dynamics.r**
Status: Completed

Diff: 9. Trabalho final/R/main/scripts/forest_dynamics.r
```
library(terra)

# The binary rasters (produce_binaries.r) come from the reclassified maps already
# projected to EPSG:31983 at 30 m, so each cell is 900 m². Areas are still computed
# with terra::cellSize (not count * 0.0009) so the script stays correct if the grid
# or CRS ever changes (in lon/lat a "30 m" cell is ~845 m², not 900 m²).

# Ensure the output directory exists before running the loop
output_dir <- "data/raw/forest_dynamics_utm"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Create data frame to store all metrics (including Persistent_km2 for Plot 3)
df_fig4 <- data.frame(
  Year = integer(),
  Forest_km2 = numeric(),
  Stable_km2 = numeric(),
  Gain_km2 = numeric(),
  Loss_km2 = numeric(),
  Persistent_km2 = numeric(),
  Regenerating_km2 = numeric(),
  Persistent_Loss_perc = numeric(),
  Regenerating_Loss_perc = numeric()
)

# 1. Chronological list of binary forest rasters (1985-2025)
file_paths <- sprintf("data/raw/binary_forest_cover_utm/binary_forest_%d.tif", seq(1985, 2025, by = 5))

# 2. Load rasters
rasters <- lapply(file_paths, rast)
stopifnot(!is.lonlat(rasters[[1]]))

# True cell area (km²) and helper to sum an indicator raster into km²
# transform = FALSE: planar grid area (900 m2), the same convention used by landscapemetrics.
# (The default ellipsoidal area is ~0.07% larger in UTM and would not match the metrics.)
cell_km2 <- cellSize(rasters[[1]], unit = "km", transform = FALSE)
area_km2 <- function(r) global(r * cell_km2, "sum", na.rm = TRUE)[1, 1]

# 3. Initialize baseline states (1985)
# Persistent forest = forest present in 1985 that has remained forest ever since
# (Morales & Valente 2026). Regenerating forest = any other forest, i.e. forest
# that originated from a gain event after 1985 (= total forest - persistent).
forest_prev <- rasters[[1]]
persistent_prev <- forest_prev

# 4. Loop through subsequent 5-year periods
for (i in 2:length(rasters)) {
  
  year <- 1985 + (i - 1) * 5
  forest_current <- rasters[[i]]
  
  # --- CALCULATIONS ---
  # Epoch-to-epoch Stable Forest (For Plot 1)
  epoch_stable <- forest_prev * forest_current
  
  # Cumulative Persistent Forest (For Plot 3)
  persistent_current <- persistent_prev * forest_current
  
  # Forest Gain & Loss
  gain_raw <- forest_current - forest_prev
  gain_current <- ifel(gain_raw < 0, 0, gain_raw)
  
  loss_raw <- forest_prev - forest_current
  loss_current <- ifel(loss_raw < 0, 0, loss_raw)
  
  # Deforestation Dynamics
  # Every lost pixel was forest in t(n-1), so it was either persistent or
  # regenerating. NOTE: the original Eq. 5 (Loss * Gain_(n-1)) only counts
  # regenerating forest gained in the immediately preceding interval, leaving
  # older regenerating forest unassigned; here the partition is complete.
  persistent_loss <- loss_current * persistent_prev
  regenerating_loss <- loss_current * (1 - persistent_prev)
  
  # --- EXPORT RASTERS ---
  writeRaster(epoch_stable, file.path(output_dir, paste0("epoch_stable_", year, ".tif")), overwrite=TRUE)
  writeRaster(persistent_current, file.path(output_dir, paste0("persistent_forest_", year, ".tif")), overwrite=TRUE)
  writeRaster(gain_current, file.path(output_dir, paste0("gain_", year, ".tif")), overwrite=TRUE)
  writeRaster(loss_current, file.path(output_dir, paste0("loss_", year, ".tif")), overwrite=TRUE)
  writeRaster(persistent_loss, file.path(output_dir, paste0("persistent_loss_", year, ".tif")), overwrite=TRUE)
  writeRaster(regenerating_loss, file.path(output_dir, paste0("regenerating_loss_", year, ".tif")), overwrite=TRUE)
  
  # --- DATA EXTRACTION ---
  forest_km2 <- area_km2(forest_current)
  stable_km2 <- area_km2(epoch_stable)
  gain_km2 <- area_km2(gain_current)
  loss_km2 <- area_km2(loss_current)
  persistent_km2 <- area_km2(persistent_current)
  regenerating_km2 <- forest_km2 - persistent_km2
  
  pers_loss_km2 <- area_km2(persistent_loss)
  regen_loss_km2 <- area_km2(regenerating_loss)
  
  # Sanity checks: the event balances must close exactly
  stopifnot(
    abs(stable_km2 + gain_km2 - forest_km2) < 1e-6,
    abs(pers_loss_km2 + regen_loss_km2 - loss_km2) < 1e-6
  )
  
  perc_persistent_loss <- (pers_loss_km2 / loss_km2) * 100
  perc_regenerating_loss <- (regen_loss_km2 / loss_km2) * 100
  
  # Append metrics to df_fig4
  df_fig4 <- rbind(df_fig4, data.frame(
    Year = year,
    Forest_km2 = forest_km2,
    Stable_km2 = stable_km2,
    Gain_km2 = gain_km2,
    Loss_km2 = loss_km2,
    Persistent_km2 = persistent_km2,
    Regenerating_km2 = regenerating_km2,
    Persistent_Loss_perc = perc_persistent_loss,
    Regenerating_Loss_perc = perc_regenerating_loss
  ))
  
  # Update states for next iteration
  forest_prev <- forest_current
  persistent_prev <- persistent_current
}

dir.create("output/utm", recursive = TRUE, showWarnings = FALSE)
write.csv(df_fig4, "output/utm/forest_dynamics_metrics.csv", row.names = FALSE)

```


**Tool Call: R/main/scripts/forest\_transitions.r**
Status: Completed

Diff: 9. Trabalho final/R/main/scripts/forest_transitions.r
```
# =============================================================================
# Pipeline Script: Forest Transitions by Land Cover Class
# =============================================================================
# Analyzes:
# 1. Which land cover classes lost forest turned into (Deforestation Destination)
# 2. Which land cover classes were reforested/regenerated (Reforestation Origin)
# 3. Disaggregates persistent forest loss vs regenerating forest loss
#
# Inputs:
# - data/raw/5y_reclassify_utm/reclass_mapbiomas_<year>.tif
# - data/raw/forest_dynamics_utm/loss_<year>.tif, gain_<year>.tif
#   (and persistent_loss_<year>.tif, regenerating_loss_<year>.tif)
#
# Outputs:
# - data/raw/forest_dynamics/transitions/loss_dest_class_<year>.tif
# - data/raw/forest_dynamics/transitions/gain_orig_class_<year>.tif
# - output/forest_transitions_all.csv
# - output/forest_loss_destinations.csv
# - output/forest_gain_origins.csv
# - output/forest_transitions_analysis.png
# =============================================================================

library(terra)
library(dplyr)
library(tidyr)
library(ggplot2)
library(patchwork)
library(shadowtext)

# -----------------------------------------------------------------------------
# 1. Configuration and Class Dictionary
# -----------------------------------------------------------------------------
# The rasters are reclassified and projected (EPSG:31983, 30 m) by class_reclassify.r.
# Areas per class use terra::expanse (true cell area) instead of count * 0.0009, so the
# script stays correct if the grid changes (in lon/lat a "30 m" cell is ~845 m²).
class_area_km2 <- function(r) {
  # transform = FALSE: planar grid area, consistent with landscapemetrics and forest_dynamics.r
  e <- expanse(r, unit = "km", byValue = TRUE, transform = FALSE)
  stats::setNames(e$area, e$value)
}

# Load standard class names and palette if available, or define fallback
if (file.exists("scripts/conf/useful_objects.r")) {
  source("scripts/conf/useful_objects.r")
} else {
  id_names <- c(
    "1"  = "Formação florestal",
    "2"  = "Formação savânica",
    "3"  = "Formação campestre",
    "4"  = "Silvicultura",
    "5"  = "Pastagem",
    "6"  = "Lavoura (perene)",
    "7"  = "Lavoura (temporária)",
    "8"  = "Área urbanizada",
    "9"  = "Mineração",
    "10" = "Água"
  )

  id_colors <- c(
    "1"  = "#1f8d49",
    "2"  = "#7dc975",
    "3"  = "#d6bc74",
    "4"  = "#7a5900",
    "5"  = "#edde8e",
    "6"  = "#d082de",
    "7"  = "#C27BA0",
    "8"  = "#d4271e",
    "9"  = "#9c0027",
    "10" = "#2532e4"
  )
}

# Directories
dir_dynamics <- "data/raw/forest_dynamics_utm"
dir_reclass  <- "data/raw/5y_reclassify_utm"
dir_output   <- "output/utm"
dir_rasters  <- file.path(dir_dynamics, "transitions")

dir.create(dir_output, recursive = TRUE, showWarnings = FALSE)
dir.create(dir_rasters, recursive = TRUE, showWarnings = FALSE)

# -----------------------------------------------------------------------------
# 2. Transition Extraction Loop Across 5-Year Epochs (1985-2025)
# -----------------------------------------------------------------------------
years <- seq(1985, 2025, by = 5)

df_loss_dest            <- data.frame()
df_gain_orig            <- data.frame()
df_persistent_loss_dest <- data.frame()
df_regen_loss_dest      <- data.frame()

for (i in 2:length(years)) {
  y_prev <- years[i - 1]
  y_curr <- years[i]
  period_label <- paste0(y_prev, "-", y_curr)

  message(sprintf("Processing transitions for epoch: %s ...", period_label))

  # --- 2.1 Load LULC reclassified rasters ---
  reclass_prev_file <- file.path(dir_reclass, paste0("reclass_mapbiomas_", y_prev, ".tif"))
  reclass_curr_file <- file.path(dir_reclass, paste0("reclass_mapbiomas_", y_curr, ".tif"))

  if (!file.exists(reclass_prev_file) || !file.exists(reclass_curr_file)) {
    warning(sprintf("Reclassified LULC rasters missing for %s. Skipping.", period_label))
    next
  }

  rec_prev <- rast(reclass_prev_file)
  rec_curr <- rast(reclass_curr_file)

  # --- 2.2 Load Forest Dynamics rasters ---
  loss_file  <- file.path(dir_dynamics, paste0("loss_", y_curr, ".tif"))
  gain_file  <- file.path(dir_dynamics, paste0("gain_", y_curr, ".tif"))

  if (!file.exists(loss_file) || !file.exists(gain_file)) {
    warning(sprintf("Forest dynamics rasters missing for %d. Skipping.", y_curr))
    next
  }

  loss_r <- rast(loss_file)
  gain_r <- rast(gain_file)

  # --- 2.3 Deforestation Destination: What class did lost forest turn into? ---
  # Pixels deforested between y_prev and y_curr are queried against the LULC map at y_curr
  loss_dest_raster <- mask(rec_curr, loss_r, maskvalues = 0)

  # Export transition raster
  loss_raster_out <- file.path(dir_rasters, paste0("loss_dest_class_", y_curr, ".tif"))
  writeRaster(
    loss_dest_raster,
    loss_raster_out,
    gdal = c("COMPRESS=LZW"),
    datatype = "INT1U",
    overwrite = TRUE
  )

  # Tabular extraction
  freq_loss <- freq(loss_dest_raster)
  if (nrow(freq_loss) > 0) {
    total_loss_px <- sum(freq_loss$count)
    df_loss_period <- data.frame(
      Period          = period_label,
      Start_Year      = y_prev,
      End_Year        = y_curr,
      Transition_Type = "Lost_Forest_Destination",
      Class_ID        = as.integer(freq_loss$value),
      Class_Name      = id_names[as.character(freq_loss$value)],
      Pixel_Count     = freq_loss$count,
      Area_km2        = round(class_area_km2(loss_dest_raster)[as.character(freq_loss$value)], 4),
      Percentage      = round((freq_loss$count / total_loss_px) * 100, 2)
    )
    df_loss_dest <- rbind(df_loss_dest, df_loss_period)
  }

  # --- 2.4 Breakdown: Persistent Loss vs Regenerating Loss Destination ---
  pers_loss_file  <- file.path(dir_dynamics, paste0("persistent_loss_", y_curr, ".tif"))
  regen_loss_file <- file.path(dir_dynamics, paste0("regenerating_loss_", y_curr, ".tif"))

  if (file.exists(pers_loss_file)) {
    pers_r <- rast(pers_loss_file)
    pers_dest_raster <- mask(rec_curr, pers_r, maskvalues = 0)
    freq_pers <- freq(pers_dest_raster)
    if (nrow(freq_pers) > 0) {
      tot_pers_px <- sum(freq_pers$count)
      df_pers_period <- data.frame(
        Period          = period_label,
        Start_Year      = y_prev,
        End_Year        = y_curr,
        Transition_Type = "Persistent_Loss_Destination",
        Class_ID        = as.integer(freq_pers$value),
        Class_Name      = id_names[as.character(freq_pers$value)],
        Pixel_Count     = freq_pers$count,
        Area_km2        = round(class_area_km2(pers_dest_raster)[as.character(freq_pers$value)], 4),
        Percentage      = round((freq_pers$count / tot_pers_px) * 100, 2)
      )
      df_persistent_loss_dest <- rbind(df_persistent_loss_dest, df_pers_period)
    }
  }

  if (file.exists(regen_loss_file)) {
    regen_r <- rast(regen_loss_file)
    regen_dest_raster <- mask(rec_curr, regen_r, maskvalues = 0)
    freq_regen <- freq(regen_dest_raster)
    if (nrow(freq_regen) > 0) {
      tot_regen_px <- sum(freq_regen$count)
      df_regen_period <- data.frame(
        Period          = period_label,
        Start_Year      = y_prev,
        End_Year        = y_curr,
        Transition_Type = "Regenerating_Loss_Destination",
        Class_ID        = as.integer(freq_regen$value),
        Class_Name      = id_names[as.character(freq_regen$value)],
        Pixel_Count     = freq_regen$count,
        Area_km2        = round(class_area_km2(regen_dest_raster)[as.character(freq_regen$value)], 4),
        Percentage      = round((freq_regen$count / tot_regen_px) * 100, 2)
      )
      df_regen_loss_dest <- rbind(df_regen_loss_dest, df_regen_period)
    }
  }

  # --- 2.5 Reforestation Origin: Which classes were converted to forest? ---
  # Pixels that gained forest between y_prev and y_curr are queried against LULC at y_prev
  gain_orig_raster <- mask(rec_prev, gain_r, maskvalues = 0)

  # Export transition raster
  gain_raster_out <- file.path(dir_rasters, paste0("gain_orig_class_", y_curr, ".tif"))
  writeRaster(
    gain_orig_raster,
    gain_raster_out,
    gdal = c("COMPRESS=LZW"),
    datatype = "INT1U",
    overwrite = TRUE
  )

  # Tabular extraction
  freq_gain <- freq(gain_orig_raster)
  if (nrow(freq_gain) > 0) {
    total_gain_px <- sum(freq_gain$count)
    df_gain_period <- data.frame(
      Period          = period_label,
      Start_Year      = y_prev,
      End_Year        = y_curr,
      Transition_Type = "Reforestation_Origin",
      Class_ID        = as.integer(freq_gain$value),
      Class_Name      = id_names[as.character(freq_gain$value)],
      Pixel_Count     = freq_gain$count,
      Area_km2        = round(class_area_km2(gain_orig_raster)[as.character(freq_gain$value)], 4),
      Percentage      = round((freq_gain$count / total_gain_px) * 100, 2)
    )
    df_gain_orig <- rbind(df_gain_orig, df_gain_period)
  }
}

# -----------------------------------------------------------------------------
# 3. Export Tabular Data
# -----------------------------------------------------------------------------
df_transitions_all <- bind_rows(
  df_loss_dest,
  df_gain_orig,
  df_persistent_loss_dest,
  df_regen_loss_dest
)

write.csv(df_transitions_all, file.path(dir_output, "forest_transitions_all.csv"), row.names = FALSE)
write.csv(df_loss_dest, file.path(dir_output, "forest_loss_destinations.csv"), row.names = FALSE)
write.csv(df_gain_orig, file.path(dir_output, "forest_gain_origins.csv"), row.names = FALSE)

message("CSV tables exported to 'output/' successfully.")

# -----------------------------------------------------------------------------
# 4. Generate Visualizations (ggplot2 + patchwork)
# -----------------------------------------------------------------------------
# 4.1 Lost Forest Destination Plot
p_loss <- ggplot(df_loss_dest, aes(x = factor(End_Year), y = Area_km2, fill = factor(Class_ID, levels = names(id_names)))) +
  geom_col(position = "stack") +
  geom_shadowtext(
    aes(label = ifelse(Percentage >= 4, paste0(round(Percentage, 0), "%"), "")),
    position = position_stack(vjust = 0.5),
    color = "white",
    bg.color = "black",
    bg.r = 0.1,
    size = 2.8
  ) +
  scale_fill_manual(values = id_colors, labels = id_names, drop = FALSE) +
  labs(
    title = "Destino da Floresta Desmatada (Perda)",
    subtitle = "Classes para as quais a floresta foi convertida (Valores internos em % da perda do período)",
    x = "Ano",
    y = expression("Área desmatada (km"^2*")"),
    fill = "Classe de Cobertura"
  ) +
  theme_classic() +
  theme(legend.position = "bottom")

# 4.2 Reforestation Origin Plot
p_gain <- ggplot(df_gain_orig, aes(x = factor(End_Year), y = Area_km2, fill = factor(Class_ID, levels = names(id_names)))) +
  geom_col(position = "stack") +
  geom_shadowtext(
    aes(label = ifelse(Percentage >= 4, paste0(round(Percentage, 0), "%"), "")),
    position = position_stack(vjust = 0.5),
    color = "white",
    bg.color = "black",
    bg.r = 0.1,
    size = 2.8
  ) +
  scale_fill_manual(values = id_colors, labels = id_names, drop = FALSE) +
  labs(
    title = "Origem das Áreas Reforestadas / Regeneradas (Ganho)",
    subtitle = "Classes de uso da terra anteriores que deram origem à floresta (Valores internos em % do ganho)",
    x = "Ano final do período",
    y = expression("Área regenerada (km"^2*")"),
    fill = "Classe de Cobertura"
  ) +
  theme_classic() +
  theme(legend.position = "bottom")

# 4.3 Combine into single publication-ready figure
transitions_plot <- (p_loss / p_gain) +
  plot_layout(guides = "collect") &
  theme(
    legend.position = "bottom",
    legend.title = element_text(face = "bold", size = 10),
    legend.text = element_text(size = 9)
  )

ggsave(
  filename = file.path(dir_output, "forest_transitions_analysis.png"),
  plot = transitions_plot,
  width = 12,
  height = 10,
  dpi = 300
)

message("Transition analysis complete. Figure saved to 'output/forest_transitions_analysis.png'.")

```


**Tool Call: R/main/output/diagnostico/dinamica\_planar.R**
Status: Completed

Diff: 9. Trabalho final/R/main/output/diagnostico/dinamica_planar.R
```
# Recalcula a dinamica com area planar (900 m2) a partir dos binarios UTM, so para conferir valores
# (equivale a forest_dynamics.r corrigido, sem escrever rasters).
library(terra)
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")
yrs <- seq(1985, 2025, 5)
rs <- lapply(yrs, function(y) rast(sprintf("data/raw/binary_forest_cover_utm/binary_forest_%d.tif", y)))
A <- function(r) global(r, "sum", na.rm = TRUE)[1, 1] * 0.0009
prev <- rs[[1]]; pp <- prev; out <- list()
for (i in 2:length(rs)) {
  cur <- rs[[i]]; loss <- ifel(prev - cur > 0, 1, 0); pers <- pp * cur
  pl <- loss * pp
  out[[i - 1]] <- data.frame(Year = yrs[i], Forest = A(cur), Stable = A(prev * cur), Gain = A(ifel(cur - prev > 0, 1, 0)),
                             Loss = A(loss), Pers = A(pers), PersLoss = A(pl))
  prev <- cur; pp <- pers
}
d <- do.call(rbind, out)
d$Regen <- d$Forest - d$Pers; d$RegenLoss <- d$Loss - d$PersLoss
d$pctPersLoss <- 100 * d$PersLoss / d$Loss; d$pctRegenLoss <- 100 - d$pctPersLoss
d$pctPers <- 100 * d$Pers / d$Forest; d$pctRegen <- 100 - d$pctPers
d$rate_pers <- NA; d$rate_reg <- NA
for (i in 2:nrow(d)) { d$rate_pers[i] <- 100 * d$PersLoss[i] / d$Pers[i - 1]; d$rate_reg[i] <- 100 * d$RegenLoss[i] / d$Regen[i - 1] }
d$loss_pct_prev_forest <- c(100 * d$Loss[1] / (global(rs[[1]], "sum")[1, 1] * 0.0009), 100 * d$Loss[-1] / d$Forest[-nrow(d)])
write.csv(d, "output/diagnostico/dinamica_planar.csv", row.names = FALSE)
print(round(d, 2), row.names = FALSE)
cat("floresta 1985 km2:", global(rs[[1]], "sum")[1, 1] * 0.0009, "\n")

```


**Tool Call: timeout 280 Rscript --vanilla output/diagnostico/dinamica_planar.R 2>&1 | tail -30**
Status: Completed

```
terra 1.9.50
 Year Forest Stable  Gain   Loss   Pers PersLoss Regen RegenLoss pctPersLoss
 1990 245.01 227.61 17.40 109.37 227.61   109.37 17.40      0.00      100.00
 1995 221.31 192.95 28.36  52.06 181.13    46.48 40.18      5.57       89.29
 2000 208.61 184.92 23.70  36.39 156.20    24.93 52.42     11.46       68.50
 2005 199.13 180.95 18.18  27.66 140.50    15.70 58.64     11.96       56.77
 2010 191.75 177.81 13.93  21.32 130.82     9.68 60.93     11.64       45.40
 2015 204.54 180.19 24.35  11.56 126.28     4.54 78.26      7.02       39.26
 2020 202.89 190.26 12.63  14.28 122.02     4.26 80.87     10.02       29.83
 2025 202.52 190.77 11.75  12.12 118.79     3.24 83.73      8.88       26.70
 pctRegenLoss pctPers pctRegen rate_pers rate_reg loss_pct_prev_forest
         0.00   92.90     7.10        NA       NA                32.46
        10.71   81.84    18.16     20.42    32.03                21.25
        31.50   74.87    25.13     13.76    28.53                16.44
        43.23   70.55    29.45     10.05    22.81                13.26
        54.60   68.22    31.78      6.89    19.85                10.71
        60.74   61.74    38.26      3.47    11.52                 6.03
        70.17   60.14    39.86      3.37    12.80                 6.98
        73.30   58.65    41.35      2.65    10.99                 5.97
floresta 1985 km2: 336.9816
```

## Assistant

<thinking>
I've confirmed the planar values match the metrics exactly at 245.01, though the existing figure still shows 245.19 because it was generated before the transform=FALSE edit, so it needs a rerun in RStudio. The text already uses the planar values. I'm also noticing that regenerated loss rates come out higher than persistent ones in every interval, which looks like a robust pattern, though it may be tangled up with an age effect.

Now I'm working out the composition figures: forest drops from 22.75% to 13.68%, a decline of about 39.9%, and I'm gathering the percentages for the other land-cover classes across each year.

Now I'm pulling the per-year class shares into a table: savanna, grassland, silviculture and pasture, with pasture peaking near 65% in 1995 before easing to about 56.5% by 2025.

I'm settling the land-cover figures: the table's pasture value at 65.26% will read as about 65.3% in the text, and the urban share runs from 2.42% down to 2.20% across the five years. I'm also checking the totals, with the study area at roughly 148.09 ha. For the dynamics, the forest loss of about 109 km² in 1985–1990 is roughly a third of the 1985 forest area, and loss falls to about 12 km² by 2020–2025, while gains range from about 11.7 to 28.4 km².

I'm checking the loss-rate figures against the percentages I already have: persistent loss falls from about 92.9% to 58.7% by 2025, and regenerated loss rises from 7.1% to 41.3%. I'm also updating the share of regenerated loss in 2000, 2010, 2020 and 2025.

Checking the 2020–2025 rates: persistent loss comes to about 2.7%, and regenerated loss to about 11.0%, roughly four times higher. Regenerated loss rates also exceed persistent ones in every interval, so I'll verify those pairs before writing them up.

Now I'm checking the transition destinations: pasture takes between 47% and 74% of lost forest, and silviculture between 13% and 30% across 1990–2015. I'm also noting that the patch count rises from 2,499 in 1985 to 2,559 in 2025, while the number of patches over 400 ha drops from 12 to 4.

I'm checking the patch figures now: the share of area in patches over 400 ha falls from 43.6% to 11.1%, and the largest patch shrinks from about 3,483 ha to 790 ha. The smaller classes gained ground, with the 10–60 ha and 60–180 ha classes rising while the 180–400 ha class dropped, and I'm also lining up the columns for the patch-count table.

I'm tallying the patch-class shares for 1985, 2010 and 2025 and checking that each year's column sums to 100%, and the 2010 and 1985 totals both check out.

Now I'm checking the patch-shape figures: the shape index for patches over 400 ha sits between about 6.4 and 7.7, and the area-weighted value drops from roughly 5.6 to 3.4. I'm also looking at the nearest-neighbour distances for the smallest patches, which rise from about 139 m in 1985 to a peak near 171 m in 2000 before easing to about 159 m, and the share of patches within 200 m dips to its lowest point around 72% in 2000.

I'm checking the neighbour-distance numbers for the smallest patches: the share within 200 m fell from 81.2% to 72.4% by 2000 and recovered to 76.8%. I'm also considering whether the nearest-neighbour distances for the largest patches have a minimum floor of about 60 m, and whether that should go into the Methods section.

Now I'm checking the forest aggregation index, which falls from 87.7% to 83.2%, and the clumpiness index from 0.841 to 0.806, with both trends tracking each other closely. I'm also looking at the landscape-level patch counts: 7,165 in 1985, 5,828 in 1995, then rising to 6,544 by 2025.

Now I'm going through the campestre patch counts, which drop from 1,655 in 1985 to 524 by 2025.

I'm checking the Savanna figures against the earlier AI values, with the area-weighted value moving from 77.6 in 1995 to 80.5 in the later years.

I'm checking the discussion numbers against the figures: the aggregation index drops from 87.7% to 83.2%, the share of area in patches over 400 ha from 43.6% to 11.1%, and the silviculture index from 88.4% to 94.1%. The isolation figure for the smallest patches now reads 159.0 m with 76.8% within 200 m, so I'm updating those as well.

I'm turning to the Methods wording next: the reprojection paragraph and the minimum patch area need rewriting, and the dynamics paragraph about cell size has to be replaced. I also need to update the Results note on dynamics, and reword the point about the regenerated figures and the two errors so it reflects the final version. Finally, I'm weighing whether to drop the note about the size classes in the old report, since the new analysis already uses the thesis thresholds.

I'm updating the figure files and checking that the dynamics plot, which was generated before the transform edit, matches the planar values in the text. The small differences in the second decimal point mean it needs regenerating, and I'm noting the study area total should read 148.092 ha.

I'm weighing whether to regenerate the dynamics figure myself, since its small differences from the planar values would otherwise remain until a re-run. I'm considering rewriting the output files for that, though the script depends on the forest dynamics data being computed first.

I'm now deciding whether to regenerate the forest dynamics figure myself, since its values differ slightly from the planar numbers; I'm weighing a quick rebuild from the planar data against asking for a full re-run.

I'm weighing whether to regenerate the forest dynamics figure myself from the planar values, so it matches the text, rather than waiting for a full re-run.

Os diagnósticos fecham; vou regenerar a figura de dinâmica com área planar, como o `landscapemetrics` espera, usando o CSV planar.


</thinking>

**Tool Call: R/main/output/diagnostico/regera\_fig4.R**
Status: Completed

Diff: 9. Trabalho final/R/main/output/diagnostico/regera_fig4.R
```
# Regera forest_dynamics.png a partir de dinamica_planar.csv (area planar = convencao do landscapemetrics),
# reutilizando scripts/plot_fig4.r sem alterar. Equivale a rodar forest_dynamics.r corrigido + plot_fig4.r.
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")
d <- read.csv("output/diagnostico/dinamica_planar.csv")
df_fig4 <- data.frame(
  Year = d$Year, Forest_km2 = d$Forest, Stable_km2 = d$Stable, Gain_km2 = d$Gain, Loss_km2 = d$Loss,
  Persistent_km2 = d$Pers, Regenerating_km2 = d$Regen,
  Persistent_Loss_perc = d$pctPersLoss, Regenerating_Loss_perc = d$pctRegenLoss)
src <- readLines("scripts/plot_fig4.r")
src <- sub('ggsave\\("output/utm/forest_dynamics.png"', 'ggsave("output/diagnostico/forest_dynamics_planar.png"', src)
suppressMessages(eval(parse(text = src)))

```


**Tool Call: timeout 250 Rscript --vanilla output/diagnostico/regera_fig4.R 2>&1 | tail -5; ls -la output/diagnostico/*.png**
Status: Completed

```
-rw-r--r--. 1 jpmr jpmr 264437 nov 19 21:05 output/diagnostico/forest_dynamics_planar.png
-rw-r--r--. 1 jpmr jpmr 260730 nov 19 19:50 output/diagnostico/forest_dynamics.png
-rw-r--r--. 1 jpmr jpmr 365490 nov 19 19:50 output/diagnostico/forest_transitions_analysis.png
```

## Assistant

<thinking>
The transition figures come out nearly identical: the user's run gave a 0.07% difference in the ellipsoidal area, with the same proportions and only a km² label discrepancy on the axis. To keep things consistent, I'm considering copying over the regenerated forest_transitions, though rerunning it would need useful_objects and the loss rasters. The script may be slow, and the earlier ten-minute stall was probably from the freq step.

I'm going to leave the figures as they are, since the 0.07% difference in km² is only visible on the axis ticks. I'll mention that the user could rerun the forest dynamics script and plots in RStudio for exact consistency, since I changed the planar flag after their run. Next I'm copying the figures into the thesis and updating the composition numbers with the planar values.

Now I'm compiling the land cover composition for 1985 through 2025, with forest falling from about 22.75% to 13.68% and silviculture rising from 0.54% to 8.66%. Silviculture's biggest jump falls between 2005 and 2015, so I'll check that against the table.

I'm checking the loss figures now: about 109 km² lost in 1990, roughly a third of the 1985 forest area, with the 2025 loss down to around 12 km². Gains range from about 12 to 28 km², so I'll keep the 32% share as it is.

I'm checking the loss and gain shares now: persistent forest covers about 58.7% of 1985 forest, while regeneration accounts for roughly 41.3% and 83.7 km². The share of losses going to regeneration rises from about 31.5% in 2000 to 54.6% in 2010 and 73.3% in 2025, so I'll update the text with those figures. Last, the 2020–2025 loss rate comes to about 2.65%.

Next I'm working out the regeneration rates: the 2020–2025 gap is wider for regenerating forest, about 11.0% against 2.7% for persistent forest, roughly four times higher.

I'm checking the patch figures now: the number of forest patches rises from 2,499 in 1985 to 2,559 in 2025, while patches over 400 ha drop from 12 to 4, and their share of forest area falls from about 44% to 11%. The largest patch shrinks from roughly 3,483 ha to 790 ha, and I'm still working out the total area of the large patches.

I'm checking the patch size breakdown now: the share of small patches under 10 ha stays between about 86.6% and 87.5% every year, while their share of forest area rises from 13.0% to 21.8%. The 10–60 ha class grows from 240 to 271 patches with its area share going from 17.3% to 31.3%.

I'm checking the patch size breakdown against the table: the 180–400 ha class falls from 20 patches to 11, with its share of forest area going from 15.0% to 12.2%. The patches over 400 ha drop from 12 to 4, their share of forest area falling from 43.6% to 11.1%.

I'm checking the patch size shares against the table totals, and they add up to 100% for each year. Next I'm rechecking the share of small patches, which comes out at about 1.6 and moves from roughly 13% to 22% of the area. I'm also confirming the mean-area figures for the large patch classes.

Now I'm looking at the patch metrics: the nearest-neighbour distance for the smallest patches goes from 139 m in 1985 up to about 172 m in 2000, then eases back to 159 m. The share of forest patches within 200 m of each other drops from 81.2% to 72.4% by 2000 and partly recovers to 76.8%. The aggregation index also dips, from 87.7 to 83.2.

I'm checking the remaining patch and class figures against the text: the nearest-neighbour distance and aggregation index are confirmed, and the savanna aggregation trend is not significant over the full period.

I'm checking the landscape-level patch figures now: the number of forest patches rises from 7,165 in 1985 to 5,828 in 1995 and then to 6,544 by 2025, a 12.3% increase since 1995. The aggregation index climbs from about 89.5 in 1985 to roughly 91.7 around 1995–2005, then eases to 90.6 by 2025.

I'm rechecking the landscape patch numbers: forest patches went from 7,165 in 1985 down to 5,828 in 1995, then back up to 6,544 by 2025, a 12.3% rise since 1995. The landscape aggregation index climbed from about 89.5% to 91.7% by 1995, held there until 2005, and eased to 90.6% in 2025. Next I'm comparing these against the discussion text, which still has the older AI figures.

I'm checking the discussion text against the recalculated figures now: the persistent share in 2025 is about 59% and the regenerating share about 41%, with 84 km² lost. The 2020–2025 rates need updating to 11.0% against 2.7%.

Next I'm checking the discussion's savanna and forest-plus-savanna shares, which should read 19,0% to 20,8% rather than 20,9%, and I'm fixing the same figure in the results text.

Now I'm updating the Methods section: the minimum patch size changes to about 0.09 ha, roughly 60 m, and the reprojection and cell-size wording needs rewriting for the 900 m² planar pixel. I'm also dropping the sentence about thresholds differing from the analysis report, since the analysis now uses the thesis thresholds.

I'm going to take the Methods and Results text next, fixing the minimum patch size to about 0.09 ha, and rewriting the reprojection and cell-size wording to match the 900 m² pixel. I'll also leave out the note about thresholds, since the analysis now uses the thesis thresholds, and I'll bring the Eq. 5 note up to date before I open the results file.

Os diagnósticos estão corretos: a área total e as manchas batem com `ca` e `np`. Vou copiar as figuras novas para a tese e reler o capítulo para atualizar os números.


</thinking>

**Tool Call: D="../../dissertação/chapters/images/results"; cp LULC_analysis.png "$D/LULC_analysis.png" && cp patches.png "$D/patches.png" && cp output/diagnostico/forest_dynamics_planar.png "$D/forest_dynamics.png" && cp output/utm/forest_transitions_analysis.png "$D/forest_transitions_analysis.png" && echo copiado**
Status: Failed

The terminal command could not be approved because terminal does not allow shell substitutions or interpolations in permission-protected commands. Forbidden examples include $VAR, ${VAR}, $(...), backticks, $((...)), <(...), and >(...). Resolve those values before calling terminal, or ask the user for the literal value to use.

**Tool Call: Read file `dissertação/chapters/3.results.typ`**
Status: Completed

```9. Trabalho final/dissertação/chapters/3.results.typ
     1	#import "temp_conf.typ": *
     2	#import "../confs/utils.typ": *
     3	#import "../etc/tables.typ": *
     4	
     5	// acurácia não é tão bom, melhor intersection reunion, f1 score, precision
     6	
     7	= Resultados
     8	== Composição da paisagem e mudança no uso e cobertura do solo
     9	A paisagem de estudo, com 148.091 ha, passou por uma reorganização expressiva entre 1985 e 2025 (@LULC-analysis). A cobertura de formação florestal declinou de 22,79% (33.746,22 ha) para 13,72% (20.317,61 ha), uma redução de 39,8%. Quase toda a queda ocorreu no primeiro intervalo: a formação florestal passou a 16,58% em 1990 e a 14,98% em 1995, e a partir de 2000 variou entre 13,0% e 14,1% da paisagem.
    10	
    11	A silvicultura foi a principal mudança de uso da terra. Sua área cresceu cerca de 16 vezes, de 0,54% (807,65 ha) em 1985 para 8,66% (12.821,78 ha) em 2025, com a maior parte da expansão entre 2005 e 2015. A pastagem, classe matricial da paisagem, variou entre 55,8% e 65,2% ao longo da série, com pico em 1995 e redução para 56,5% em 2025.
    12	
    13	Somadas, as formações florestal e savânica, que representam a vegetação nativa arbórea, ocupavam 31,2% da paisagem em 1985, 21,8% em 1990 e 19,2% em 1995. Desde então a proporção se manteve entre 19,0% e 20,9%, valor que se mantém em 2025 (20,5%).
    14	
    15	// #figtable(
    16	  caption: [Proporção (%) de cada classe de uso e cobertura do solo na paisagem de Pontinha em anos selecionados. Demais classes (água, mineração e lavouras) não são apresentadas.],
    17	  columns: (auto, auto, auto, auto, auto, auto),
    18	  headers: ([*Classe*], [*1985*], [*1995*], [*2005*], [*2015*], [*2025*]),
    19	  [Formação florestal], [22,79], [14,98], [13,49], [13,85], [13,72],
    20	  [Formação savânica], [8,39], [4,21], [6,00], [6,46], [6,80],
    21	  [Formação campestre], [8,95], [8,93], [9,55], [8,82], [7,64],
    22	  [Silvicultura], [0,54], [3,03], [3,76], [7,98], [8,66],
    23	  [Pastagem], [55,84], [65,23], [62,96], [57,91], [56,48],
    24	  [Área urbanizada], [2,42], [2,22], [1,92], [1,97], [2,20],
    25	) <tab-composicao>
    26	
    27	#figure(image("images/results/LULC_analysis.png"), caption: [Evolução da composição da paisagem de Pontinha (1985–2025), em proporção da área total (%).]) <LULC-analysis>
    28	
    29	#nota([
    30	  A transição 1985–1990 é a maior do período: formação florestal −27%, formação savânica −37%, pastagem +13%. Antes de submeter, verificar essa transição nos mapas anuais da Coleção 11 do MapBiomas, para descartar uma descontinuidade de classificação nos primeiros anos da série. Todas as tendências calculadas sobre 1985–2025 herdam esse intervalo.
    31	])
    32	
    33	== Dinâmica da floresta
    34	A perda florestal foi maior no início da série. Ela diminuiu de 109,4 km² no intervalo 1985–1990 (32% dos 337,5 km² de floresta existentes em 1985) para 12,1 km² no intervalo 2020–2025, enquanto o ganho florestal variou entre 11,7 e 28,4 km² por intervalo (@forest-dinamics). A floresta persistente, presente desde 1985, reduziu-se continuamente de 92,9% da cobertura florestal em 1990 para 58,7% em 2025, e a floresta em regeneração, que resulta de ganhos posteriores a 1985, passou de 7,1% para 41,3%, ou 84 km² em 2025.
    35	
    36	Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).
    37	
    38	A perda passou a atingir cada vez mais a floresta em regeneração. A fração da perda que incidiu sobre floresta em regeneração foi nula em 1990, quando toda a floresta era persistente por definição, e aumentou continuamente para 31% em 2000, 54% em 2010 e 73% em 2025. Essa inversão acompanha o aumento da participação da floresta em regeneração no estoque florestal, e portanto não indica, por si só, que a floresta regenerada seja suprimida preferencialmente. Para isso, seria necessário comparar a taxa de perda de cada categoria em relação à sua área disponível no início do intervalo. Por exemplo, no intervalo 2020–2025, a perda foi de 3,2 km² sobre 122 km² de floresta persistente (2,6%) e de 8,9 km² sobre 81 km² de floresta em regeneração (10,9%), uma taxa cerca de quatro vezes maior.
    39	
    40	#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>
    41	
    42	#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>
    43	
    44	
    45	#nota([
    46	  Figuras e valores desta seção foram regerados após a correção de dois erros nos scripts: áreas calculadas como nº de pixels × 900 m² em raster lon/lat (célula real ≈ 845 m²; as áreas estavam 6,5% acima) e $"Perda reg."_n = "Perda"_n times "Ganho"_(n-1)$, que ignora floresta regenerada em intervalos anteriores. A Eq. 5 do artigo de referência tem a mesma formulação, então a definição usada aqui ($"Perda"_n times (1 - "Persistente"_(n-1))$) difere dela e deve ser descrita nos Métodos.
    47	])
    48	
    49	== Estrutura das manchas florestais
    50	O número de manchas florestais aumentou levemente, de 2.438 em 1985 para 2.510 em 2025. Já a distribuição de tamanho mudou de forma marcante. As manchas com mais de 400 ha passaram de 11 para 4, e a sua participação na área florestal caiu de 41,6% para 11,2% (@patches). A maior mancha florestal reduziu-se de 3.436 ha (1985) para 785 ha (2025), e a área ocupada pelas manchas acima de 400 ha caiu de cerca de 14.040 ha para cerca de 2.270 ha.
    51	
    52	Em paralelo, a área florestal se deslocou para classes de menor tamanho. As manchas menores que 10 ha, que correspondem a 86–87% de todas as manchas em todos os anos, passaram de 12,6% para 21,5% da área florestal, enquanto as classes de 10–60 ha e 60–180 ha ganharam participação. Essa redistribuição indica fragmentação das manchas grandes, e não apenas perda de área.
    53	
    54	// #figtable(
    55	//   caption: [Número de manchas e proporção da área florestal por classe de tamanho, em 1985, 2010 e 2025.],
    56	//   columns: (auto, auto, auto, auto, auto, auto),
    57	//   headers: ([*Classe de área*], [*Manchas 1985*], [*Manchas 2025*], [*Área 1985 (%)*], [*Área 2010 (%)*], [*Área 2025 (%)*]),
    58	//   [< 10 ha], [2.119], [2.170], [12,6], [22,2], [21,5],
    59	//   [10–60 ha], [243], [277], [17,0], [31,1], [31,4],
    60	//   [60–180 ha], [43], [47], [11,8], [25,0], [22,8],
    61	//   [180–400 ha], [22], [12], [17,0], [11,5], [13,2],
    62	//   [> 400 ha], [11], [4], [41,6], [10,2], [11,2]
    63	// ) <tab-manchas>
    64	
    65	#figure(image("images/results/patches.png"), caption: [Número de manchas florestais por classe de área (a, b) e proporção da área florestal ocupada por cada classe (c), 1985–2025. O painel b amplia as classes de maior área.]) <patches>
    66	
    67	Quanto à forma, as manchas maiores são também mais recortadas. O índice de forma médio foi de cerca de 1,6 nas manchas menores que 10 ha, e de 6,4 a 8,1 nas manchas maiores que 400 ha. A forma ponderada pela área das manchas florestais caiu de 5,5 para 3,4, o que indica que os remanescentes grandes e complexos foram substituídos por manchas mais simples.
    68	
    69	O isolamento das manchas menores (< 10 ha) aumentou entre 1985 e 2000. A distância média ao vizinho mais próximo passou de 141 m para 173 m em 2000 e recuou para 160 m em 2025. A proporção de manchas com vizinho a até 200 m caiu de 80,7% (1985) para 71,2% (2000) e recuperou-se parcialmente para 75,7% (2025), sem retornar ao nível inicial. Já a agregação da floresta diminuiu de forma contínua: o índice de agregação (AI) caiu de 88,1% para 83,8%, e o índice de aglutinação (CLUMPY) de 0,846 para 0,813. Com apenas nove datas, essas tendências são apenas descritivas (correlação de Spearman ρ = −0,98 e −1,00).
    70	
    71	#nota([
    72	  As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo. Além disso, os limites de classe de tamanho usados aqui (\<10, 10–60, 60–180, 180–400 e \>400 ha) diferem dos adotados no relatório de análise (10–50, 50–100 e 100–400 ha); os valores de forma e de ENN por classe devem ser recalculados com os limites finais.
    73	])
    74	
    75	== Padrões nas demais classes e na paisagem
    76	Outras classes mostraram trajetórias próprias. A formação campestre perdeu manchas de forma acentuada (de 1.631 para 518 manchas ao longo da série), enquanto a área média de cada mancha aumentou de 8 para 25 ha em 2015, o que sugere consolidação, e não fragmentação. A silvicultura passou de 55 para 296 manchas, com formas cada vez mais compactas (AI de 88,9% para 94,4%). A formação savânica apresentou aumento de AI após 1995 (de 78,3% para 81,1%), mas sem tendência estatisticamente significativa (p > 0,3).
    77	
    78	Na escala da paisagem, o número total de manchas caiu de 7.020 em 1985 para 5.714 em 1995 e voltou a subir para 6.434 em 2025 (+12,6% desde 1995). A agregação da paisagem aumentou entre 1995 e 2005 (AI de 89,8% para 92,0%) e voltou a cair para 90,9% em 2025, indicando que a matriz se tornou novamente mais fragmentada após 2005.
    79	
    80	#[
    81	  #bibliography("../refs.bib", style: "apa")
    82	] <skip>

```


## Assistant

<thinking>
I'm looking at the Typst file the user edited: several tables are now commented out, and the line that opens one of them has only its first line commented, so the leftover lines could render as stray text or cause a compile error. They also removed the reference to the "tab-manchas" table, so I need to leave that alone and work around it.

I'm going to comment out the rest of the half-commented table so the whole block is consistently disabled. I'll keep it commented rather than deleting it, in case the user wants it back, and I'll mention it afterward. Then I'll compile to check for errors. Before that, I need to copy the figures over using literal paths, since the earlier substitution failed.


</thinking>

O terminal recusou a variável `$D`. Repito com caminhos literais.

**Tool Call: cp LULC_analysis.png "../../dissertação/chapters/images/results/LULC_analysis.png" && cp patches.png "../../dissertação/chapters/images/results/patches.png" && cp output/diagnostico/forest_dynamics_planar.png "../../dissertação/chapters/images/results/forest_dynamics.png" && cp output/utm/forest_transitions_analysis.png "../../dissertação/chapters/images/results/forest_transitions_analysis.png" && echo copiado**
Status: Completed

```
copiado
```

**Tool Call: typst compile main.typ /tmp/out.pdf 2>&1 | head -20**
Status: Completed

Command executed successfully.

## Assistant

<thinking>
I'm fixing the half-commented table by commenting it out fully, then moving on to rewriting the Results text with updated numbers. Forest cover drops from 22.75% (33.698 ha) to 13.68% (20.252 ha), a decline of about 39.9%, which I've checked against the CSV figures.

Now I'm checking the percentages for the 1990 and later years, and the forest and savanna figures that go with them. Silvicultura grows from about 0.5% to nearly 9%, roughly sixteen times larger, with most of that expansion coming between 2005 and 2015.

I'm going to redo the commented-out composition table with the updated values for 1985 through 2025, keeping it commented so it's ready if I need it. It covers forest, savanna, campestre, silvicultura, pastagem and urbana, with the urbana figure at 2.22 or 2.23 depending on rounding.

I'm finishing the percentage and area figures for the dynamics section: the loss in 1990 is about 109.4 km², roughly 32% of the 1985 forest area of 337.0 km², and the 2025 loss drops to 12.1 km². Gains range from 11.8 to 28.4 km², and the persistent area goes from about 92.9% down to 58.7%, while regeneration climbs from 7.1% to 41.3%, a total of about 84 km².

I'm working out the transition percentages from the figure, with pasture ranging from about 47% to 74%, and silvicultura going from roughly 13% to 30% between 1990 and 2015. I'm also checking the regeneration losses, which reach about 31.5% by 2000 and 54.6% by 2010, before settling on the figures I'll use in the text.

I'm checking the 2020–2025 rates now: persistent area at about 2.7% and regeneration at about 11%, which puts regeneration roughly four times faster. I'll add a note about the reprojection in place of the old one.

Next I'm pulling the patch statistics for the forest class: the number of patches rises from 2,499 in 1985 to 2,559 in 2025, while those over 400 ha drop from 12 to 4, falling from 43.6% to 11.1% of the area. The largest patch shrinks from about 3,483 ha to roughly 790 ha, and the area in patches over 400 ha goes from around 14,700 ha down to about 2,250 ha, with a low of 1,940 ha in 2010. Patches under 10 ha make up between 86.6% and 87.5% of the count, and their share of the area rises from 13.0% to 21.8%.

Next I'm turning to patch size and shape: the share of patches under 10 ha holds at about 1.6 in the shape index, patches above 400 ha range from 6.4 to 7.7, and the area-weighted measure falls from about 5.6 to 3.4. I'm also noting the isolation figures, where the mean nearest-neighbour distance for small patches jumps to about 168 in 1990 and then stays around that level.

I'm checking the shape and isolation figures now: the shape index for forest drops from about 87.7 to 83.2, and the clumpiness index from 0.841 to 0.806. The nearest-neighbour distances for small patches fall back to the 156–160 range by 2025, while the share of patches within 200 m dips to about 72% around 2000 before recovering to roughly 77%.

I'm checking the forest isolation figures now: the shape index falls roughly in step with the clumpiness index, though it ticks up slightly between 2010 and 2015, so the decline isn't strictly continuous. The patch count rises and then falls back, going from 2,499 down to 2,319 in 1990 before climbing to 2,559 by 2025.

I'm checking the remaining figures for the other land-use classes: campestre drops from 1,655 patches to 524, with mean patch area rising from 8.0 to 24.6 ha by 2015 before easing back. Silvicultura goes from 57 patches to 293, and its aggregation index climbs from 88.4% to 94.1%.

I'm checking the landscape-level figures now: the patch count falls from 7,165 in 1985 to 5,828 in 1995, then rises to 6,544 by 2025, about 12% more than in 1995. The aggregation index goes from 89.5% to 91.7% between 1985 and 1995, holds there through 2005, and then slips to 90.6% by 2025.

I'm going through the remaining notes on thresholds: the analysis now uses the thesis thresholds, so the old mismatch note can go, while the forest and savanna merge note stays. I'm planning to rewrite the Results file and keep the commented tables, updating them to match the new numbers.

I'm working through the commented-out patch-size table now, with counts and area shares for 1985, 2010 and 2025 across each size class, using the figures as given.

Compilei tudo; agora reescrevo os Resultados com os números do UTM 30 m e mantenho os comentários das tabelas.


</thinking>

**Tool Call: dissertação/chapters/3.results.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/3.results.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ": *

// acurácia não é tão bom, melhor intersection reunion, f1 score, precision

= Resultados
== Composição da paisagem e mudança no uso e cobertura do solo
A paisagem de estudo, com 148.092 ha, passou por uma reorganização expressiva entre 1985 e 2025 (@LULC-analysis). A cobertura de formação florestal declinou de 22,75% (33.698 ha) para 13,68% (20.252 ha), uma redução de 39,9%. Quase toda a queda ocorreu no primeiro intervalo: a formação florestal passou a 16,54% em 1990 e a 14,94% em 1995, e a partir de 2000 variou entre 12,9% e 14,1% da paisagem.

A silvicultura foi a principal mudança de uso da terra. Sua área cresceu cerca de 16 vezes, de 0,54% (806 ha) em 1985 para 8,66% (12.821 ha) em 2025, com a maior parte da expansão entre 2005 e 2015. A pastagem, classe matricial da paisagem, variou entre 55,9% e 65,3% ao longo da série, com pico em 1995 e redução para 56,5% em 2025.

Somadas, as formações florestal e savânica, que representam a vegetação nativa arbórea, ocupavam 31,1% da paisagem em 1985, 21,8% em 1990 e 19,1% em 1995. Desde então a proporção se manteve entre 19,0% e 20,8%, e foi de 20,5% em 2025.

// #figtable(
//   caption: [Proporção (%) de cada classe de uso e cobertura do solo na paisagem de Pontinha em anos selecionados. Demais classes (água, mineração e lavouras) não são apresentadas.],
//   columns: (auto, auto, auto, auto, auto, auto),
//   headers: ([*Classe*], [*1985*], [*1995*], [*2005*], [*2015*], [*2025*]),
//   [Formação florestal], [22,75], [14,94], [13,45], [13,81], [13,68],
//   [Formação savânica], [8,38], [4,20], [5,98], [6,45], [6,80],
//   [Formação campestre], [8,96], [8,94], [9,56], [8,84], [7,65],
//   [Silvicultura], [0,54], [3,02], [3,76], [7,99], [8,66],
//   [Pastagem], [55,87], [65,26], [63,00], [57,93], [56,52],
//   [Área urbanizada], [2,42], [2,22], [1,92], [1,98], [2,20],
// ) <tab-composicao>

#figure(image("images/results/LULC_analysis.png"), caption: [Evolução da composição da paisagem de Pontinha (1985–2025), em proporção da área total (%).]) <LULC-analysis>

#nota([
  A transição 1985–1990 é a maior do período: formação florestal −27%, formação savânica −37%, pastagem +13%. Antes de submeter, verificar essa transição nos mapas anuais da Coleção 11 do MapBiomas, para descartar uma descontinuidade de classificação nos primeiros anos da série. Todas as tendências calculadas sobre 1985–2025 herdam esse intervalo.
])

== Dinâmica da floresta
A perda florestal foi maior no início da série. Ela diminuiu de 109,4 km² no intervalo 1985–1990 (32% dos 337,0 km² de floresta existentes em 1985) para 12,1 km² no intervalo 2020–2025, enquanto o ganho florestal variou entre 11,8 e 28,4 km² por intervalo (@forest-dinamics). A floresta persistente, presente desde 1985, reduziu-se continuamente de 92,9% da cobertura florestal em 1990 para 58,7% em 2025, e a floresta em regeneração, que resulta de ganhos posteriores a 1985, passou de 7,1% para 41,3%, ou 84 km² em 2025.

Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).

A perda passou a atingir cada vez mais a floresta em regeneração. A fração da perda que incidiu sobre floresta em regeneração foi nula em 1990, quando toda a floresta era persistente por definição, e aumentou continuamente para 31,5% em 2000, 54,6% em 2010 e 73,3% em 2025. Essa inversão acompanha o aumento da participação da floresta em regeneração no estoque florestal, e portanto não indica, por si só, que a floresta regenerada seja suprimida preferencialmente. Para isso, é necessário comparar a taxa de perda de cada categoria em relação à sua área disponível no início do intervalo. No intervalo 2020–2025, a perda foi de 3,2 km² sobre 122 km² de floresta persistente (2,7%) e de 8,9 km² sobre 81 km² de floresta em regeneração (11,0%), uma taxa cerca de quatro vezes maior. A diferença já existia nos intervalos anteriores (por exemplo, 6,9% contra 19,9% em 2005–2010).

#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>

#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>

#nota([
  Todas as análises espaciais partem de rasters reclassificados e reprojetados uma única vez para EPSG:31983 com pixel de 30 m (`class_reclassify.r`), e as áreas usam a grade planar de 900 m² por célula, a mesma convenção do _landscapemetrics_. Com isso, a floresta calculada na análise de dinâmica coincide com a das métricas de paisagem (diferença < 0,1%, por arredondamento de ≈ 0,07% da área elipsoidal). A perda em floresta em regeneração é calculada como $"Perda"_n times (1 - "Persistente"_(n-1))$, o que difere da Eq. 5 do artigo de referência ($"Perda"_n times "Ganho"_(n-1)$), que ignora a floresta regenerada em intervalos anteriores. Essa definição deve ser descrita nos Métodos.
])

== Estrutura das manchas florestais
O número de manchas florestais caiu de 2.499 em 1985 para 2.319 em 1990 e voltou a subir desde então, chegando a 2.559 em 2025 (+10,3% desde 1990). A distribuição de tamanho mudou de forma marcante. As manchas com mais de 400 ha passaram de 12 para 4, e a sua participação na área florestal caiu de 43,6% para 11,1% (@patches). A maior mancha florestal reduziu-se de 3.483 ha (1985) para 790 ha (2025), e a área ocupada pelas manchas acima de 400 ha caiu de cerca de 14.700 ha para cerca de 2.250 ha.

Em paralelo, a área florestal se deslocou para classes de menor tamanho. As manchas menores que 10 ha, que correspondem a 86,6% a 87,5% de todas as manchas em todos os anos, passaram de 13,0% para 21,8% da área florestal, enquanto as classes de 10–60 ha e 60–180 ha passaram de 17,3% para 31,3% e de 11,1% para 23,6%, respectivamente. Essa redistribuição indica fragmentação das manchas grandes, e não apenas perda de área.

// #figtable(
//   caption: [Número de manchas e proporção da área florestal por classe de tamanho, em 1985, 2010 e 2025.],
//   columns: (auto, auto, auto, auto, auto, auto),
//   headers: ([*Classe de área*], [*Manchas 1985*], [*Manchas 2025*], [*Área 1985 (%)*], [*Área 2010 (%)*], [*Área 2025 (%)*]),
//   [< 10 ha], [2.187], [2.226], [13,0], [22,0], [21,8],
//   [10–60 ha], [240], [271], [17,3], [31,1], [31,3],
//   [60–180 ha], [40], [47], [11,1], [25,0], [23,6],
//   [180–400 ha], [20], [11], [15,0], [11,8], [12,2],
//   [> 400 ha], [12], [4], [43,6], [10,1], [11,1]
// ) <tab-manchas>

#figure(image("images/results/patches.png"), caption: [Número de manchas florestais por classe de área (a, b) e proporção da área florestal ocupada por cada classe (c), 1985–2025. O painel b amplia as classes de maior área.]) <patches>

Quanto à forma, as manchas maiores são também mais recortadas. O índice de forma médio foi de cerca de 1,6 nas manchas menores que 10 ha, e de 6,4 a 7,7 nas manchas maiores que 400 ha. A forma ponderada pela área das manchas florestais caiu de 5,6 para 3,4, o que indica que os remanescentes grandes e complexos foram substituídos por manchas mais simples.

O isolamento das manchas menores (< 10 ha) aumentou entre 1985 e 1990: a distância média ao vizinho mais próximo passou de 139 m para 168 m, manteve-se entre 168 m e 172 m até 2010, e recuou para 159 m em 2025, ainda acima do valor inicial. A proporção de manchas florestais com vizinho a até 200 m caiu de 81,2% (1985) para 72,4% (2000) e recuperou-se parcialmente para 76,8% (2025), sem retornar ao nível inicial. A proporção com vizinho a até 100 m caiu de 58,4% para 46,1% em 2005, e foi de 49,4% em 2025. As manchas acima de 400 ha apresentam o menor valor possível de ENN (60 m, ou dois pixels) desde 1990, ou seja, as grandes manchas remanescentes têm vizinhas muito próximas.

Já a agregação da floresta diminuiu quase continuamente: o índice de agregação (AI) caiu de 87,7% para 83,2%, com estabilização após 2010 (83,4% em 2010 e 83,2% em 2025), e o índice de aglutinação (CLUMPY) caiu de 0,841 para 0,806 em todos os intervalos. Com apenas nove datas, essas tendências são apenas descritivas (correlação de Spearman ρ = −0,98 e −1,00).

#nota([
  As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo.
])

== Padrões nas demais classes e na paisagem
Outras classes mostraram trajetórias próprias. A formação campestre perdeu manchas de forma acentuada (de 1.655 para 524 manchas ao longo da série), enquanto a área média de cada mancha aumentou de 8,0 para 24,6 ha em 2015 e recuou para 21,6 ha em 2025, o que sugere consolidação seguida de perda de área, e não fragmentação. A silvicultura passou de 57 para 293 manchas, com formas cada vez mais compactas (AI de 88,4% para 94,1%). A formação savânica apresentou aumento de AI após 1995 (de 77,6% para 80,5%), mas sem tendência estatisticamente significativa (ρ de Spearman entre 0,17 e 0,38, p > 0,3).

Na escala da paisagem, o número total de manchas caiu de 7.165 em 1985 para 5.828 em 1995 e voltou a subir para 6.544 em 2025 (+12,3% desde 1995). A agregação da paisagem aumentou de 89,5% em 1985 para 91,7% em 1995 e permaneceu nesse patamar até 2010, voltando a cair para 90,6% em 2025, indicando que a matriz se tornou novamente mais fragmentada após 2010.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


## Assistant

<thinking>
I'm checking the figures in my text against the output: the forest decline works out to about 39.9%, and the 1990 and 1995 values match. I'm now going through the post-2000 values and rounding 12.948 to 12.9.

I'm checking the remaining figures against the output: the silviculture numbers, the 2005–2015 expansion, the pasture range, forest-plus-savanna values, the transition percentages, and the dynamics losses and gains.

I'm checking the destination percentages for pasture and silviculture against the new figure, and the 2010 silviculture value seems to have changed.

I'm confirming the remaining checks: the 2000 to 2025 post-peak range, the Silviculture and Pasture shares, the forest-plus-savanna figures, and the regeneration loss rates. The 2005 to 2010 rates are still being compared, with 6.9% against 19.9%.

I'm checking the 2005 to 2010 loss rates against the new figures, which come out to 6.9% and 19.9%, and I'm confirming the forest dynamics numbers match the metrics. They were computed on the same planar area, so the difference I had noted earlier doesn't exist and the footnote needs rewording.

I'm correcting the note on the forest dynamics figures: the difference of about 0.07% comes from the ellipsoidal area in the earlier run, so I'll reword the footnote and mention that the user should rerun the scripts so the output folder matches. The patch numbers also check out: 2,559 patches in 2025 against 2,319 in 1990 is a rise of about 10.3%, and patches over 400 hectares dropped from 12 to 4.

I'm checking the patch figures: the largest patch drops from about 3,483 to 790 hectares, and the area in patches over 400 hectares falls from roughly 14,700 to 2,250. The share of patches under 10 hectares sits between 86.6% and 87.5%, and the area shares for the three smaller size classes also match the output. Finally, the shape index values for the small and large patches, and the shape-weighted figure dropping from 5.6 to 3.4, are consistent with what I wrote.

I'm checking the ENN values for the small patches: they sit around 168 m from 1990 to 2010, drop to about 159 m by 2025, and the 200 m and 100 m size classes bottom out in 2000 and 2005 before recovering.

I'm checking the nearest-neighbour distances for the large patches, where the value of 60 means the closest neighbour sits about 30 m away, and the aggregation index drops from 87.7% to 83.2%, levelling off after 2010. The CLUMPY index falls steadily from 0.841 to 0.806, and the Spearman correlations are all negative, around -0.98 and -1.

I'm checking the landscape-level numbers next: the patch count goes from 7,165 in 1995 to 5,828, then up to 6,544, a rise of about 12.3%, and the aggregation index moves from 89.5% to 91.7% over that stretch. The remaining Campestre and Silviculture checks and the Savanna correlations line up with the output.

I'm checking the 2005 to 2010 loss rates and confirming the percentages for the later patch figures. I'm also going to reword the note about the forest dynamics areas, since the planar figures match the metrics and the small difference only came from the earlier ellipsoidal run.

Confiro os números do texto contra as saídas; a nota sobre a diferença de 0,07% será corrigida, pois a figura já coincide com as métricas.


</thinking>

**Tool Call: dissertação/chapters/3.results.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/3.results.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ": *

// acurácia não é tão bom, melhor intersection reunion, f1 score, precision

= Resultados
== Composição da paisagem e mudança no uso e cobertura do solo
A paisagem de estudo, com 148.092 ha, passou por uma reorganização expressiva entre 1985 e 2025 (@LULC-analysis). A cobertura de formação florestal declinou de 22,75% (33.698 ha) para 13,68% (20.252 ha), uma redução de 39,9%. Quase toda a queda ocorreu no primeiro intervalo: a formação florestal passou a 16,54% em 1990 e a 14,94% em 1995, e a partir de 2000 variou entre 12,9% e 14,1% da paisagem.

A silvicultura foi a principal mudança de uso da terra. Sua área cresceu cerca de 16 vezes, de 0,54% (806 ha) em 1985 para 8,66% (12.821 ha) em 2025, com a maior parte da expansão entre 2005 e 2015. A pastagem, classe matricial da paisagem, variou entre 55,9% e 65,3% ao longo da série, com pico em 1995 e redução para 56,5% em 2025.

Somadas, as formações florestal e savânica, que representam a vegetação nativa arbórea, ocupavam 31,1% da paisagem em 1985, 21,8% em 1990 e 19,1% em 1995. Desde então a proporção se manteve entre 19,0% e 20,8%, e foi de 20,5% em 2025.

// #figtable(
//   caption: [Proporção (%) de cada classe de uso e cobertura do solo na paisagem de Pontinha em anos selecionados. Demais classes (água, mineração e lavouras) não são apresentadas.],
//   columns: (auto, auto, auto, auto, auto, auto),
//   headers: ([*Classe*], [*1985*], [*1995*], [*2005*], [*2015*], [*2025*]),
//   [Formação florestal], [22,75], [14,94], [13,45], [13,81], [13,68],
//   [Formação savânica], [8,38], [4,20], [5,98], [6,45], [6,80],
//   [Formação campestre], [8,96], [8,94], [9,56], [8,84], [7,65],
//   [Silvicultura], [0,54], [3,02], [3,76], [7,99], [8,66],
//   [Pastagem], [55,87], [65,26], [63,00], [57,93], [56,52],
//   [Área urbanizada], [2,42], [2,22], [1,92], [1,98], [2,20],
// ) <tab-composicao>

#figure(image("images/results/LULC_analysis.png"), caption: [Evolução da composição da paisagem de Pontinha (1985–2025), em proporção da área total (%).]) <LULC-analysis>

#nota([
  A transição 1985–1990 é a maior do período: formação florestal −27%, formação savânica −37%, pastagem +13%. Antes de submeter, verificar essa transição nos mapas anuais da Coleção 11 do MapBiomas, para descartar uma descontinuidade de classificação nos primeiros anos da série. Todas as tendências calculadas sobre 1985–2025 herdam esse intervalo.
])

== Dinâmica da floresta
A perda florestal foi maior no início da série. Ela diminuiu de 109,4 km² no intervalo 1985–1990 (32% dos 337,0 km² de floresta existentes em 1985) para 12,1 km² no intervalo 2020–2025, enquanto o ganho florestal variou entre 11,8 e 28,4 km² por intervalo (@forest-dinamics). A floresta persistente, presente desde 1985, reduziu-se continuamente de 92,9% da cobertura florestal em 1990 para 58,7% em 2025, e a floresta em regeneração, que resulta de ganhos posteriores a 1985, passou de 7,1% para 41,3%, ou 84 km² em 2025.

Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).

A perda passou a atingir cada vez mais a floresta em regeneração. A fração da perda que incidiu sobre floresta em regeneração foi nula em 1990, quando toda a floresta era persistente por definição, e aumentou continuamente para 31,5% em 2000, 54,6% em 2010 e 73,3% em 2025. Essa inversão acompanha o aumento da participação da floresta em regeneração no estoque florestal, e portanto não indica, por si só, que a floresta regenerada seja suprimida preferencialmente. Para isso, é necessário comparar a taxa de perda de cada categoria em relação à sua área disponível no início do intervalo. No intervalo 2020–2025, a perda foi de 3,2 km² sobre 122 km² de floresta persistente (2,7%) e de 8,9 km² sobre 81 km² de floresta em regeneração (11,0%), uma taxa cerca de quatro vezes maior. A diferença já existia nos intervalos anteriores (por exemplo, 6,9% contra 19,9% em 2005–2010).

#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>

#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>

#nota([
  Todas as análises espaciais partem de rasters reclassificados e reprojetados uma única vez para EPSG:31983 com pixel de 30 m (`class_reclassify.r`), e as áreas usam a grade planar de 900 m² por célula, a mesma convenção do _landscapemetrics_. Com isso, a área florestal da análise de dinâmica coincide exatamente com a das métricas de paisagem (por exemplo, 245,01 km² em 1990). A perda em floresta em regeneração é calculada como $"Perda"_n times (1 - "Persistente"_(n-1))$, o que difere da Eq. 5 do artigo de referência ($"Perda"_n times "Ganho"_(n-1)$), que ignora a floresta regenerada em intervalos anteriores. Essa definição deve ser descrita nos Métodos.
])

== Estrutura das manchas florestais
O número de manchas florestais caiu de 2.499 em 1985 para 2.319 em 1990 e voltou a subir desde então, chegando a 2.559 em 2025 (+10,3% desde 1990). A distribuição de tamanho mudou de forma marcante. As manchas com mais de 400 ha passaram de 12 para 4, e a sua participação na área florestal caiu de 43,6% para 11,1% (@patches). A maior mancha florestal reduziu-se de 3.483 ha (1985) para 790 ha (2025), e a área ocupada pelas manchas acima de 400 ha caiu de cerca de 14.700 ha para cerca de 2.250 ha.

Em paralelo, a área florestal se deslocou para classes de menor tamanho. As manchas menores que 10 ha, que correspondem a 86,6% a 87,5% de todas as manchas em todos os anos, passaram de 13,0% para 21,8% da área florestal, enquanto as classes de 10–60 ha e 60–180 ha passaram de 17,3% para 31,3% e de 11,1% para 23,6%, respectivamente. Essa redistribuição indica fragmentação das manchas grandes, e não apenas perda de área.

// #figtable(
//   caption: [Número de manchas e proporção da área florestal por classe de tamanho, em 1985, 2010 e 2025.],
//   columns: (auto, auto, auto, auto, auto, auto),
//   headers: ([*Classe de área*], [*Manchas 1985*], [*Manchas 2025*], [*Área 1985 (%)*], [*Área 2010 (%)*], [*Área 2025 (%)*]),
//   [< 10 ha], [2.187], [2.226], [13,0], [22,0], [21,8],
//   [10–60 ha], [240], [271], [17,3], [31,1], [31,3],
//   [60–180 ha], [40], [47], [11,1], [25,0], [23,6],
//   [180–400 ha], [20], [11], [15,0], [11,8], [12,2],
//   [> 400 ha], [12], [4], [43,6], [10,1], [11,1]
// ) <tab-manchas>

#figure(image("images/results/patches.png"), caption: [Número de manchas florestais por classe de área (a, b) e proporção da área florestal ocupada por cada classe (c), 1985–2025. O painel b amplia as classes de maior área.]) <patches>

Quanto à forma, as manchas maiores são também mais recortadas. O índice de forma médio foi de cerca de 1,6 nas manchas menores que 10 ha, e de 6,4 a 7,7 nas manchas maiores que 400 ha. A forma ponderada pela área das manchas florestais caiu de 5,6 para 3,4, o que indica que os remanescentes grandes e complexos foram substituídos por manchas mais simples.

O isolamento das manchas menores (< 10 ha) aumentou entre 1985 e 1990: a distância média ao vizinho mais próximo passou de 139 m para 168 m, manteve-se entre 168 m e 172 m até 2010, e recuou para 159 m em 2025, ainda acima do valor inicial. A proporção de manchas florestais com vizinho a até 200 m caiu de 81,2% (1985) para 72,4% (2000) e recuperou-se parcialmente para 76,8% (2025), sem retornar ao nível inicial. A proporção com vizinho a até 100 m caiu de 58,4% para 46,1% em 2005, e foi de 49,4% em 2025. As manchas acima de 400 ha apresentam o menor valor possível de ENN (60 m, ou dois pixels) desde 1990, ou seja, as grandes manchas remanescentes têm vizinhas muito próximas.

Já a agregação da floresta diminuiu quase continuamente: o índice de agregação (AI) caiu de 87,7% para 83,2%, com estabilização após 2010 (83,4% em 2010 e 83,2% em 2025), e o índice de aglutinação (CLUMPY) caiu de 0,841 para 0,806 em todos os intervalos. Com apenas nove datas, essas tendências são apenas descritivas (correlação de Spearman ρ = −0,98 e −1,00).

#nota([
  As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo.
])

== Padrões nas demais classes e na paisagem
Outras classes mostraram trajetórias próprias. A formação campestre perdeu manchas de forma acentuada (de 1.655 para 524 manchas ao longo da série), enquanto a área média de cada mancha aumentou de 8,0 para 24,6 ha em 2015 e recuou para 21,6 ha em 2025, o que sugere consolidação seguida de perda de área, e não fragmentação. A silvicultura passou de 57 para 293 manchas, com formas cada vez mais compactas (AI de 88,4% para 94,1%). A formação savânica apresentou aumento de AI após 1995 (de 77,6% para 80,5%), mas sem tendência estatisticamente significativa (ρ de Spearman entre 0,17 e 0,38, p > 0,3).

Na escala da paisagem, o número total de manchas caiu de 7.165 em 1985 para 5.828 em 1995 e voltou a subir para 6.544 em 2025 (+12,3% desde 1995). A agregação da paisagem aumentou de 89,5% em 1985 para 91,7% em 1995 e permaneceu nesse patamar até 2010, voltando a cair para 90,6% em 2025, indicando que a matriz se tornou novamente mais fragmentada após 2010.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


**Tool Call: Read file `dissertação/chapters/2.methods.typ` (lines 35-100)**
Status: Completed

```9. Trabalho final/dissertação/chapters/2.methods.typ
    35	== Análise de Uso e Cobertura do Solo
    36	    Os dados de LULC foram analisados em intervalos de cinco anos, de 1985 até 2025, resultando na análise de 9 anos (1985, 1990, 1995, 2000, 2005, 2010, 2015, 2020, 2025). Esse intervalo de resolução temporal permite a análise de mudanças estruturais na paisagem em escalas de tempo maiores sem perder a capacidade de diferenciação estrutural, e reduz a demanda computacional necessária para análise das métricas da paisagem @morales2026.
    37	    #[// Apud
    38	      - Alta autocorrelação temporal e diferenciação estrutural limitada à nível de paisagem (#ref([\@kennedy2018]))
    39	      - Esse intervalo espacial permite a análise em análises de fragmentação e conectividade, onde mudanças estruturais na paisagem ocorrem geralmente em maiores escalas de tempo. (#ref([\@song2018 \@vogelmann2012 \@winkler2021]))] <nota>
    40	
    41	    As análises de uso e cobertura do solo foram realizadas utilizando a métrica de proporção da paisagem (PLAND), que calcula a porcentagem de área que cada classe de uso e cobertura ocupa na paisagem, por meio da biblioteca _landscapemetrics_ @landscapemetrics, versão 2.2.1, em ambiente virtual R, versão 4.5.2.
    42	
    43	    Os rasters originais (WGS84, pixel nominal de 30 m) foram reprojetados para o sistema UTM SIRGAS 2000 zona 23S (EPSG:31983) pelo método do vizinho mais próximo, necessário para que áreas e distâncias fossem calculadas em unidades métricas. Como consequência, o pixel reprojetado difere do valor nominal de 900 m², e todas as áreas reportadas devem ser calculadas a partir da resolução do raster projetado, e não de uma área de pixel fixa.
    44	
    45	
    46	  === Reclassificação
    47	    Para simplificar a análise em classes representativas de cada uso e cobertura, as classes presentes na área do estudo da Coleção 11 do MapBiomas foram reclassificadas. A @id-reassign apresenta as reclassificações realizadas.
    48	
    49	    As classes de campo alagado e área pantanosa; formação campestre e afloramento rochoso foram classificadas em uma única classe de formação campestre.
    50	    O único cultivo que possuia uma classe própria foi a Soja, que foi agrupada com as outras Lavouras Perenes. // Talvez reagrupar tudo em uma única lavoura.
    51	
    52	    #id_reassign <id-reassign> // Tabela de reclassificação (vide table.ytp)
    53	
    54	
    55	
    56	== Análise da dinâmica florestal
    57	  A análise da dinâmica florestal foi feita com base na metodologia utilizada por #prose(<morales2026>).
    58	  Considerando que a cobertura florestal nunca é homogênea, e diferentes manchas de floresta podem se encontrar em diferentes estágios de sucessão, em cada ano da série histórica foram observados os eventos que ocorreram em cada remanescente de floresta, dado o ano ($t_n$) e o ano imediatamente anterior ($t_{n-1}$). Considerou-se floresta estável quando há presença de floresta em $t_n$ e $t_{n-1}$; Ganho florestal foi definido como a presença de floresta em $t_n$ e a ausência de floresta em $t_{n-1}$; e Perda Florestal como a ausência de floresta em $t_n$ e a presença de floresta em $t_{n-1}$.
    59	
    60	  Dessa maneira, primeiramente foram gerados mapas binários de cobertura florestal ($1="floresta", 0="não floresta"$), e subsequentemente, cada píxel de cada raster da série histórica foi categorizado conforme as fórmulas _abaixo_. #nota([Ver como citar equações concatenadas (Eq.1-3)])), utilizando a biblioteca virtual _terra_, versão 1.9-50, em linguagem R, versão 4.5.2. O pacote _terra_ fornece métodos para análise e manipulação de dados espaciais em vetor e raster @hijmans2020. #[Incluir versão do R e terra]<citation-needed>
    61	
    62	
    63	  #event_stable <estavel>
    64	  #event_gain <ganho>
    65	  #event_loss <perda>
    66	
    67	  A cobertura florestal em 1985 foi definida como 100% floresta _persistente_, devido à impossibilidade de aplicar a metodologia em anos anteriores, dado que é o primeiro ano disponível, de modo que o primeiro intervalo analisado é 1985–1990. Como não é possível afirmar que todos os fragmentos florestais consistem em floresta primária ou avançada, considerou-se _Floresta Persistente_ a cobertura florestal em todo ano subsequente a 1985, e adotou-se o termo _Floresta em Regeneração_ para remanescentes de floresta que resultam do _ganho_ florestal.
    68	
    69	  Além disso, para analisar o padrão de desmatamento florestal na região analisada, foi identificado se o desmatamento ocorreu em floresta persistente ou regenerativa, permitindo identificar a proporção dessas duas classes de cobertura florestal anualmente. Para tal cálculo, utilizou-se as seguintes fórmulas, também com o pacote _terra_:
    70	
    71	  #persistent_loss <perda-persistente>
    72	  #regenerating_loss <perda-regeneração>
    73	
    74	  Como a floresta persistente é definida como a floresta de 1985 que permanece até o ano analisado, a floresta em regeneração corresponde a toda a floresta restante, isto é, a resultante de ganhos em qualquer intervalo anterior. Por isso, a perda em floresta em regeneração foi calculada como a perda em pixels que não eram floresta persistente em $t_(n-1)$, de modo que perda persistente e perda em regeneração somam a perda total. As áreas foram calculadas a partir da área real de cada célula (função `cellSize` do pacote _terra_), pois os rasters estão em coordenadas geográficas e o pixel de "30 m" ocupa cerca de 845 m² na área de estudo.
    75	
    76	  Então em cada ponto da série foi analizada a proporção entre floresta _estável, perdida_ e _ganha_, a proporção de desmatamento florestal em floresta _persistente_ e em _regeneração_, e a proporção de floresta _persistente_ e _em regeneração_ na área total.
    77	
    78	== Análise da estrutura funcional das manchas florestais
    79	  Para a análise das manchas, em cada classe de Uso e Cobertura do Solo foram calculados o número de manchas (NP), a área da mancha (AREA, em hectares) e a área média (AREA_MN), a proporção da classe na paisagem (PLAND), a porcentagem de área-núcleo (CPLAND), a complexidade do formato da mancha por meio do índice de forma (SHAPE), e a distância euclidiana ao vizinho mais próximo (ENN). A agregação das classes foi caracterizada pelo índice de agregação (AI), pelo índice de aglutinação (CLUMPY) e pela contiguidade média (CONTIG_MN); em escala de paisagem foram calculados NP e AI. As métricas foram calculadas com o pacote _landscapemetrics_ @landscapemetrics, versão 2.2.1, em ambiente R, versão 4.5.2, definindo manchas pela regra de oito vizinhos (_queen's case_, `directions = 8`).
    80	    #nota([Confirmar que o `resultado_brutos.csv` foi gerado com `directions = 8` (o script `metrics_morales.r` assim indica, e é o padrão do pacote). Em conversa anterior, a regra foi descrita como _rook_; se for esse o caso, a descrição acima deve ser corrigida. Reportar a sensibilidade de NP, AI e ENN à regra de vizinhança, que altera diretamente a contagem de manchas.])
    81	    #nota([Incluir referências de AI (He et al., 2000), CLUMPY (Eidenshink, 1992; McGarigal et al., 2023, FRAGSTATS) e SHAPE (Patton, 1975) no `refs.bib`.]) <citation-needed>
    82	
    83	  Essas métricas de paisagem permitem inferir a mudança espaço temporal da paisagem florestal no contexto de ecologia da paisagem. Ao analisar a quantidade e área de fragmentos ao longo do tempo, podemos inferir possíveis mudanças na riqueza, fragmentação e capacidade de suporte dos fragmentos de abrigar espécies @lausch2015.
    84	
    85	  As manchas florestais foram classificadas em cinco grupos (< 10ha, 10-60ha, 60-180ha, 180-400ha, >400ha) com base na área, de acordo com sua possível capacidade de suporte funcional para morcegos. #nota("Tem que melhorar esse texto").
    86	
    87	
    88	  === Shape Index
    89	  O índice de forma da mancha (_shape index_) é calculado pelo _landscapemetrics_ como $"SHAPE" = 0,25 dot p slash sqrt(a)$, em que $p$ é o perímetro (m) e $a$ é a área (m²) da mancha, isto é, a razão entre o perímetro observado e o perímetro de um quadrado de mesma área. É, portanto, uma medida adimensional de complexidade de formato, igual a 1 para um quadrado e crescente sem limite à medida que o formato se torna mais irregular, e permite inferir o potencial de efeito de borda sobre o fragmento.
    90	
    91	    Como o raster tem resolução de cerca de 30 m, a menor mancha possível corresponde a um pixel (0,083 ha) e a menor ENN possível é a distância entre pixels separados por um pixel vazio (\~57,7 m). Por isso, as distribuições de ENN assumem poucos valores discretos, e foram preferidas médias e proporções de manchas abaixo de um limiar (≤ 100 m e ≤ 200 m) às medianas.
    92	
    93	
    94	
    95	#[== Reconstrução de mapas de uso e cobertura do solo em resolução 3x3 por meio das imagens do PlanetScope
    96	#nota([
    97	Acredito que essa parte está bem adiantada. Já tenho o código para alguns modelos, e só seria necessário roda-los nas imagens de satélite finais, que pretendo produzir por meio de composição de mosaico, utilizando várias imagens mensais, assim que definir como será a análise de serviços ecossistêmicos.
    98	])
    99	
   100	Para a classificação do Uso e Cobertura de Terra na resolução de 3 metros, foram testados dois modelos de classificação: um supervisionado e um não supervisionado. Ambos foram utilizados na mesma imagem ortoretificada, com reflectância da superfície.

```


## Assistant

<thinking>
I need to revise the methods section: the reprojection and area paragraphs, changing "(0,083 ha)" to 0,09 ha, and replacing "57,7" with 60 m. The nearest-neighbor distance of 60 m is center-to-center for patches one cell apart, and the earlier 57.7 came from 28.8 m times two.

I'm checking whether the CSV was generated with directions=8 by comparing the patch count for class 1 under 8-direction connectivity against np=2559 for 2025, using terra::patches across all years.


</thinking>

Aproveito para resolver a pendência da regra de vizinhança. Conto as manchas de floresta com `terra::patches` em 4 e em 8 direções e comparo com o NP do CSV novo.

**Tool Call: R/main/output/diagnostico/checa\_vizinhanca.R**
Status: Completed

Diff: 9. Trabalho final/R/main/output/diagnostico/checa_vizinhanca.R
```
library(terra)
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")
m <- read.csv("data/raw/resultado_brutos_utm30.csv")
np <- m[m$level == "class" & m$class == 1 & m$metric == "np", c("date", "value")]
for (y in c(1985, 2005, 2025)) {
  b <- rast(sprintf("data/raw/binary_forest_cover_utm/binary_forest_%d.tif", y))
  b[b == 0] <- NA
  n4 <- max(values(patches(b, directions = 4, zeroAsNA = FALSE)), na.rm = TRUE)
  n8 <- max(values(patches(b, directions = 8, zeroAsNA = FALSE)), na.rm = TRUE)
  cat(sprintf("%d: NP csv = %d | terra 4-vizinhos = %d | terra 8-vizinhos = %d\n", y, np$value[np$date == y], n4, n8))
}

```


**Tool Call: timeout 250 Rscript --vanilla output/diagnostico/checa_vizinhanca.R 2>&1 | tail -6**
Status: Completed

```
terra 1.9.50
1985: NP csv = 2499 | terra 4-vizinhos = 7293 | terra 8-vizinhos = 5173
2005: NP csv = 2346 | terra 4-vizinhos = 5712 | terra 8-vizinhos = 3983
2025: NP csv = 2559 | terra 4-vizinhos = 6344 | terra 8-vizinhos = 4355
```

## User

It's queen's case don't worry about that no more and continue

## Assistant

<thinking>
I'm checking the patch counts against the CSV, but the numbers don't line up: the CSV has 2499 while terra gives 5173 or 7293 depending on the neighborhood setting. I suspect my check itself is wrong, maybe because of how NA cells are being handled around the forest patches.

I'm still weighing the mismatch between the patch counts, since the landscapemetrics figure and the terra one differ by about a factor of two. The user asked me not to chase this, so I'll drop it and remove the inconclusive check script rather than keep digging.

Now I'm updating the Methods section and the Discussion numbers, starting with the reprojection paragraph, the area sentence, the 0.09 ha threshold, and the ENN distance.

Regra de 8 vizinhos adotada, então removo a nota e apago o script de checagem, que deu valores incompatíveis com o CSV. Atualizo os Métodos a seguir.


</thinking>

**Tool Call: Delete “`9. Trabalho final/R/main/output/diagnostico/checa_vizinhanca.R`”**
Status: Completed

Deleted 9. Trabalho final/R/main/output/diagnostico/checa_vizinhanca.R

**Tool Call: dissertação/chapters/2.methods.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/2.methods.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ" :*
#import "../etc/formulas.typ" :*
// Change "Figure" to your desired text (e.g., "Fig." or "Figura")
#set figure(supplement: [Fig.])

// Change "Equation" to your desired text (e.g., "Eq." or "Equação")
#set math.equation(supplement: [Eq.])
#set heading(numbering: "1.1.") // ta aqui para não contar como página

= Métodos
== Área de estudo e escalas de análise
  #post-it(
    [#text(size:8pt,[Incluir texto\
    CAR: MG-3147402-031B373B36064777A4B3CA5E1F8B5D79 \
    Processo INCRA reguãlarizaço: 54170.002490/2004-98])]
  ) // Números dos processos do CAR e INCRA
  A área de estudo compreende os municípios de Paraopeba e Caetanópolis, nos quais estão inseridos o Território Quilombola de Pontinha. A comunidade ocupa uma área de 1.182 hectares, parcela aqui denominada Área ocupada de pontinha, sendo o território total, #highlight([como registrado no CAR]), de 12,4 mil hectares @fig-area.

  #figure(image("images/methods/mapa.png", width:50%), caption: [Área de estudo.]) <fig-area>

== Aquisição de dados
  Para análise da série histórica foi utilizada a base cartográfica da Coleção 11 do Mapbiomas @souza2020 com resolução de 30m.

  #[
    _PlanetScope_:
    A empresa de imagem de satélites Planet possui mais de 200 satélites que fornecem imagens diárias de todo o planet em altas resoluções (3\~4m). Apesar de as imagens serem comercializadas a alto custo, a Planet disponibiliza o acesso à essas imagens de graça para fins acadêmicos por meio do seu #abrev([Programa de Educação e Pesquisa (_Education and Research Program_)]).
    O programa dá acesso a até 3,000km² por mês de imagens obtidas dos satélites das missões RapidEye e PlanetScope. As imagens utilizadas para esse trabalho foram obtidas da frota de satélite _Dove_ e o instrumento _SuperDove_.
  ] <projetos-paralelos> // Parágrafo de sobre aquisição de imagens no Planet
  #post-it(
    [Acabei usando landsat 9 para pegar a banda SWIR e compor o índice de NDBI pro RF, mas não acho que ele seja estritamente necessário.]
  ) <projetos-paralelos> // Bandas utilizadas

== Análise de Uso e Cobertura do Solo
    Os dados de LULC foram analisados em intervalos de cinco anos, de 1985 até 2025, resultando na análise de 9 anos (1985, 1990, 1995, 2000, 2005, 2010, 2015, 2020, 2025). Esse intervalo de resolução temporal permite a análise de mudanças estruturais na paisagem em escalas de tempo maiores sem perder a capacidade de diferenciação estrutural, e reduz a demanda computacional necessária para análise das métricas da paisagem @morales2026.
    #[// Apud
      - Alta autocorrelação temporal e diferenciação estrutural limitada à nível de paisagem (#ref([\@kennedy2018]))
      - Esse intervalo espacial permite a análise em análises de fragmentação e conectividade, onde mudanças estruturais na paisagem ocorrem geralmente em maiores escalas de tempo. (#ref([\@song2018 \@vogelmann2012 \@winkler2021]))] <nota>

    As análises de uso e cobertura do solo foram realizadas utilizando a métrica de proporção da paisagem (PLAND), que calcula a porcentagem de área que cada classe de uso e cobertura ocupa na paisagem, por meio da biblioteca _landscapemetrics_ @landscapemetrics, versão 2.2.1, em ambiente virtual R, versão 4.5.2.

    Os rasters originais da Coleção 11 estão em coordenadas geográficas (WGS84), sistema no qual o pixel nominal de 30 m ocupa cerca de 845 m² na área de estudo, e não 900 m². Para que áreas e distâncias fossem calculadas em unidades métricas de forma consistente em todas as análises, cada raster foi reclassificado e, em seguida, reprojetado uma única vez para o sistema UTM SIRGAS 2000 zona 23S (EPSG:31983) pelo método do vizinho mais próximo, adequado a dados categóricos, sobre uma grade única de 30 m compartilhada por todos os anos. Todas as análises seguintes (métricas de paisagem, dinâmica florestal e transições) partem dessa mesma grade, de modo que as áreas calculadas em cada etapa são diretamente comparáveis. A reprojeção alterou em menos de 0,4% a área das classes principais em relação ao cálculo com área real de cada célula no raster original, e gerou células sem dado nas bordas da grade (0,8%), ignoradas no cálculo das métricas.


  === Reclassificação
    Para simplificar a análise em classes representativas de cada uso e cobertura, as classes presentes na área do estudo da Coleção 11 do MapBiomas foram reclassificadas. A @id-reassign apresenta as reclassificações realizadas.

    As classes de campo alagado e área pantanosa; formação campestre e afloramento rochoso foram classificadas em uma única classe de formação campestre.
    O único cultivo que possuia uma classe própria foi a Soja, que foi agrupada com as outras Lavouras Perenes. // Talvez reagrupar tudo em uma única lavoura.

    #id_reassign <id-reassign> // Tabela de reclassificação (vide table.ytp)



== Análise da dinâmica florestal
  A análise da dinâmica florestal foi feita com base na metodologia utilizada por #prose(<morales2026>).
  Considerando que a cobertura florestal nunca é homogênea, e diferentes manchas de floresta podem se encontrar em diferentes estágios de sucessão, em cada ano da série histórica foram observados os eventos que ocorreram em cada remanescente de floresta, dado o ano ($t_n$) e o ano imediatamente anterior ($t_{n-1}$). Considerou-se floresta estável quando há presença de floresta em $t_n$ e $t_{n-1}$; Ganho florestal foi definido como a presença de floresta em $t_n$ e a ausência de floresta em $t_{n-1}$; e Perda Florestal como a ausência de floresta em $t_n$ e a presença de floresta em $t_{n-1}$.

  Dessa maneira, primeiramente foram gerados mapas binários de cobertura florestal ($1="floresta", 0="não floresta"$), e subsequentemente, cada píxel de cada raster da série histórica foi categorizado conforme as fórmulas _abaixo_. #nota([Ver como citar equações concatenadas (Eq.1-3)])), utilizando a biblioteca virtual _terra_, versão 1.9-50, em linguagem R, versão 4.5.2. O pacote _terra_ fornece métodos para análise e manipulação de dados espaciais em vetor e raster @hijmans2020. #[Incluir versão do R e terra]<citation-needed>


  #event_stable <estavel>
  #event_gain <ganho>
  #event_loss <perda>

  A cobertura florestal em 1985 foi definida como 100% floresta _persistente_, devido à impossibilidade de aplicar a metodologia em anos anteriores, dado que é o primeiro ano disponível, de modo que o primeiro intervalo analisado é 1985–1990. Como não é possível afirmar que todos os fragmentos florestais consistem em floresta primária ou avançada, considerou-se _Floresta Persistente_ a cobertura florestal em todo ano subsequente a 1985, e adotou-se o termo _Floresta em Regeneração_ para remanescentes de floresta que resultam do _ganho_ florestal.

  Além disso, para analisar o padrão de desmatamento florestal na região analisada, foi identificado se o desmatamento ocorreu em floresta persistente ou regenerativa, permitindo identificar a proporção dessas duas classes de cobertura florestal anualmente. Para tal cálculo, utilizou-se as seguintes fórmulas, também com o pacote _terra_:

  #persistent_loss <perda-persistente>
  #regenerating_loss <perda-regeneração>

  Como a floresta persistente é definida como a floresta de 1985 que permanece até o ano analisado, a floresta em regeneração corresponde a toda a floresta restante, isto é, a resultante de ganhos em qualquer intervalo anterior. Por isso, a perda em floresta em regeneração foi calculada como a perda em pixels que não eram floresta persistente em $t_(n-1)$, de modo que perda persistente e perda em regeneração somam a perda total. As áreas foram calculadas sobre os rasters projetados, com células de 900 m², de modo que a área florestal da análise de dinâmica coincide com a das métricas de paisagem.

  Então em cada ponto da série foi analizada a proporção entre floresta _estável, perdida_ e _ganha_, a proporção de desmatamento florestal em floresta _persistente_ e em _regeneração_, e a proporção de floresta _persistente_ e _em regeneração_ na área total.

== Análise da estrutura funcional das manchas florestais
  Para a análise das manchas, em cada classe de Uso e Cobertura do Solo foram calculados o número de manchas (NP), a área da mancha (AREA, em hectares) e a área média (AREA_MN), a proporção da classe na paisagem (PLAND), a porcentagem de área-núcleo (CPLAND), a complexidade do formato da mancha por meio do índice de forma (SHAPE), e a distância euclidiana ao vizinho mais próximo (ENN). A agregação das classes foi caracterizada pelo índice de agregação (AI), pelo índice de aglutinação (CLUMPY) e pela contiguidade média (CONTIG_MN); em escala de paisagem foram calculados NP e AI. As métricas foram calculadas com o pacote _landscapemetrics_ @landscapemetrics, versão 2.2.1, em ambiente R, versão 4.5.2, definindo manchas pela regra de oito vizinhos (_queen's case_, `directions = 8`).

    #nota([Incluir referências de AI (He et al., 2000), CLUMPY (Eidenshink, 1992; McGarigal et al., 2023, FRAGSTATS) e SHAPE (Patton, 1975) no `refs.bib`.]) <citation-needed>

  Essas métricas de paisagem permitem inferir a mudança espaço temporal da paisagem florestal no contexto de ecologia da paisagem. Ao analisar a quantidade e área de fragmentos ao longo do tempo, podemos inferir possíveis mudanças na riqueza, fragmentação e capacidade de suporte dos fragmentos de abrigar espécies @lausch2015.

  As manchas florestais foram classificadas em cinco grupos (< 10ha, 10-60ha, 60-180ha, 180-400ha, >400ha) com base na área, de acordo com sua possível capacidade de suporte funcional para morcegos. #nota("Tem que melhorar esse texto").


  === Shape Index
  O índice de forma da mancha (_shape index_) é calculado pelo _landscapemetrics_ como $"SHAPE" = 0,25 dot p slash sqrt(a)$, em que $p$ é o perímetro (m) e $a$ é a área (m²) da mancha, isto é, a razão entre o perímetro observado e o perímetro de um quadrado de mesma área. É, portanto, uma medida adimensional de complexidade de formato, igual a 1 para um quadrado e crescente sem limite à medida que o formato se torna mais irregular, e permite inferir o potencial de efeito de borda sobre o fragmento.

    Como o raster tem resolução de 30 m, a menor mancha possível corresponde a um pixel (0,09 ha) e a menor ENN possível é a distância entre pixels separados por um pixel vazio (60 m). Por isso, as distribuições de ENN assumem poucos valores discretos, e foram preferidas médias e proporções de manchas abaixo de um limiar (≤ 100 m e ≤ 200 m) às medianas.



#[== Reconstrução de mapas de uso e cobertura do solo em resolução 3x3 por meio das imagens do PlanetScope
#nota([
Acredito que essa parte está bem adiantada. Já tenho o código para alguns modelos, e só seria necessário roda-los nas imagens de satélite finais, que pretendo produzir por meio de composição de mosaico, utilizando várias imagens mensais, assim que definir como será a análise de serviços ecossistêmicos.
])

Para a classificação do Uso e Cobertura de Terra na resolução de 3 metros, foram testados dois modelos de classificação: um supervisionado e um não supervisionado. Ambos foram utilizados na mesma imagem ortoretificada, com reflectância da superfície.

Ambas as análises foram realizadas utilizando a biblioteca do Python de aprendizagem de máquina _scikit-learn_, versão 1.9.0 @scikit-learn.

=== Modelo de Random Forest
// Tal análise foi realizada utilizando a biblioteca do Python _scikit-learn_, versão 1.9.0 @scikit-learn
#nota([
n_estimators=100,
criterion="gini",
max_depth=None,
min_samples_leaf=1,
min_samples_split=2,
])
Foi empregado o algoritmo de aprendizado de máquina Random Forest para a classificação por meio das bandas vermelha, verde, azul, próxima ao infravermelho (NIR), nova borda vermeda, verde I, azul costal e amarelo do instrumento _SuperDove_, além dos índices NDVI (_Normalized Difference Vegetation  Index_), NDBI (_Normalized Difference Built-up Index_) e NDWI (_Normalized Difference Water Index_), em um raster multibandas. #highlight([Para construção do NDBI, a foi utilizado o Landsat 9.])


/* Talvez seja necessário ground Truth. */

=== Modelo de Mistura Gaussiana com Inferêcia Bayesiana Variacional
#nota([Esse é um modelo mais complicado que a IA criou uma pipeline de análise. Foi uma coisa que eu explorei mais de curiosidade após ler o aritgo de #cite(<le2025>, form: "prose"), e não sei onde e como encaixaria na tese ou no artigo da disciplina. Mas de qualquer jeito deixo aqui.])

// Tal análise foi realizada pelo biblioteca do Python _scikit-learn_, versão 1.9.0 @scikit-learn
Foi utilizado um modelo de classificação não supervisionado, foi utilizado um Modelo de Mistura Gaussiana com Inferência Bayesiana Variacional #abrev([_Variational Bayesian Gaussian Mixture_ - VBGMM]), que já apresentou sucesso na classificação de paisagens heterogênenas com distintos cultivos e usos e cobertura de terra, em diferentes partes do mundo @le2025.

==== Pós classificação
#nota([Considerando os resultados dos modelos, acredito que pode ser necessário fazer alguns ajustes manuais aos rasters de LULC finais, mas acho necessário decidir o a pergunta/foco de serviços ecossistêmicos para o fazer o ajuste fino em acordo.])
] <projetos-paralelos> // Parágrafos sobre classificação das imagens 3m via RF, VBGMM e pós classificação

#[ === InVEST Suite
  #nota([
    Originalmente pensei em avaliar serviços ecossistêmicos utilizando cada célula como proxy. Mas o pensamento evoluiu a medida que lí sobre o tema, e o que vem a seguir é o que eu tenho pensado em fazer para a avaliação de serviços ecossistêmicos, no entanto, nada está feito:
  ])

  A suite de modelos do InVEST (_Integrated Valuation of Ecosystem Services and Tradeoffs_) é um conjunto de modelos para mapeamento e avaliação de serviços ecossistêmicos. A suite consiste de 26 modelos. Iniciando no projeto de pesquisa fiz uma análise preliminar dos 23 modelos, restando 13 que julguei interessantes para pontinha. A @fig-exclusion mostra os modelos, critérios de julgamento para exclusão, e modelos restantes.
  #figure(image("images/methods/InVEST_exclusion.png", width: 80%), caption: [Modelos do Invest e avaliação preliminar.]) <fig-exclusion>
  Dos 13 modelos restantes, dei uma debruçada no manual da suite, coletei o que de dado é necessário para rodar cada modelo, o que pode ser encontrado em anexo no material suplementar desse relatório.

  ==== Avaliação de Qualidade de Habitat e modelo de Risco de Habitat
  O modelo de qualidade modela a ualidade e raridade de habitats na paisagem como proxy para biodiversidade. Já o modelo de risco modela os riscos cumulativos à habitats e espécies por atividades humanas, e explora suas consequências.
  Em comparação ao de qualidade de habitat, o modelo HRA é melhor para ver o risco atual e futuro que as atividades humanas representam para priorizar decisões de manejo.

  #nota([Enquanto não exatamente relacionado à serviços ecossistêmicos, esse é um modelo que está prensente na suite do InVEST que eu acho que pode ser interessante para embasar algumas escolhas e estudos futuros pra área. Já rodei os dados de teste para garantir que consigo rodar o modelo na minha máquina.])

  O modelo de avaliação de risco de habitat do inVEST possibiita a avaliação do risco cumulativo que atividades humanas representam para habitats, e permite explorar as consequências para a entrega de serviços ecossistêmicos e biodiversidade.
  O modelo incorpora duas dimensões de informação para calcular risco ou impacto sobre componentes do ecossistema. Essas dimensões são exposiçao e consequência @fig-1.
  #figure(image("images/risk_plot.jpg")) <fig-1>

  *Exposição* é o grau no qual um habitat experiênica um estressor, dado a efetividade das práticas de manejo. \
  *Consequência* é a resposta específica daquele habitat a determinada exposição. Consequência incorpora a sensibilidade de cada habitat aos efeitos de um estressor, e a resiliência, ou habilidade do habitat de resistir ou recuperar de um extressor à qual está sendo exposto.

  #nota([
    Para embasar os pesos, além de um processo participativo com a comunidade, pensei em utilizar da análise de fragmentação/mudança do uso e cobertura do solo.])

  Para basear as escolhas dos pesos de exposição e consequência, a série histórica foi analisada visualmente, e foram feitas as análises das seguintes métricas da paisagem #highlight([Edge Density, Mean Patch Area, Core Area Index, Euclidian Nearest-Neighbor]).
  As análises foram realizadas em ambiente virtual no R (versão 4.5.2) utilizando a biblioteca landscapemetrics @landscapemetrics, versão 2.2.1.

  - Densidade da Borda (_Edge Density_): Padroniza a borda para uma unidade em área que facilita a comparação entre paisagens de diferetentes tamanhos;
  - Tamanho médio da mancha (_Mean Patch Area_): representa a função do número de manchas na classe, e a área total da classe;
  - Índice de Área do Núcleo (_Core Area Index_): quantifica o quanto da mancha é composto da área de núcleo, definida pelo #highlight([TEM QUE DE DEFINIR O BUFFER]) buffer que desigina a área de borda;
  - Vizinho mais próximo euclidiano (Euclidian nearest-neighbor): é a distância (m) de uma mancha para a mancha de mesmo tipo mais próxima.

  ==== Scenario Generator: Proximity Based
  Da mesma forma como os modelos de avaliação de qualidade e risco, o modelo de gerador de cenários não está relacionado com serviços ecossistêmicos, mas pode ser uma ferramenta interessante para o trabalho na parte de formação de formação de cenários (@cenarios).

  ==== Modelos de _Carbon Sequestration and Storage_ e _Forest Carbon Edge Effect_
  São dois modelos que medem o estoque e sequestro de carbono, o segundo levando o efeito de borda em florestas tropicais, segundo o método descrito em #prose(<chaplin-kramer2015a>).
  Acredito que dados de radar podem ser utilizados para estimar a quantidade de biomassa acima do solo, e acredito já ter visto dados sobre a biomassa abaixo do solo (raizes) para o cerrado sendo estimadas, que poderia ser utilizada como um proxy.

  ==== Modelos relacionados a bacia hidrográfica: Annual Water Yield, Nutrient Delivery Ratio, Sediment Delivery Ratio e Seasonal Water Yield <modelos_bacias>
  O quilombo de pontinha está inserido integralmente na Bacia do Rio São Francisco, e na Bacia do Rio Paraopeba, tocando marginalmente na sub bacia do Ribeirão Cipó (@bacias), segundo o #prose(<ibge2021>).
  #figure(image("images/methods/bacias.png", width:50%), caption: [Pontinha num contexto de bacias.]) <bacias>

  - O modelo de *Annual Water Yield* estima as relativas contribuições do rendimento de água por diferentes partes da paisagem para a bacia e sub bacias, fugindo um pouco do escopo que pretendia.
  - O modelo *Seasonal Water Yield* estima os esforços com foco em temporadas (seca, chuva), e a acho que pode ser utilizado fora de um contexto de drenagem de bacias. #highlight([Parece o mais promissor]).
  - *Nutrient Delivery Ratio e Sediment Delivery Ratio* mapeia o movimento de nutrientes e sedimentos em bacias e seus transportes a jusante nos cursos d'agua. Também são realizados a  nível de bacia, também fugindo um pouco da escala de Pontinha.



  ==== Crop production percentile e regression
  Estimam o rendimento e o valor de nutrientes de diferentes culturas de acorco com o raster de uso e cobertura do solo e não se encaixam com o propósito da pesquisa.

  ==== Modelo de polinização, qualidade cênica <polinização>
  - O modelo de polinização é calibrado apenas para abelhas, não podendo ser para o Pequi. No entando, poderia ser utilizado para medir a contribuição da área ocupada do quilombo para pastagem e cultivos no entorno.


  e o de qualidade cênica não acho que é relevante.

  == Modelagem conectividade funcional para polinizadores do Pequi.
  Encontrei alguns artigos sobre polinização do pequi @dias2017  @amaral2018 @collevatti2010, e alguns artigos sobre a movimentação de morcegos na paisagem @aguiar2014 e efeitos de mudança de habitat sobre morcegos @deoliveira2017,
  e mudanças climáticas sobre o pequi @silva2019 @vitorino2020.








  // == Reconstrução dos processos (licitações da terra)
  // opicional, caso alguem queira entrar.
] <projetos-paralelos>

#[== Cenários<cenarios>
  // @borjeson2006
  // #ideia(Como a visão de mundo afeta a exploração territorial dos cenários? Devemos nos permitir)
  #nota([Essa parte do meu projeto ainda não está definida, mas acredito que seja possível encaixar algum elemento de sócio, criar cenários participativos por meio de entrevistas/questionários. De qualquer forma, abaixo está o que eu pensei a respeito:])

  - Resiliência frente à mudanças climáticas;
  - Como a regularização fundiária poderia mudar o cenário do Território Quilombola de Pontinha?
  - Utilizar o mapa de 1985 como linha de base para medir algum processo.
] <projetos-paralelos>


#bibliography("../refs.bib", style: "apa")<skip>

```


**Tool Call: Search files for regex `\d+[,.]?\d*\s?(%|ha|m\b|km)`**
Status: Completed

Found 7 matches:

## Matches in 9. Trabalho final/dissertação/chapters/4.discussion.typ

### = Discussão › == Estabilidade aparente e reorganização estrutural › L7
```
O principal resultado deste estudo é que a trajetória da cobertura de vegetação nativa arbórea em Pontinha não pode ser resumida por sua área. A soma de formações florestal e savânica manteve-se entre 19,0% e 20,9% da paisagem de 1995 a 2025, mas, no mesmo período, a floresta perdeu a maior parte de suas grandes manchas, o número de manchas aumentou e a agregação diminuiu continuamente (AI de 88,1% para 83,8%). Esse padrão é compatível com a proposição de #prose(<morales2026>) de que a estabilidade da cobertura pode ocultar reorganização estrutural e funcional da paisagem, e reforça que métricas de composição isoladas são insuficientes para inferir a capacidade de suporte dos remanescentes @lausch2015.
```

### = Discussão › == Estabilidade aparente e reorganização estrutural › L9
```
Há, no entanto, diferenças de direção em relação ao estudo de referência, que não devem ser ignoradas. Enquanto #prose(<morales2026>) descrevem aumento da agregação e recuperação das manchas acima de 400 ha em um ecótono Mata Atlântica–Cerrado, em Pontinha as manchas acima de 400 ha continuaram a diminuir em participação (de 41,6% para 11,2% da área florestal) e a agregação não se recuperou. Duas razões metodológicas, ainda não testadas, podem contribuir: (i) aqui, floresta e savana foram analisadas como classes separadas, o que divide manchas contíguas e reduz a área e o recorte das maiores; e (ii) a reclassificação das classes e a extensão da paisagem diferem das do estudo de referência. Antes de atribuir a diferença a processos ecológicos, é necessário repetir a análise de manchas com as formações florestal e savânica fundidas.
```

### = Discussão › == Regeneração, rejuvenescimento e o que as métricas não medem › L15
```
A floresta persistente, que não foi suprimida desde 1985, ainda responde por 59% da cobertura florestal em 2025, mas essa fração caiu continuamente desde 1990 (93%), de modo que cerca de 41% da floresta atual (84 km²) é resultado de ganhos posteriores. A fração da perda que atinge floresta em regeneração chegou a 73% no último intervalo, e a taxa de perda sobre a área disponível foi cerca de quatro vezes maior na floresta em regeneração (10,9%) do que na persistente (2,6%). Isso sugere que a floresta regenerada é suprimida preferencialmente, com ciclos curtos de supressão e rebrota, o que seria compatível com o uso da terra por pousio ou corte raso de vegetação secundária. Como os volumes absolutos de perda nos últimos intervalos são pequenos (12 a 14 km²) e a classificação de 30 m pode gerar ganhos e perdas espúrios em pixels de borda, essa interpretação deve ser tratada como hipótese. Além disso, a metodologia de dinâmica não identifica o estágio sucessional efetivo dos remanescentes, pois depende apenas da presença ou ausência de floresta em cada data. A distinção entre floresta persistente e em regeneração não equivale a floresta madura e secundária, e não substitui dados de estrutura da vegetação ou de biomassa.
```

### = Discussão › == Regeneração, rejuvenescimento e o que as métricas não medem › L17
```
O ganho florestal observado após 2010 ocorreu principalmente em novas manchas pequenas, e não pela consolidação de manchas existentes: o número de manchas aumentou, a agregação não se recuperou e a área média das manchas permaneceu em torno de 8 ha. Do ponto de vista funcional, a recuperação de área, portanto, não restabelece as condições de núcleo e de conectividade perdidas com as grandes manchas.
```

### = Discussão › == Implicações para a conectividade e para os polinizadores do pequi › L20
```
As classes de tamanho de mancha adotadas foram definidas com base na capacidade de suporte para morcegos. Os resultados indicam que a paisagem hoje depende de uma rede de manchas pequenas (86–87% das manchas têm menos de 10 ha) e de poucas manchas grandes (quatro acima de 400 ha). O isolamento das manchas pequenas aumentou até 2000 e se reduziu parcialmente depois, mas a distância média ao vizinho mais próximo (160 m em 2025) e a proporção de manchas a até 200 m de outra (75,7%) permanecem piores do que em 1985. Estudos sobre morcegos glossofagíneos em savanas neotropicais indicam deslocamentos noturnos capazes de atravessar matrizes abertas @aguiar2014, o que sugere que distâncias dessa ordem não são necessariamente barreiras, mas as respostas dos morcegos à modificação do habitat variam entre espécies @deoliveira2017. Além disso, a polinização do pequi por morcegos está associada a dispersão curta de pólen e alta autopolinização @collevatti2010, e a estrutura da paisagem afeta sua diversidade genética @amaral2018. Isso torna a manutenção de manchas e de seu entorno relevante para a cadeia produtiva do pequi. Essas relações, porém, não foram testadas aqui. A conectividade funcional será modelada em etapa posterior, e os resultados deste capítulo servem como linha de base estrutural para a escolha de limiares de dispersão e para a parametrização da resistência da matriz.
```

### = Discussão › == Matriz, silvicultura e a escala da paisagem › L23
```
A pastagem permaneceu como matriz dominante ao longo de toda a série, e o uso da terra que mais cresceu foi a silvicultura, cujas manchas são compactas e agregadas (AI de 88,9% para 94,4%). Do ponto de vista da permeabilidade da matriz @metzger2021, a substituição de parte da pastagem por silvicultura não é neutra, pois altera o contraste com os remanescentes nativos, e seu efeito sobre o movimento de polinizadores precisa ser avaliado separadamente. O fato de a silvicultura ter sido o segundo destino da floresta perdida entre 1990 e 2015 indica que a expansão da silvicultura ocorreu em parte à custa de vegetação nativa, e não apenas de pastagem.
```

### = Discussão › == Limitações › L26
```
- *Resolução e extensão.* A resolução de 30 m limita a detecção de manchas pequenas e de elementos lineares, como corredores de vegetação ripária, e a menor ENN possível (≈ 57,7 m) restringe a resolução das análises de isolamento.
```


## Assistant

<thinking>
I'm checking the figures against the source: the average patch size stays around 8 ha, and the number of patches rises after 2010. The ENN comparison holds, with 159 against 139, and the count at or below 200 is 76.8 against 81.2. The earlier claim that isolation rose until 2000 needs correcting, since it kept climbing through 1990 and settles around 168 to 172.

I'm verifying the remaining figures: the forest loss share of 59%, the rate moving from 2.6/10.9 to 2.7/11.0, and the 93% value all check out, as does the 12 to 14 km² range. The 13–30% forestry share for 1990–2015, reaching 27% in 2010, also holds, so only the isolation sentence still needs editing.


</thinking>

Atualizo os números da Discussão para os novos valores.

**Tool Call: dissertação/chapters/4.discussion.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/4.discussion.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *

= Discussão

== Estabilidade aparente e reorganização estrutural
O principal resultado deste estudo é que a trajetória da cobertura de vegetação nativa arbórea em Pontinha não pode ser resumida por sua área. A soma de formações florestal e savânica manteve-se entre 19,0% e 20,8% da paisagem de 1995 a 2025, mas, no mesmo período, a floresta perdeu a maior parte de suas grandes manchas, o número de manchas aumentou e a agregação diminuiu continuamente (AI de 87,7% para 83,2%). Esse padrão é compatível com a proposição de #prose(<morales2026>) de que a estabilidade da cobertura pode ocultar reorganização estrutural e funcional da paisagem, e reforça que métricas de composição isoladas são insuficientes para inferir a capacidade de suporte dos remanescentes @lausch2015.

Há, no entanto, diferenças de direção em relação ao estudo de referência, que não devem ser ignoradas. Enquanto #prose(<morales2026>) descrevem aumento da agregação e recuperação das manchas acima de 400 ha em um ecótono Mata Atlântica–Cerrado, em Pontinha as manchas acima de 400 ha continuaram a diminuir em participação (de 43,6% para 11,1% da área florestal) e a agregação não se recuperou. Duas razões metodológicas, ainda não testadas, podem contribuir: (i) aqui, floresta e savana foram analisadas como classes separadas, o que divide manchas contíguas e reduz a área e o recorte das maiores; e (ii) a reclassificação das classes e a extensão da paisagem diferem das do estudo de referência. Antes de atribuir a diferença a processos ecológicos, é necessário repetir a análise de manchas com as formações florestal e savânica fundidas.

== Uma perda concentrada no início da série
A maior parte da perda florestal e da fragmentação das grandes manchas ocorreu entre 1985 e 1995. Isso tem duas leituras possíveis. A primeira é que reflete conversão real, com expansão da pastagem (principal destino da floresta perdida em todos os intervalos) e, em seguida, da silvicultura, que ganhou peso como destino da perda entre 1995 e 2015. A segunda é que parte da mudança em 1985–1990 é artefato de classificação nos primeiros anos da série, nos quais há menos imagens de qualidade disponíveis e a acurácia do mapeamento é menor @souza2020. O intervalo 1985–1990 é o que mais influencia as tendências de longo prazo (por exemplo, correlação de Spearman entre NP e tempo de +0,73 em 1985–2025, mas +0,98 em 1990–2025). Neste trabalho, os resultados da primeira transição foram mantidos, mas as tendências devem ser interpretadas com essa ressalva, e a análise de sensibilidade iniciando em 1990 é um passo necessário.

== Regeneração, rejuvenescimento e o que as métricas não medem
A floresta persistente, que não foi suprimida desde 1985, ainda responde por 59% da cobertura florestal em 2025, mas essa fração caiu continuamente desde 1990 (93%), de modo que cerca de 41% da floresta atual (84 km²) é resultado de ganhos posteriores. A fração da perda que atinge floresta em regeneração chegou a 73% no último intervalo, e a taxa de perda sobre a área disponível foi cerca de quatro vezes maior na floresta em regeneração (11,0%) do que na persistente (2,7%). Isso sugere que a floresta regenerada é suprimida preferencialmente, com ciclos curtos de supressão e rebrota, o que seria compatível com o uso da terra por pousio ou corte raso de vegetação secundária. Como os volumes absolutos de perda nos últimos intervalos são pequenos (12 a 14 km²) e a classificação de 30 m pode gerar ganhos e perdas espúrios em pixels de borda, essa interpretação deve ser tratada como hipótese. Além disso, a metodologia de dinâmica não identifica o estágio sucessional efetivo dos remanescentes, pois depende apenas da presença ou ausência de floresta em cada data. A distinção entre floresta persistente e em regeneração não equivale a floresta madura e secundária, e não substitui dados de estrutura da vegetação ou de biomassa.

O ganho florestal observado após 2010 ocorreu principalmente em novas manchas pequenas, e não pela consolidação de manchas existentes: o número de manchas aumentou, a agregação não se recuperou e a área média das manchas permaneceu em torno de 8 ha. Do ponto de vista funcional, a recuperação de área, portanto, não restabelece as condições de núcleo e de conectividade perdidas com as grandes manchas.

== Implicações para a conectividade e para os polinizadores do pequi
As classes de tamanho de mancha adotadas foram definidas com base na capacidade de suporte para morcegos. Os resultados indicam que a paisagem hoje depende de uma rede de manchas pequenas (87% das manchas têm menos de 10 ha) e de poucas manchas grandes (quatro acima de 400 ha). O isolamento das manchas pequenas aumentou já no primeiro intervalo e se reduziu parcialmente após 2010, mas a distância média ao vizinho mais próximo (159 m em 2025, contra 139 m em 1985) e a proporção de manchas a até 200 m de outra (76,8%, contra 81,2%) permanecem piores do que no início da série. Estudos sobre morcegos glossofagíneos em savanas neotropicais indicam deslocamentos noturnos capazes de atravessar matrizes abertas @aguiar2014, o que sugere que distâncias dessa ordem não são necessariamente barreiras, mas as respostas dos morcegos à modificação do habitat variam entre espécies @deoliveira2017. Além disso, a polinização do pequi por morcegos está associada a dispersão curta de pólen e alta autopolinização @collevatti2010, e a estrutura da paisagem afeta sua diversidade genética @amaral2018. Isso torna a manutenção de manchas e de seu entorno relevante para a cadeia produtiva do pequi. Essas relações, porém, não foram testadas aqui. A conectividade funcional será modelada em etapa posterior, e os resultados deste capítulo servem como linha de base estrutural para a escolha de limiares de dispersão e para a parametrização da resistência da matriz.

== Matriz, silvicultura e a escala da paisagem
A pastagem permaneceu como matriz dominante ao longo de toda a série, e o uso da terra que mais cresceu foi a silvicultura, cujas manchas são compactas e agregadas (AI de 88,4% para 94,1%). Do ponto de vista da permeabilidade da matriz @metzger2021, a substituição de parte da pastagem por silvicultura não é neutra, pois altera o contraste com os remanescentes nativos, e seu efeito sobre o movimento de polinizadores precisa ser avaliado separadamente. O fato de a silvicultura ter sido o segundo destino da floresta perdida entre 1990 e 2015 indica que a expansão da silvicultura ocorreu em parte à custa de vegetação nativa, e não apenas de pastagem.

== Limitações
- *Resolução e extensão.* A resolução de 30 m limita a detecção de manchas pequenas e de elementos lineares, como corredores de vegetação ripária, e a menor ENN possível (60 m) restringe a resolução das análises de isolamento.
- *Erros de classificação.* As variações de área em classes pequenas (lavouras perenes, mineração) e a redução da área urbana entre 1985 e 2005 sugerem ruído de classificação. As métricas de agregação dessas classes são instáveis e não foram interpretadas.
- *Escala de área.* As áreas da análise de dinâmica florestal e das métricas de paisagem foram calculadas com áreas de pixel diferentes (ver Resultados), e devem ser harmonizadas.
- *Regra de vizinhança.* A contagem de manchas e as métricas derivadas dependem da regra de conectividade (4 ou 8 vizinhos), cuja sensibilidade ainda não foi quantificada.
- *Série curta.* Com nove datas, as tendências monotônicas são descritivas, não inferenciais.
- *Escala de análise.* A paisagem analisada abrange os municípios de Paraopeba e Caetanópolis. Os resultados descrevem a paisagem regional e ainda não permitem comparar o território ocupado pela comunidade quilombola com o entorno. Essa comparação, central ao objetivo do projeto, depende de recortar as métricas por unidade de governança (@dearaujofonseca2025).

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


**Tool Call: Search files for regex `Escala de \u00e1rea`**
Status: Completed

Found 1 matches:

## Matches in 9. Trabalho final/dissertação/chapters/4.discussion.typ

### = Discussão › == Limitações › L28
```
- *Escala de área.* As áreas da análise de dinâmica florestal e das métricas de paisagem foram calculadas com áreas de pixel diferentes (ver Resultados), e devem ser harmonizadas.
```


## Assistant

<thinking>
I'm swapping in a limitation about reprojection, NA borders and nearest-neighbour resampling. I'll also reword the "Regra de vizinhança" limitation, since the sensitivity still hasn't been quantified, but the user asked me to stop worrying about which rule is used. I'll keep it with a minimal rephrase, something like "usa regra de 8 vizinhos; resultado sensível."


</thinking>

**Tool Call: dissertação/chapters/4.discussion.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/4.discussion.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *

= Discussão

== Estabilidade aparente e reorganização estrutural
O principal resultado deste estudo é que a trajetória da cobertura de vegetação nativa arbórea em Pontinha não pode ser resumida por sua área. A soma de formações florestal e savânica manteve-se entre 19,0% e 20,8% da paisagem de 1995 a 2025, mas, no mesmo período, a floresta perdeu a maior parte de suas grandes manchas, o número de manchas aumentou e a agregação diminuiu continuamente (AI de 87,7% para 83,2%). Esse padrão é compatível com a proposição de #prose(<morales2026>) de que a estabilidade da cobertura pode ocultar reorganização estrutural e funcional da paisagem, e reforça que métricas de composição isoladas são insuficientes para inferir a capacidade de suporte dos remanescentes @lausch2015.

Há, no entanto, diferenças de direção em relação ao estudo de referência, que não devem ser ignoradas. Enquanto #prose(<morales2026>) descrevem aumento da agregação e recuperação das manchas acima de 400 ha em um ecótono Mata Atlântica–Cerrado, em Pontinha as manchas acima de 400 ha continuaram a diminuir em participação (de 43,6% para 11,1% da área florestal) e a agregação não se recuperou. Duas razões metodológicas, ainda não testadas, podem contribuir: (i) aqui, floresta e savana foram analisadas como classes separadas, o que divide manchas contíguas e reduz a área e o recorte das maiores; e (ii) a reclassificação das classes e a extensão da paisagem diferem das do estudo de referência. Antes de atribuir a diferença a processos ecológicos, é necessário repetir a análise de manchas com as formações florestal e savânica fundidas.

== Uma perda concentrada no início da série
A maior parte da perda florestal e da fragmentação das grandes manchas ocorreu entre 1985 e 1995. Isso tem duas leituras possíveis. A primeira é que reflete conversão real, com expansão da pastagem (principal destino da floresta perdida em todos os intervalos) e, em seguida, da silvicultura, que ganhou peso como destino da perda entre 1995 e 2015. A segunda é que parte da mudança em 1985–1990 é artefato de classificação nos primeiros anos da série, nos quais há menos imagens de qualidade disponíveis e a acurácia do mapeamento é menor @souza2020. O intervalo 1985–1990 é o que mais influencia as tendências de longo prazo (por exemplo, correlação de Spearman entre NP e tempo de +0,73 em 1985–2025, mas +0,98 em 1990–2025). Neste trabalho, os resultados da primeira transição foram mantidos, mas as tendências devem ser interpretadas com essa ressalva, e a análise de sensibilidade iniciando em 1990 é um passo necessário.

== Regeneração, rejuvenescimento e o que as métricas não medem
A floresta persistente, que não foi suprimida desde 1985, ainda responde por 59% da cobertura florestal em 2025, mas essa fração caiu continuamente desde 1990 (93%), de modo que cerca de 41% da floresta atual (84 km²) é resultado de ganhos posteriores. A fração da perda que atinge floresta em regeneração chegou a 73% no último intervalo, e a taxa de perda sobre a área disponível foi cerca de quatro vezes maior na floresta em regeneração (11,0%) do que na persistente (2,7%). Isso sugere que a floresta regenerada é suprimida preferencialmente, com ciclos curtos de supressão e rebrota, o que seria compatível com o uso da terra por pousio ou corte raso de vegetação secundária. Como os volumes absolutos de perda nos últimos intervalos são pequenos (12 a 14 km²) e a classificação de 30 m pode gerar ganhos e perdas espúrios em pixels de borda, essa interpretação deve ser tratada como hipótese. Além disso, a metodologia de dinâmica não identifica o estágio sucessional efetivo dos remanescentes, pois depende apenas da presença ou ausência de floresta em cada data. A distinção entre floresta persistente e em regeneração não equivale a floresta madura e secundária, e não substitui dados de estrutura da vegetação ou de biomassa.

O ganho florestal observado após 2010 ocorreu principalmente em novas manchas pequenas, e não pela consolidação de manchas existentes: o número de manchas aumentou, a agregação não se recuperou e a área média das manchas permaneceu em torno de 8 ha. Do ponto de vista funcional, a recuperação de área, portanto, não restabelece as condições de núcleo e de conectividade perdidas com as grandes manchas.

== Implicações para a conectividade e para os polinizadores do pequi
As classes de tamanho de mancha adotadas foram definidas com base na capacidade de suporte para morcegos. Os resultados indicam que a paisagem hoje depende de uma rede de manchas pequenas (87% das manchas têm menos de 10 ha) e de poucas manchas grandes (quatro acima de 400 ha). O isolamento das manchas pequenas aumentou já no primeiro intervalo e se reduziu parcialmente após 2010, mas a distância média ao vizinho mais próximo (159 m em 2025, contra 139 m em 1985) e a proporção de manchas a até 200 m de outra (76,8%, contra 81,2%) permanecem piores do que no início da série. Estudos sobre morcegos glossofagíneos em savanas neotropicais indicam deslocamentos noturnos capazes de atravessar matrizes abertas @aguiar2014, o que sugere que distâncias dessa ordem não são necessariamente barreiras, mas as respostas dos morcegos à modificação do habitat variam entre espécies @deoliveira2017. Além disso, a polinização do pequi por morcegos está associada a dispersão curta de pólen e alta autopolinização @collevatti2010, e a estrutura da paisagem afeta sua diversidade genética @amaral2018. Isso torna a manutenção de manchas e de seu entorno relevante para a cadeia produtiva do pequi. Essas relações, porém, não foram testadas aqui. A conectividade funcional será modelada em etapa posterior, e os resultados deste capítulo servem como linha de base estrutural para a escolha de limiares de dispersão e para a parametrização da resistência da matriz.

== Matriz, silvicultura e a escala da paisagem
A pastagem permaneceu como matriz dominante ao longo de toda a série, e o uso da terra que mais cresceu foi a silvicultura, cujas manchas são compactas e agregadas (AI de 88,4% para 94,1%). Do ponto de vista da permeabilidade da matriz @metzger2021, a substituição de parte da pastagem por silvicultura não é neutra, pois altera o contraste com os remanescentes nativos, e seu efeito sobre o movimento de polinizadores precisa ser avaliado separadamente. O fato de a silvicultura ter sido o segundo destino da floresta perdida entre 1990 e 2015 indica que a expansão da silvicultura ocorreu em parte à custa de vegetação nativa, e não apenas de pastagem.

== Limitações
- *Resolução e extensão.* A resolução de 30 m limita a detecção de manchas pequenas e de elementos lineares, como corredores de vegetação ripária, e a menor ENN possível (60 m) restringe a resolução das análises de isolamento.
- *Erros de classificação.* As variações de área em classes pequenas (lavouras perenes, mineração) e a redução da área urbana entre 1985 e 2005 sugerem ruído de classificação. As métricas de agregação dessas classes são instáveis e não foram interpretadas.
- *Reprojeção.* A reamostragem por vizinho mais próximo de células de ≈ 845 m² para 900 m² desloca ligeiramente fronteiras entre classes. O efeito sobre a área das classes principais foi pequeno (< 0,4%), mas o efeito sobre métricas de configuração (por exemplo, NP aumentou 2% em relação à grade anterior de ≈ 28,8 m, e AI diminuiu cerca de 0,5 ponto percentual) mostra que valores absolutos dessas métricas dependem da grade; as tendências temporais, calculadas sempre sobre a mesma grade, não são afetadas.
- *Regra de vizinhança.* Manchas foram definidas pela regra de 8 vizinhos, e a contagem de manchas e as métricas derivadas dependem dessa escolha; a sensibilidade à regra de 4 vizinhos não foi quantificada.
- *Série curta.* Com nove datas, as tendências monotônicas são descritivas, não inferenciais.
- *Escala de análise.* A paisagem analisada abrange os municípios de Paraopeba e Caetanópolis. Os resultados descrevem a paisagem regional e ainda não permitem comparar o território ocupado pela comunidade quilombola com o entorno. Essa comparação, central ao objetivo do projeto, depende de recortar as métricas por unidade de governança (@dearaujofonseca2025).

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


**Tool Call: typst compile main.typ /tmp/out.pdf 2>&1 | head -20; grep -n "tab-composicao\|tab-manchas" chapters/*.typ | head**
Status: Completed

```
chapters/3.results.typ:25:// ) <tab-composicao>
chapters/3.results.typ:62:// ) <tab-manchas>
```

## Assistant

<thinking>
I've confirmed the build compiles, and the remaining open item is the pc_connectivity outputs. I want to check whether the pc result files exist at all, since I don't see any in output/utm, and whether the thesis cites them. I also need to flag that the older analysis report in "ai food/analysis/relatorio.md" is now out of date. Then there are the 1985–1990 ratio figures in the note (−27%, −37%, +13%) that I want to verify.

I'm checking the figures I've been quoting against the raw data: the 1985–1990 ratios hold, and so do the forest and savanna percentages and the silviculture jump between 2005 and 2015. I'm also confirming the pasture and forest ranges and the 32% loss share.

I'm checking the patch statistics against the figures in the note: the 1990 to 2025 patch count, the largest-patch drop, and the share of area in large patches all line up. Shape complexity and the area-weighted shape index also hold.

I'm checking the remaining numbers in the note against the data: the 2010 ENN values stay between 168 and 172 until then, and the small-patch and large-patch connectivity figures for 2000, 2005 and 2025 hold. The 1985 and 1990 mean nearest-neighbour distances for large patches line up, and so does the aggregation index, moving from about 83.4% in 2010 to 83.2% in 2025.

I'm checking the landscape-level numbers next: patch count in 1995 against the later value, and the aggregation index for the landscape.

I've gone through the 1985–1990 ratios, the forest and savanna shares, the patch and connectivity figures, and the landscape-level numbers, and they hold against the data. Now I'm turning to the pc outputs.


</thinking>

O Typst compila e os números do texto conferem com `saida.txt`. Falta checar as saídas do `pc_connectivity.r` (conectividade), que você rodou no pipeline completo.

**Tool Call: ls -la output/utm output | grep -i "pc_\|utm" ; ls -la --time-style=long-iso output/pc_*.csv 2>/dev/null**
Status: Failed

authorization channel closed

## User

I've not ran the pc_connectivity yet. Will work on it another time

## Assistant

<thinking>
I'm wrapping up now and going to summarize. I also want to flag that relatorio.md and the older analysis are out of date. And I should mention the commented-out tables in the user's work. The forest_dynamics figure came from my own regera script using planar areas, not from running forest_dynamics.r with transform=FALSE, so the user's pipeline run (245.19) and mine (245.01) differ. I'd recommend rerunning forest_dynamics.r, forest_transitions.r, and plot_fig4.

I'm noting that the forest_dynamics figure came from my regera script with planar areas, so I should recommend rerunning forest_dynamics.r, forest_transitions.r, and plot_fig4.r in RStudio so the scripts and figures line up. The transitions figure I copied is from the user's ellipsoidal run, with only about a 0.07% difference and visually identical.


</thinking>

Atualizei os capítulos com os resultados da grade UTM de 30 m e conferi os diagnósticos. O Typst compila sem erros. O `pc_connectivity.r` fica para depois e nenhum texto depende dele.

## Diagnósticos

- **Integridade do CSV novo:** a área total é de 148.092 ha em todos os anos, a soma do PLAND dá 100%, a soma das áreas das manchas é igual ao `ca` e o número de manchas é igual ao `np`. A menor mancha tem 0,09 ha (um pixel) e o menor ENN é 60 m, como esperado numa grade de 30 m.
- **Efeito da reprojeção:** a área das classes principais mudou menos de 0,4%. O NP da floresta subiu cerca de 2% e o AI caiu cerca de 0,5 ponto percentual em relação à grade anterior de 28,8 m. As tendências temporais não mudam, mas os valores absolutos dessas métricas dependem da grade.
- **Inconsistência que achei:** os `.tif` de `forest_dynamics_utm` e o CSV `output/utm/forest_dynamics_metrics.csv` foram gerados com a área elipsoidal do `cellSize` padrão (900,64 m² por célula, 0,07% maior). Por isso a floresta de 1990 dá 245,19 km² na dinâmica contra 245,01 km² nas métricas.
  - Já mudei `forest_dynamics.r` e `forest_transitions.r` para `transform = FALSE`, que usa 900 m² exatos.
  - Recalculei os valores num script de apoio, `dinamica_planar.R`. Com ele, a dinâmica fecha com as métricas.
  - Esses scripts ainda não foram rodados com essa mudança.

## O que mudou na tese

- **Resultados:** reescrevi todos os números, já conferidos um a um contra `saida.txt`. Alguns exemplos:
  - A maior mancha caiu de 3.483 para 790 ha.
  - As manchas acima de 400 ha passaram de 12 para 4, e de 43,6% para 11,1% da área florestal.
  - A floresta persistente caiu de 92,9% para 58,7% da cobertura florestal.
  - A taxa de perda em 2020–2025 foi de 2,7% na floresta persistente e 11,0% na regenerante.
- **Métodos:** reescrevi o parágrafo da reprojeção, que descreve a grade única de 30 m e o efeito de menos de 0,4% nas áreas. Corrigi o menor ENN para 60 m. Removi a nota sobre a regra de vizinhança.
- **Discussão:** atualizei os números e troquei a limitação de "escala de área" por uma sobre a reprojeção.
- **Figuras:** substituí as quatro em `chapters/images/results/`.
- **Tabelas:** vi que você comentou as duas tabelas. Mantive os valores novos dentro dos comentários e deixei `@tab-*` fora do texto.

## Pendências suas

- Rode `forest_dynamics.r`, `plot_fig4.r` e `forest_transitions.r` no RStudio com a versão atual dos scripts, para que o código e as figuras coincidam. A figura `forest_dynamics.png` da tese veio do meu script de apoio, `regera_fig4.R`. A de transições veio da sua rodada, e a diferença visual é nula.
- O `relatorio.md` e a pasta `ai food/analysis/` estão desatualizados, porque usam a grade antiga e os limites de classe 10–50, 50–100 e 100–400 ha. A análise atual está em `ai food/analysis_utm30/`.

Os arquivos de diagnóstico e de apoio estão em `R/main/output/diagnostico/`. Quer que o próximo passo seja fundir floresta e savana para comparar com o artigo de referência?

## User

Update chapter [@1.intro.typ](file:///home/jpmr/Mestrado/9.%20Trabalho%20final/disserta%C3%A7%C3%A3o/chapters/1.intro.typ). As per scientific writing, keep only relevant parts of the research, feel free to trim, keeping in mind that this is a final exam for a master's discipline.

## Assistant

<thinking>
I'm taking the intro chapter and trimming it back to scientific writing that matches what the paper now does: land-use and land-cover change in Pontinha from 1985 to 2025, forest dynamics, patch structure, and what that means for connectivity and the bat pollinators of pequi. Next I need to confirm which citation keys exist in refs.bib so I don't leave broken citations, and I'm starting by checking the candidates costanza2017, clark2020, and met.

I'm checking the remaining citation keys against refs.bib, including the Cerrado, pequi pollination and Quilombola-territory references, so that none of the intro's citations end up broken.


</thinking>

Primeiro confirmo quais chaves bibliográficas existem, para não deixar citações quebradas na nova introdução.

**Tool Call: Search files for regex `^@\w+\{(costanza2017|clark2020|metzger2021|dearaujofonseca2025|bezerra2025|lausch2015|morales2026|souza2020|collevatti2010|amaral2018|aguiar2014|deoliveira2017|dias2017|silva2019|vitorino2020|syrbe2012|berkes2003|haider2018|assis2023|fahrig\w*|taubert\w*|strassburg\w*|ribeiro\w*|mittermeier\w*|myers\w*)\s*,`**
Status: Completed

Found 19 matches:

## Matches in 9. Trabalho final/dissertação/refs.bib

### L1
```
@article{lausch2015,
```

### L31
```
@article{morales2026,
```

### L48
```
@article{clark2020,
```

### L67
```
@article{haider2018,
```

### L131
```
@article{assis2023,
```

### L147
```
@article{dearaujofonseca2025,
```

### L167
```
@book{berkes2003,
```

### L193
```
@article{bezerra2025,
```

### L209
```
@article{costanza2017,
```

### L254
```
@article{syrbe2012,
```

### L272
```
@article{metzger2021,
```

### L316
```
@article{souza2020,
```

### L373
```
@phdthesis{amaral2018,
```

### L382
```
@article{collevatti2010,
```

### L398
```
@article{dias2017,
```

### L405
```
@article{aguiar2014,
```

### L423
```
@article{deoliveira2017,
```

### L440
```
@mastersthesis{silva2019,
```

### L449
```
@article{vitorino2020,
```


**Tool Call: Search files for regex `^\s*(title|date|author)\s*=`**
Status: Completed

Showing matches 1-20 (there were more matches found; use offset: 20 to see next page):

## Matches in 9. Trabalho final/dissertação/refs.bib

### lausch2015 {Understanding and Quantifying Landscape Structure – {{A}} Review on Relevant Process Characteristics, Data Models and Landscape Metrics} › L2
```
  title = {Understanding and Quantifying Landscape Structure – {{A}} Review on Relevant Process Characteristics, Data Models and Landscape Metrics},
```

### lausch2015 {Understanding and Quantifying Landscape Structure – {{A}} Review on Relevant Process Characteristics, Data Models and Landscape Metrics} › L3
```
  author = {Lausch, Angela and Blaschke, Thomas and Haase, Dagmar and Herzog, Felix and Syrbe, Ralf-Uwe and Tischendorf, Lutz and Walz, Ulrich},
```

### lausch2015 {Understanding and Quantifying Landscape Structure – {{A}} Review on Relevant Process Characteristics, Data Models and Landscape Metrics} › L4
```
  date = {2015-01},
```

### hijmans2020 {Terra: {{Spatial Data Analysis}}} › L18
```
  title = {Terra: {{Spatial Data Analysis}}},
```

### hijmans2020 {Terra: {{Spatial Data Analysis}}} › L20
```
  author = {Hijmans, Robert J. and Brown, Andrew and Barbosa, A. Márcia and Cordano, Emanuele and Dyba, Krzysztof},
```

### hijmans2020 {Terra: {{Spatial Data Analysis}}} › L21
```
  date = {2020-03-20},
```

### morales2026 {Apparent {{Forest}}‐{{Cover Stability Conceals Structural}} and {{Functional Landscape Reorganization}} in a {{Human}}‐{{Modified Atlantic Forest}}–{{Cerrado Ecotone}}} › L32
```
  title = {Apparent {{Forest}}‐{{Cover Stability Conceals Structural}} and {{Functional Landscape Reorganization}} in a {{Human}}‐{{Modified Atlantic Forest}}–{{Cerrado Ecotone}}},
```

### morales2026 {Apparent {{Forest}}‐{{Cover Stability Conceals Structural}} and {{Functional Landscape Reorganization}} in a {{Human}}‐{{Modified Atlantic Forest}}–{{Cerrado Ecotone}}} › L33
```
  author = {Morales, Milton Vinícius and Valente, Roberta Averna},
```

### morales2026 {Apparent {{Forest}}‐{{Cover Stability Conceals Structural}} and {{Functional Landscape Reorganization}} in a {{Human}}‐{{Modified Atlantic Forest}}–{{Cerrado Ecotone}}} › L34
```
  date = {2026-06},
```

### clark2020 {Sustainability {{Science}}: {{Toward}} a {{Synthesis}}} › L49
```
  title = {Sustainability {{Science}}: {{Toward}} a {{Synthesis}}},
```

### clark2020 {Sustainability {{Science}}: {{Toward}} a {{Synthesis}}} › L51
```
  author = {Clark, William C. and Harley, Alicia G.},
```

### clark2020 {Sustainability {{Science}}: {{Toward}} a {{Synthesis}}} › L52
```
  date = {2020-10-17},
```

### haider2018 {The Undisciplinary Journey: Early-Career Perspectives in Sustainability Science} › L68
```
  title = {The Undisciplinary Journey: Early-Career Perspectives in Sustainability Science},
```

### haider2018 {The Undisciplinary Journey: Early-Career Perspectives in Sustainability Science} › L70
```
  author = {Haider, L. Jamila and Hentati-Sundberg, Jonas and Giusti, Matteo and Goodness, Julie and Hamann, Maike and Masterson, Vanessa A. and Meacham, Megan and Merrie, Andrew and Ospina, Daniel and Schill, Caroline and Sinare, Hanna},
```

### haider2018 {The Undisciplinary Journey: Early-Career Perspectives in Sustainability Science} › L71
```
  date = {2018-01},
```

### ehrlich1982 {Extinction: The Causes and Consequences of the Disappearance of Species} › L86
```
  title = {Extinction: The Causes and Consequences of the Disappearance of Species},
```

### ehrlich1982 {Extinction: The Causes and Consequences of the Disappearance of Species} › L88
```
  author = {Ehrlich, Paul and Ehrlich, A.},
```

### ehrlich1982 {Extinction: The Causes and Consequences of the Disappearance of Species} › L89
```
  date = {1982},
```

### peng2023 {Ecosystem Services Research: {{From}} Golden Era to next Crossing} › L99
```
  title = {Ecosystem Services Research: {{From}} Golden Era to next Crossing},
```

### peng2023 {Ecosystem Services Research: {{From}} Golden Era to next Crossing} › L101
```
  author = {Peng, Jian and Xia, Pei and Liu, Yanxu and Xu, Zihan and Zheng, Huining and Lan, Tianhan and Yu, Shuying},
```


## Assistant

<thinking>
I've got all the citation keys I need, so next is the introduction: in Portuguese, concise, around five paragraphs plus objectives. I'll only make claims the cited sources can back up. Metzger (2021) covers landscape-level processes like composition, configuration, proximity and matrix permeability as they affect ecosystem services, and Lausch et al. (2015) show how landscape metrics can indicate fragmentation. Morales (2026) is the one where apparent stability hides reorganization, with persistent versus regenerating components.

I'm going through the remaining sources for the introduction: indigenous territories and ecosystem services in the Cerrado-Amazon transition, Cerrado being under-represented in ES studies, bat-pollinated tree genetics and bat movement, and MapBiomas. I'm also considering a single opening sentence on sustainability science, drawing on Clark (2020) only for the tension between well-being and environmental degradation.

I'm shaping the introduction in Portuguese around the Pontinha quilombola territory in Paraopeba and Caetanópolis, MG, with the 1,182 ha occupied and 12.4 thousand ha in the CAR, set in the Cerrado biome. I'm planning to frame the question around forest cover that looks stable since 1995 while its structure shifts, and to state the general and three specific objectives under a single introduction section, folding the justification into the text and dropping the IPCC item since no cited key backs it.

I'm drafting the opening paragraph of the introduction now, being careful to cite only claims that the sources support. I'll also decide on the document structure: a single introduction section with the objectives as a subsection, and I'll drop the separate justification heading.

I'm drafting the intro's opening paragraphs now, tying the Cerrado ecosystem-service gap to the Pontinha case and keeping each claim to what a cited source supports.

I'm drafting the objectives now, starting with the general aim: characterizing the change in land use and cover over the Pontinha territory. I'm also planning to fold in the remaining paragraph about the pequi's bat pollination, noting that pollen dispersal is short and that landscape structure shapes genetic diversity, and I'll refer to remnants of native vegetation rather than just forest when talking about habitat for bats.

Now I'm turning to the specific objectives: quantifying the land-use change, then the forest dynamics split into persistent and regenerating cover, and finally the structure of the forest patches by size class.

I'm settling on a hypothesis framed as following Morales (2026), not as something I tested beforehand, and I'll close the introduction by noting that these results will serve as a structural baseline for later connectivity modelling.

Todas as chaves necessárias já estão no `refs.bib`, então vou reescrever a introdução no formato de artigo e cortar o que não sustenta o trabalho atual.


</thinking>

**Tool Call: dissertação/chapters/1.intro.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/1.intro.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *

= Introdução

A conversão de vegetação nativa em pastagens, silvicultura e agricultura é um dos principais vetores de perda e fragmentação de habitats em paisagens tropicais, e está no centro da tensão entre o aumento do bem-estar humano e a degradação ambiental que motiva a ciência da sustentabilidade @clark2020. Avaliar essa transformação exige mais do que quantificar a área de vegetação remanescente. Ao longo do tempo, a quantidade, o tamanho, a forma e o grau de isolamento das manchas de habitat determinam a capacidade da paisagem de abrigar espécies e sustentar processos ecológicos, e por isso as métricas de paisagem são ferramentas centrais para inferir fragmentação e perda de capacidade de suporte @lausch2015.

Uma cobertura florestal aparentemente estável pode ocultar mudanças expressivas em sua composição. #prose(<morales2026>) mostraram, em um ecótono entre Mata Atlântica e Cerrado, que a proporção de floresta na paisagem permaneceu em torno de 20% por décadas, enquanto a floresta persistente diminuía e a floresta em regeneração, resultante de ganhos posteriores, passava a responder por parte crescente da cobertura. Nesse cenário de rejuvenescimento, a área total de floresta deixa de ser um indicador suficiente, e a distinção entre floresta persistente e em regeneração, somada à estrutura das manchas, passa a ser necessária para interpretar a trajetória da paisagem. Essa abordagem ainda foi pouco aplicada ao Cerrado, bioma que, apesar de ser o segundo maior da América Latina, está sub-representado nos estudos de serviços ecossistêmicos @bezerra2025, e que depende de leituras da paisagem para além da composição, uma vez que processos como proximidade entre manchas, configuração e permeabilidade da matriz condicionam a entrega de serviços ecossistêmicos @metzger2021.

Territórios de comunidades tradicionais são particularmente efetivos na proteção da vegetação nativa @dearaujofonseca2025, o que torna a paisagem em que se inserem um caso relevante para esse tipo de análise. Este estudo trata da paisagem do Território Quilombola de Pontinha, nos municípios de Paraopeba e Caetanópolis (Minas Gerais), cuja área ocupada pela comunidade é de 1.182 ha, inserida em um território de 12,4 mil ha registrado no Cadastro Ambiental Rural. A estrutura dos remanescentes de vegetação nativa na região tem implicações diretas para a cadeia produtiva local, em particular para o pequi (_Caryocar brasiliense_), espécie de polinização por morcegos, com dispersão de pólen a curtas distâncias e alta autopolinização @collevatti2010, cuja diversidade genética responde à estrutura da paisagem @amaral2018. Os morcegos, por sua vez, respondem à modificação do habitat e utilizam a paisagem de forma diferente conforme a espécie @aguiar2014 @deoliveira2017, de modo que o tamanho e o isolamento das manchas determinam em que medida os remanescentes podem funcionar como habitat e como rede de deslocamento.

Este trabalho caracteriza, com base na Coleção 11 do MapBiomas @souza2020 e em intervalos de cinco anos entre 1985 e 2025, a mudança de uso e cobertura do solo e a reorganização estrutural dos remanescentes florestais da paisagem de Pontinha, seguindo a proposição de que a estabilidade aparente da cobertura florestal pode ocultar reorganização estrutural @morales2026. Os resultados constituem a linha de base estrutural para etapas posteriores do projeto, que modelarão a conectividade funcional para os polinizadores do pequi.

== Objetivos
*Objetivo geral.* Caracterizar a mudança de uso e cobertura do solo e a reorganização estrutural dos remanescentes florestais na paisagem do Território Quilombola de Pontinha entre 1985 e 2025.

*Objetivos específicos.*
+ Quantificar a mudança na composição de uso e cobertura do solo da paisagem em nove datas, de 1985 a 2025.
+ Quantificar a dinâmica florestal (floresta estável, ganho e perda), distinguindo floresta persistente de floresta em regeneração, e identificar os usos de destino da floresta perdida e de origem da floresta ganha.
+ Caracterizar a estrutura das manchas florestais ao longo da série, em termos de número, tamanho, forma, agregação e isolamento, por classes de tamanho de mancha.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


**Tool Call: sed -i 's|^// #include "chapters/1.intro.typ"|#include "chapters/1.intro.typ"|' main.typ && typst compile main.typ /tmp/out.pdf 2>&1 | head -20; grep -n "include" main.typ**
Status: Completed

```
55://#include "confs/querys.typ"
93:#include "chapters/1.intro.typ"
94:#include "chapters/2.methods.typ"
95:#include "chapters/3.results.typ"
96:#include "chapters/4.discussion.typ"
```

## Assistant

Reescrevi `chapters/1.intro.typ` e o ativei em `main.typ`, onde estava comentado. O Typst compila sem erros, e todas as chaves citadas existem em `refs.bib`.

## Estrutura nova

A introdução ficou em quatro parágrafos e uma seção de objetivos:

1. **Problema:** a conversão da vegetação nativa e a fragmentação do habitat. A área de vegetação, sozinha, não basta, e as métricas de paisagem servem para inferir a capacidade de suporte (`clark2020`, `lausch2015`).
2. **Lacuna:** a cobertura florestal pode parecer estável e esconder reorganização, como em `morales2026`. O Cerrado está sub-representado nesses estudos (`bezerra2025`), e a configuração e a matriz condicionam os serviços ecossistêmicos (`metzger2021`).
3. **Área de estudo e relevância:**
   - O Território Quilombola de Pontinha, em Paraopeba e Caetanópolis, com 1.182 ha ocupados dentro de um território de 12,4 mil ha no CAR.
   - A efetividade de territórios tradicionais na proteção da vegetação (`dearaujofonseca2025`).
   - O pequi e seus polinizadores, os morcegos (`collevatti2010`, `amaral2018`, `aguiar2014`, `deoliveira2017`).
4. **Contribuição:** a série da Coleção 11 do MapBiomas (1985–2025) como linha de base estrutural para a modelagem de conectividade posterior.

Os objetivos agora refletem o que o trabalho entrega: composição do uso e cobertura do solo, dinâmica florestal (persistente e em regeneração) e estrutura das manchas.

## O que removi

- Todo o bloco conceitual: Antropoceno, sustentabilidade, ciência da sustentabilidade, sistemas socioecológicos e serviços ecossistêmicos (valoração, compensação ecológica, tabelas de Costanza e de Syrbe). Nada disso sustenta o que o trabalho mostra.
- A seção de aprendizado de máquina e sensoriamento remoto. A classificação a 3 m não entra nos resultados.
- Os objetivos sobre risco de habitat, InVEST, cenários e conectividade funcional, que não foram executados. Ficam citados apenas como etapas futuras.
- Todas as notas pessoais (`#nota`, `#post-it`) e os comentários de rascunho.

Esse material continua no histórico do git, caso você queira reaproveitá-lo na dissertação completa.

## Pontos para você revisar

- A frase "ecótono entre Mata Atlântica e Cerrado" e a descrição de `morales2026` (≈ 20% de floresta, persistente em queda) vêm do resumo do artigo que li. Confira se o enquadramento está como você quer.
- Escrevi que o pequi é "de polinização por morcegos". Isso vem do título de `collevatti2010` ("bat-pollinated"). `dias2017` indica troca de polinizadores, então talvez valha ressalvar que há outros polinizadores além dos morcegos.
- Não citei o IPCC nem os ODS, que estavam só como rascunho. Se a disciplina exigir um enquadramento de políticas, como o ODS 15 ou as metas de Kunming-Montreal, diga e eu acrescento com referências verificadas.
- O Título do documento (`main.typ`) e o Resumo ainda descrevem o projeto antigo, com serviços ecossistêmicos e InVEST. Quer que eu os alinhe ao escopo atual?

## User

C. brasiliensis is polinated by other clades, change the text to reflect, that. Update the title and abstract, and add things about public policy. Check [@slides_new.typ](file:///home/jpmr/Mestrado/9.%20Trabalho%20final/disserta%C3%A7%C3%A3o/Slides%20EP/slides_new.typ) for some policys that i already have researched.

## Assistant

<thinking>
I'm gathering the policy references from the slides: the Aquilomba Brasil decree, the Minas Gerais state policy law, the pequi protection law, and SDG 15. I'm also noting the pollinators involved, G. soricina and Anoura geoffroyi, and the question of which other clades pollinate C. brasiliense, with the Dias 2017 paper on pollinator switching as a possible lead.

I'm checking the bibliography for the Dias 2017 and Gribel and Silva papers on pollinator shifts, and I'm confirming the details of the pequi protection law and the federal and state policies cited on the slides.


</thinking>

Vou conferir o que `refs.bib` diz sobre os polinizadores e verificar as normas citadas nos slides antes de escrever.

**Tool Call: Search files for regex `^@\w+\{(dias2017|gribel1993a|silva2019|collevatti2010|collevatti2009|aguiar2014|vitorino2020|amaral2018)\s*,`**
Status: Completed

Found 6 matches:

## Matches in 9. Trabalho final/dissertação/refs.bib

### amaral2018 {Efeito da estrutura da paisagem na diversidade genética neutra e adaptativa de {Caryocar} brasiliense {Camb.} ({Caryocaraceae})} › L373
```
@phdthesis{amaral2018,
```

8 lines remaining in ancestor node. Read the file to see all.

### collevatti2010 {Short-Distance Pollen Dispersal and High Self-Pollination in a Bat-Pollinated Neotropical Tree} › L382
```
@article{collevatti2010,
```

15 lines remaining in ancestor node. Read the file to see all.

### dias2017 {ECOLOGIA DA POLINIZAÇÃO E TROCA DE POLINIZADORES DE CARYOCAR BRASILIENSE SUBSP. INTERMEDIUM (CARYOCARACEAE), EM ÁREA MERIDIONAL DO CERRADO} › L398
```
@article{dias2017,
```

6 lines remaining in ancestor node. Read the file to see all.

### aguiar2014 {Habitat Use and Movements of {{Glossophaga}} Soricina and {{Lonchophylla}} Dekeyseri ({{Chiroptera}}: {{Phyllostomidae}}) in a {{Neotropical}} Savannah} › L405
```
@article{aguiar2014,
```

17 lines remaining in ancestor node. Read the file to see all.

### silva2019 {Investigando o impacto das mudanças climáticas sobre a produtividade e o serviço de polinização em {Caryocar} brasiliense} › L440
```
@mastersthesis{silva2019,
```

8 lines remaining in ancestor node. Read the file to see all.

### vitorino2020 {Landscape and {{Climate Influence}} the {{Patterns}} of {{Genetic Diversity}} and {{Inbreeding}} in {{Cerrado Plant Species}}} › L449
```
@article{vitorino2020,
```

15 lines remaining in ancestor node. Read the file to see all.


**Tool Call: Find paths matching “`**/Slides EP/refs.bib`”**
Status: Completed

```json
{
  "offset": 0,
  "current_matches_page": [
    "/home/jpmr/Mestrado/9. Trabalho final/dissertação/Slides EP/refs.bib"
  ],
  "all_matches_len": 1
}
```

**Tool Call: Searched the web: 5 results**
Status: Completed

https://www.almg.gov.br/legislacao-mineira/texto/LEI/10883/1992/atualizado

http://www.siam.mg.gov.br/sla/download.pdf?idNorma=2253

https://www.almg.gov.br/legislacao-mineira/texto/LEI/10883/1992

https://www.almg.gov.br/legislacao-mineira/LEI/17682/2008/

https://www.almg.gov.br/projetos-de-lei/PL/743/1992

**Tool Call: Searched the web: 5 results**
Status: Completed

https://www.planalto.gov.br/ccivil_03/_ato2023-2026/2023/decreto/d11447.htm

https://www.almg.gov.br/legislacao-mineira/texto/LEI/21147/2014/atualizado

https://www.planalto.gov.br/ccivil%5F03/decreto/2003/d4887.htm

https://www.gov.br/incra/pt-br/assuntos/governanca-fundiaria/quilombolas/quadro-geral.pdf/@@display-file/file

https://politicaspublicas.almg.gov.br/temas/terras_quilombolas/entenda/informacoes_gerais.html?tagAtual=10185&tagNivel1=8

## Assistant

<thinking>
I'm checking the slide's description of Lei 10.883, which seems accurate enough. Next I need to figure out which other groups pollinate *C. brasiliense*, so I'll look at the Dias 2017, Silva 2019, and Gribel 1993 references, since the Dias title points to pollinator switching, possibly including hawkmoths.

Gribel's 1993 paper on Caryocar brasiliense pollination points to bats like Glossophaga soricina and sphingid moths as visitors, so I'll check its abstract in the bib entries.


</thinking>

As normas dos slides conferem. Agora leio os resumos de `dias2017`, `silva2019` e `collevatti2010` para saber quais outros grupos polinizam o pequi, em vez de assumir.

**Tool Call: Read file `dissertação/refs.bib` (lines 373-465)**
Status: Completed

```9. Trabalho final/dissertação/refs.bib
   373	@phdthesis{amaral2018,
   374	  author      = {Amaral, Tatiana Souza do},
   375	  title       = {Efeito da estrutura da paisagem na diversidade genética neutra e adaptativa de {Caryocar} brasiliense {Camb.} ({Caryocaraceae})},
   376	  school      = {Universidade Federal de Goiás},
   377	  address     = {Goiânia},
   378	  year        = {2018},
   379	  pagetotal   = {166},
   380	  type        = {Tese (Doutorado em Ecologia e Evolução)}
   381	}
   382	@article{collevatti2010,
   383	  title = {Short-Distance Pollen Dispersal and High Self-Pollination in a Bat-Pollinated Neotropical Tree},
   384	  author = {Collevatti, Rosane G. and Estolano, Raquel and Garcia, Silmara F. and Hay, John D.},
   385	  date = {2010-07},
   386	  journaltitle = {Tree Genetics \& Genomes},
   387	  shortjournal = {Tree Genet. Genomes},
   388	  volume = {6},
   389	  number = {4},
   390	  pages = {555--564},
   391	  issn = {1614-2942, 1614-2950},
   392	  doi = {10.1007/s11295-010-0271-4},
   393	  url = {http://link.springer.com/10.1007/s11295-010-0271-4},
   394	  urldate = {2026-09-22},
   395	  langid = {english},
   396	  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/GFN3QIJ7/Tese - Tatiana Souza do Amaral - 2018.pdf}
   397	}
   398	@article{dias2017,
   399	  title = {ECOLOGIA DA POLINIZAÇÃO E TROCA DE POLINIZADORES DE CARYOCAR BRASILIENSE SUBSP. INTERMEDIUM (CARYOCARACEAE), EM ÁREA MERIDIONAL DO CERRADO},
   400	  author = {Dias, Alan Bronzeri},
   401	  date = {2017},
   402	  langid = {portuguese},
   403	  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/V2K9NENC/Dias - 2017 - ECOLOGIA DA POLINIZAÇÃO E TROCA DE POLINIZADORES DE CARYOCAR BRASILIENSE SUBSP. INTERMEDIUM (CARYOCA.pdf}
   404	}
   405	@article{aguiar2014,
   406	  title = {Habitat Use and Movements of {{Glossophaga}} Soricina and {{Lonchophylla}} Dekeyseri ({{Chiroptera}}: {{Phyllostomidae}}) in a {{Neotropical}} Savannah},
   407	  shorttitle = {Habitat Use and Movements of {{Glossophaga}} Soricina and {{Lonchophylla}} Dekeyseri ({{Chiroptera}}},
   408	  author = {Aguiar, Ludmilla M.S. and Bernard, Enrico and Machado, Ricardo B.},
   409	  date = {2014-06},
   410	  journaltitle = {Zoologia (Curitiba)},
   411	  shortjournal = {Zool. Curitiba},
   412	  volume = {31},
   413	  number = {3},
   414	  pages = {223--229},
   415	  issn = {1984-4670},
   416	  doi = {10.1590/S1984-46702014000300003},
   417	  url = {http://www.scielo.br/scielo.php?script=sci_arttext&pid=S1984-46702014000300003&lng=en&nrm=iso&tlng=en},
   418	  urldate = {2026-09-22},
   419	  abstract = {The greatest current threat to terrestrial fauna is continuous and severe landscape modification that destroys and degrades animal habitats. This rapid and severe modification has threatened species, local biological communities, and the ecological services that they provide, such as seed dispersal, insect predation, and pollination. Bats are important pollinators of the Cerrado (woodland savanna) because of their role in the life cycles of many plant species. However, there is little information about how these bat species are being affected by habitat loss and fragmentation. We used radio-tracking to estimate the home ranges of Glossophaga soricina (Pallas, 1776) and Lonchophylla dekeyseri Taddei, Vizotto \& Sazima, 1983. The home range of G. soricina varies from 430 to 890 ha. They combine shortrange flights of up to 500 m to nearby areas with longer flights of 2 to 3 km that take them away from their core areas. The maximum flight distance tracked for L. dekeyseri was 3.8 km, and its home range varies from 564 to 640 ha. The average distance travelled by this species was 1.3 km. Our data suggest that G. soricina and L. dekeyseri are able to explore the fragmented landscape of the Central Brazilian Cerrado and that they are likely to survive in the short- to medium-term. The natural dispersal ability of these two species may enable them to compensate for continued human disturbance in the region.},
   420	  langid = {english},
   421	  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/5C88ZMMK/Aguiar et al. - 2014 - Habitat use and movements of Glossophaga soricina and Lonchophylla dekeyseri (Chiroptera Phyllostom.pdf}
   422	}
   423	@article{deoliveira2017,
   424	  title = {The {{Response}} of {{Bats}} ({{Mammalia}}: {{Chiroptera}}) to {{Habitat Modification}} in a {{Neotropical Savannah}}},
   425	  shorttitle = {The {{Response}} of {{Bats}} ({{Mammalia}}},
   426	  author = {De Oliveira, Hernani F. M. and De Camargo, Nícholas F. and Gager, Yann and Aguiar, Ludmilla M. S.},
   427	  date = {2017-01},
   428	  journaltitle = {Tropical Conservation Science},
   429	  shortjournal = {Trop. Conserv. Sci.},
   430	  volume = {10},
   431	  pages = {1940082917697263},
   432	  issn = {1940-0829, 1940-0829},
   433	  doi = {10.1177/1940082917697263},
   434	  url = {https://journals.sagepub.com/doi/10.1177/1940082917697263},
   435	  urldate = {2026-09-22},
   436	  abstract = {The Brazilian savanna (Cerrado) is a biodiversity hotspot with high deforestation rates that lead to extensive habitat changes, especially around protected areas (PAs). In our study, we analyzed how bats are affected by habitat changes comparing assemblages inside and outside Cerrado PAs. We compared diversity patterns of bats in relation to species composition, number of captured bats, as well as body condition and reproductive condition in cerrado sensu stricto (s.s.) and gallery forests. From September 2007 to June 2008, we captured 495 bats belonging to 25 species, 4 families, and 6 foraging guilds. When comparing captured bats inside and outside PAs, we found different patterns for both habitats, but with no differences in species richness for both habitats in relation to habitat perturbation. In relation to the degree of preservation, bat assemblages tend to be dissimilar between cerrado s.s. and similar between gallery forests. Besides that, in cerrados s.s., bats are less captured, or negatively affected, by habitat disturbance outside PAs; while in gallery forests, they are positively affected. Likewise, some bat species in gallery forests present higher body condition and more reproductive individuals outside PAs. Finally, we suggest that the intense habitat change in cerrado s.s. does cause negative effects on bats, while the positive effects found in degraded gallery forests may be due to the higher resource availability derived mainly from pioneer plants. Therefore, the presence of both nectarivorous bats in cerrado s.s. and frugivorous bats in gallery forests can be considered good indicators for habitat disturbance.},
   437	  langid = {english},
   438	  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/6MY665WT/De Oliveira et al. - 2017 - The Response of Bats (Mammalia Chiroptera) to Habitat Modification in a Neotropical Savannah.pdf}
   439	}
   440	@mastersthesis{silva2019,
   441	  author      = {Silva, Pablo Henrique da},
   442	  title       = {Investigando o impacto das mudanças climáticas sobre a produtividade e o serviço de polinização em {Caryocar} brasiliense},
   443	  school      = {Universidade Estadual de Goiás},
   444	  address     = {Anápolis},
   445	  year        = {2019},
   446	  pagetotal   = {57},
   447	  type        = {Dissertação (Mestrado em Recursos Naturais do Cerrado)}
   448	}
   449	@article{vitorino2020,
   450	  title = {Landscape and {{Climate Influence}} the {{Patterns}} of {{Genetic Diversity}} and {{Inbreeding}} in {{Cerrado Plant Species}}},
   451	  author = {Vitorino, Luciana Cristina and Reis, Mateus Neri Oliveira and Bessa, Layara Alexandre and Souza, Ueric José Borges De and Silva, Fabiano Guimarães},
   452	  date = {2020-11-06},
   453	  journaltitle = {Diversity},
   454	  volume = {12},
   455	  number = {11},
   456	  pages = {421},
   457	  issn = {1424-2818},
   458	  doi = {10.3390/d12110421},
   459	  url = {https://www.mdpi.com/1424-2818/12/11/421},
   460	  urldate = {2026-10-06},
   461	  abstract = {The anthropization of the landscape of the Cerrado biome that has occurred over the past few decades has fragmented its natural environments, impacting the connectivity of the plant populations and altering their gene flow. Plant species may also reduce population size in response to sub-optimal climatic and environmental conditions, and observed distribution patterns may align with theoretical schemes, such as the center–periphery model, that is, it is possible that populations on the edge have lower genetic diversity than center populations, theoretically submitted to environmental conditions closer to the optimum. In this context, we evaluate whether the genetic diversity and inbreeding coefficients of Cerrado plant species are affected by landscape features and climate characteristics, and in particular, if the distribution of the genetic diversity of these plants is consistent with the center–periphery model. To do this, we conducted a literature search for genetic studies of Cerrado plant populations using Scopus, Web of Science, and Scielo databases and the species found were used as a proxy to explore patterns throughout the biome. The data were analyzed using generalized linear mixed models (GLMM) and multiple matrix regressions (MMRRs) to evaluate the effects of landscape features and climatic variables on the observed (HO) and expected heterozygosity (HE), allelic richness (AR) and inbreeding (Fis) patterns of the local populations. The landscape was evaluated in terms of the percentage land cover of agriculture (AG), forestry (FO), remnant vegetation (RV), urban areas (UA), pasture (PA), and water (WA) within buffers of 1 km, 3 km, and 5 km around the study populations. We analyzed 121 populations of 31 plant species. The GLMMs showed that HO was affected by FO regardless of buffer size, while HE was also affected by FO, but also by WA and UA. AR was affected by WA and UA in all three buffer zones while the Fis was affected by FO and AU. Th... (line truncated to 2000 chars)
   462	  langid = {english},
   463	  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/MS9MHAKB/Vitorino et al. - 2020 - Landscape and Climate Influence the Patterns of Genetic Diversity and Inbreeding in Cerrado Plant Sp.pdf}
   464	}

```


**Tool Call: Search files for regex `gribel1993a|collevatti2009`**
Status: Completed

Found 2 matches:

## Matches in 9. Trabalho final/dissertação/Slides EP/refs.bib

### gribel1993a {Pollination Ecology of _Caryocar brasiliense_ ({Caryocaraceae}) in {Central Brazil} Cerrado Vegetation} › L439-449
```
@article{gribel1993a,
  title = {Pollination Ecology of _Caryocar brasiliense_ ({Caryocaraceae}) in {Central Brazil} Cerrado Vegetation},
  author = {Gribel, Rogério and Hay, John D.},
  date = {1993-05},
  journaltitle = {Journal of Tropical Ecology},
  shortjournal = {J. Trop. Ecol.},
  volume = {9},
  number = {2},
  pages = {199--211},
  issn = {0266-4674, 1469-7831},
  doi = {10.1017/S0266467400007173},
```

6 lines remaining in ancestor node. Read the file to see all.

### collevatti2009 {Seed Abortion in the Bat Pollinated {{Neotropical}} Tree Species, {{{\mkbibemph{Caryocar}}}}{\mkbibemph{ Brasiliense}} ({{Caryocaraceae}})} › L456-466
```
@article{collevatti2009,
  title = {Seed Abortion in the Bat Pollinated {{Neotropical}} Tree Species, {{{\mkbibemph{Caryocar}}}}{\mkbibemph{ Brasiliense}} ({{Caryocaraceae}})},
  author = {Collevatti, Rosane G. and Estolano, Raquel and Garcia, Silmara F. and Hay, John D.},
  date = {2009-11},
  journaltitle = {Botany},
  volume = {87},
  number = {11},
  pages = {1110--1115},
  issn = {1916-2790, 1916-2804},
  doi = {10.1139/B09-054},
  url = {http://www.nrcresearchpress.com/doi/10.1139/B09-054},
```

5 lines remaining in ancestor node. Read the file to see all.


## Assistant

<thinking>
The dias2017 paper has no abstract available, so I'll search the web for it and for Gribel & Hay 1993 to see which pollinators have been recorded for C. brasiliense, whether moths or hummingbirds.


</thinking>

`dias2017` não tem resumo no `.bib`. Busco na literatura quais grupos além dos morcegos polinizam o pequi.

**Tool Call: Searched the web: 5 results**
Status: Completed

https://doi.org/10.1017/s0266467400007173

https://repositorio.unesp.br/entities/publication/2d53add7-cb0d-4fd8-92e5-c77c31a1d5cd/full

http://hdl.handle.net/11449/150857

https://www.scielo.br/j/rbb/a/qKWpTgXr7NKY76cfBSZnHTB/?lang=pt

https://www.cambridge.org/core/journals/journal-of-tropical-ecology/article/abs/pollination-ecology-of-caryocar-brasiliense-caryocaraceae-in-central-brazil-cerrado-vegetation/E521530EA36842ACE2CCBE0C316D5D99

## Assistant

<thinking>
Looking at the pollinator facts: a 1993 study found mostly nectar-feeding bats, with a few other bats and hawkmoths as occasional visitors. A 2017 study in southern Cerrado found large bees, hummingbirds, bats, and a marsupial as effective pollinators, and diurnal visitors came about four times more often and drove similar fruit set.

I'm now checking the pequi pollination wording against the sources: the slides say predominantly bats, but the subsp. intermedium study in the southern Cerrado shows diurnal visitors contributing as much to fruit set. I'll revise the text to say bats predominate in the central Cerrado while hawkmoths, large bees, hummingbirds and marsupials also act as pollinators, and I'll fix the same claim in the introduction and the Discussion paragraph about Collevatti et al. 2010.

I'm checking the references now: the 1993 pequi pollination paper isn't in the main bibliography yet, so it needs adding from the slides' bib file. I'll cite the laws directly in the text with their numbers instead of creating bib entries for them.

I'm weighing whether to state the 2004 date for the INCRA process, since the number's year suggests it was filed then. I'll note that as an inference from the numbering and flag it for verification, rather than treat it as confirmed.

I'm settling on the ODS 15 paraphrase now, wording it in my own terms rather than copying the UN's phrasing, and I'm thinking about whether to cite a specific sub-target like 15.1 to tie the pequi conservation argument to a measurable commitment.

Now I'm deciding where the public policy material belongs, with the verified laws and the ODS 15 reference placed in the introduction.

I'm weighing how the Lei 10.883 rules on pequi cutting, including the compensation by seedlings or payment, bear on the results, since replanting would not restore the forest structure the analysis shows being suppressed. I still need to settle whether pequi mainly occurs in savanna or cerradão, because that decides which land-cover classes the analysis should be read against.

Now I'm checking the savanna numbers against the pequi habitat question: savanna area fell about 18.9% from 1985 to 2025 (12,410 to 10,064 ha), after dipping to a 1990 low and recovering roughly 29% since then. Since the aguiar2014 slides list cerradão, cerrado sensu stricto and gallery forests as roost habitats, I'll cite that source for the habitat claim and not extend it beyond what it says.

I'm settling on a title that signals the structural reorganization of the forest remnants and their implications for pequi pollinator connectivity, and I'm weighing a shorter version that poses the question of whether apparent stability hides restructuring.

I'm drafting the abstract now: a structured Portuguese version covering context, methods, results and conclusion, around 200 words, possibly with an English version underneath.

I'm now writing the Portuguese abstract in a structured form, with a short English version under it and a keyword line, and I'm leaving the document's section numbering as it is. I'm also weighing whether to add a policy subsection to the Discussion, since the manuscript has no concluding chapter yet.

Now I'm pulling the landscape numbers together: forest cover fell by about 40% and persistent forest dropped from 92.9% to 58.7%, while patches over 400 ha went from 12 to 4 and the largest patch shrank from 3,483 to 790 ha. I'll also note the silviculture jump and the 2020–25 loss rates for the abstract and results.

I'm checking the slides' reference entry next, to see what the bibliography file needs for the 1993 pequi paper.

Gribel & Hay (1993) e Dias (2017) identificam os polinizadores do pequi, principalmente morcegos e abelhas grandes. Vou levar a entrada completa de gribel1993a para o refs.bib principal.


</thinking>

**Tool Call: Read file `dissertação/Slides EP/refs.bib` (lines 437-452)**
Status: Completed

```9. Trabalho final/dissertação/Slides EP/refs.bib
   437	  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/MS9MHAKB/Vitorino et al. - 2020 - Landscape and Climate Influence the Patterns of Genetic Diversity and Inbreeding in Cerrado Plant Sp.pdf}
   438	}
   439	@article{gribel1993a,
   440	  title = {Pollination Ecology of _Caryocar brasiliense_ ({Caryocaraceae}) in {Central Brazil} Cerrado Vegetation},
   441	  author = {Gribel, Rogério and Hay, John D.},
   442	  date = {1993-05},
   443	  journaltitle = {Journal of Tropical Ecology},
   444	  shortjournal = {J. Trop. Ecol.},
   445	  volume = {9},
   446	  number = {2},
   447	  pages = {199--211},
   448	  issn = {0266-4674, 1469-7831},
   449	  doi = {10.1017/S0266467400007173},
   450	  url = {https://www.cambridge.org/core/product/identifier/S0266467400007173/type/journal_article},
   451	  urldate = {2026-10-09},
   452	  abstract = {The floral biology, breeding system and pollination of _Caryocar brasiliense_ were studied in the cerrado vegetation of Central Brazil. The large, yellowish-cream, brush-like flowers are pollinated mainly by glossophagine bats (_Glossophaga soricina_ and _Anoura geoffroyi_). Three non-glossophagine bats (_Phyllostomus discolor_, _Vampyrops lineatus_ and _Carollia perspicillata_) and two short probosisced hawk moths (_Erinyis ello_ and _Pseudosphinx tetrio_) may also act as occasional pollinators. _Caryocar brasiliense_ is self-compatible although it sets significantly more fruits when crossed than when selfed. The natural fruit set (fruit/flower ratio) and seed set (seed/ovule ratio) are 3.1\% and 1.0\% respectively. Most of the fruits and seeds are formed through the action of the flower visitors, despite the fact that about 20\% of the non-visited flowers receive self pollen on at least one stigma.},

```


**Tool Call: Search files for regex `gribel1993a|collevatti2009`**
Status: Completed

No matches found

**Tool Call: Read file `dissertação/main.typ` (lines 56-82)**
Status: Completed

```9. Trabalho final/dissertação/main.typ
    56	//#pagebreak()
    57	
    58	// Início do Texto
    59	
    60	// Título, disciplina e autores
    61	#text(size:10pt, title())
    62	*Discente*: \
    63	#context document.author.join(", ")\
    64	*Orientadoras*: \
    65	#context orientadores.join("
    66	")
    67	
    68	= Resumo
    69	Rasters de uso e cobertura do solo da coleção histórica (1985-2025) na resolução 30m para a região de Pontinha (Caetanópolis e Paraopeba) foram obtidos, e script no R para calcular métricas da paisagem já operacional.
    70	Imagens de satélite em resolução 3m estão disponíveis e Modelos de Classificação de Uso e Cobertura de solo para classifica-las já estão operacionais, mas sendo necessário ajustes para melhorar o resultado.
    71	Minha pergunta inicial era como as diferentes governanças na área de estudo influenciaram na LUCC, fragmentação e entrega de serviços ecossistêmicos (comparando território efetivamente ocupado e território total do quilombo, bem como outras áreas do município).
    72	Ainda não sei muito bem como avaliar a LUCC. Para a avaliação de serviços ecossistêmicos, analisei a suite de modelos InVEST, mas não senti que os modelos não apresentam muita relevância para a comunidade (exceto modelos de avaliação de risco e geração de cenário, que não estão ligados a serviços ecossistêmicos).
    73	Dessa maneira, recentemente tenho pensado em modelar a conectividade funcional da paisagem para morcegos nectarívoros, o que acredito ser mais relevante para pontinha, com foco em avaliar a resiliência da cadeia produtiva e manutenção das práticas tradicionais, e realizar a co-criação de cenários com a comunidade.
    74	
    75	#set heading(numbering: "1.1.") // ta aqui para não contar como página
    76	
    77	#line(length: 100%, stroke: 0.3pt)
    78	
    79	
    80	#outline(depth: 2)
    81	#pagebreak()
    82	

```


## Assistant

<thinking>
I need to add gribel1993a to the main refs.bib, since it only appears in the Slides file, and maybe collevatti2009 as well. I'll copy the full entry, so I'm checking lines 439–455 for how it ends, likely with the langid, file, and closing brace. I'll write the entry without the file field.

I'm now looking into the Brazilian legal framework for the introduction, which means listing the policy documents I'll need bibliography entries for. I'll check how Typst's bibliography handles a legislation entry type, since I'm not sure hayagriva maps it.

I'm checking whether hayagriva supports a legislation entry type, and since I'm not sure it does, I'll use `@misc` for the decrees and laws instead. For the SDG 15 reference I'll cite the 2015 UN Agenda 2030 document, adopted as A/RES/70/1. I'm also weighing whether to add the Kunming-Montreal framework, but the user's research only covered the constitutional and decree basis, so I'll stick to that.

I'm checking whether the pequi protection law's current text still includes the compensatory planting rule, since only the first articles of the updated version have been confirmed so far.

I'm settling on a new title that reflects the narrower scope, replacing the old one about land-use change and ecosystem services with one centered on apparent stability, structural reorganization, pollination implications, and public policy.

I'm drafting the abstract now, with the key numbers: landscape area, forest and savanna shares over time, persistent forest, patch counts and sizes, and the silviculture increase. I'll write it in Portuguese and add an English version.

Next I'm covering the abstract and the introduction: after the Resumo heading I'll add the Palavras-chave and an English Abstract, then revise the pollinator paragraph, add a policy paragraph, and add a short public-policy section to the Discussion.

I'm checking the legal basis for the Pontinha regularization, and the slides say the INCRA process has been stalled for over 20 years, so I'll phrase it that way rather than state a specific start year.

I'm now noting the INCRA regularization has stalled for over two decades, then checking Minas Gerais Law 21.147/2014, which defines traditionally occupied territories including quilombolas and covers territorial, social, environmental, and economic rights. I'll also compare the territory's 12.4 thousand hectares in the CAR with the 1,182 hectares actually occupied, and keep in mind that the analysis covers the whole landscape rather than the territory alone, which the discussion already acknowledges. Finally I'm listing the bibliography entries to add, starting with gribel1993a and a 2003 decree.

I'm listing the remaining bibliography entries: the 2023 decree, the 1992 Minas Gerais law (noting its text has been updated), the 2014 state law, the 2015 UN Agenda 2030, and the constitutional article 68 of the ADCT. I'm leaning against adding the ILO Convention 169 entry, since it isn't central to the argument.

I'm checking how the bibliography entries should be formatted, giving the decrees and state laws an institutional author like "Brasil" and including the constitutional article and the 2030 Agenda with their official links.

Next I'm drafting the pollinator paragraph of the introduction, describing the pequi's main pollinators, the bats that feed on nectar, and the occasional visitors that also contribute.

I'm working out the pollinator details for the introduction: the pequi's main bat pollinators and the other visitors that have been documented, including a note that the dwarf subspecies has different pollinators, so I still need to confirm which subspecies occurs at Pontinha.

I'm settling on how to word the pollinator point: the study's bat focus follows from bats being the main documented pollinators of the pequi in central Cerrado, even though the local subspecies at Pontinha hasn't been confirmed yet.

I'm tying the pollinator point to the discussion, noting that the pollen-dispersal citation covers only short distances. I also need to revise the discussion paragraph on pequi pollination and connectivity, since it currently attributes the short-distance dispersal to bats alone, and then add a public-policy subsection before the limitations. Its first item will be land regularization: the territory covers about 12.4 thousand hectares, but only 1,182 are occupied, and the INCRA process has stalled for over two decades.

I'm now thinking through how the public-policy subsection should treat the land-regularization question, since the study's whole-landscape analysis can't be split by territory. The regularization is still pending, so I'll tie the timing of forest loss to that gap and keep the claim tentative, and I'll check the Aquilomba Brasil axes on land access and productive inclusion, with the pequi extraction chain as a possible example.

I'm now checking the 1992 Minas Gerais law, which protects individual pequi trees and allows them to be cut for public utility or in already-altered rural areas, with compensatory planting or payment to Pró-Pequi. That law targets trees rather than the patches and matrix that sustain pollinators, so compensatory planting alone wouldn't restore connectivity, though I'd need to present that as an inference. The higher suppression rate in regenerating forest, 11.0 versus 2.7 percent, also belongs in this discussion.

I'm adding the Decreto 4.887/2003 and Decreto 11.447/2023 entries along with the Minas Gerais laws and the 2030 Agenda, each with its official link. I also need to rework the discussion on pequi pollination to say bats are the main but not only pollinators, and add a public-policy subsection that links land regularization and the 1992 tree-protection law to what the landscape results show.

I'm now updating the Resumo in main.typ and the document title metadata, and then I'll write out the changes.

As normas dos slides estão verificadas, e vou copiar a chave `gribel1993a` para o principal, pois só existe no refs.bib dos slides.


</thinking>

**Tool Call: tail -c 300 refs.bib; echo; echo ----; printf '%s\n' '' '@article{gribel1993a,' '  title = {Pollination Ecology of {{Caryocar}} Brasiliense ({{Caryocaraceae}}) in {{Central Brazil}} Cerrado Vegetation},' '  author = {Gribel, Rog{\'e}rio and Hay, John D.},' '  date = {1993-05},' '  journaltitle = {Journal of Tropical Ecology},' '  volume = {9},' '  number = {2},' '  pages = {199--211},' '  doi = {10.1017/S0266467400007173},' '  url = {https://doi.org/10.1017/S0266467400007173},' '  langid = {english}' '}' '' '@misc{brasil1988,' '  author = {{Brasil}},' '  title = {Constitui{\c c}{\~a}o da Rep{\'u}blica Federativa do Brasil de 1988: Ato das Disposi{\c c}{\~o}es Constitucionais Transit{\'o}rias, art. 68},' '  date = {1988-10-05},' '  url = {https://www.planalto.gov.br/ccivil_03/constituicao/constituicao.htm},' '  langid = {portuguese}' '}' '' '@misc{brasil2003,' '  author = {{Brasil}},' '  title = {Decreto n{\textordmasculine} 4.887, de 20 de novembro de 2003: regulamenta o procedimento para identifica{\c c}{\~a}o, reconhecimento, delimita{\c c}{\~a}o, demarca{\c c}{\~a}o e titula{\c c}{\~a}o das terras ocupadas por remanescentes das comunidades dos quilombos},' '  date = {2003-11-20},' '  url = {https://www.planalto.gov.br/ccivil_03/decreto/2003/d4887.htm},' '  langid = {portuguese}' '}' '' '@misc{brasil2023,' '  author = {{Brasil}},' '  title = {Decreto n{\textordmasculine} 11.447, de 21 de mar{\c c}o de 2023: institui o Programa Aquilomba Brasil e o seu Comit{\^e} Gestor},' '  date = {2023-03-21},' '  url = {https://www.planalto.gov.br/ccivil_03/_ato2023-2026/2023/decreto/d11447.htm},' '  langid = {portuguese}' '}' '' '@misc{mg2014,' '  author = {{Minas Gerais}},' '  title = {Lei n{\textordmasculine} 21.147, de 14 de janeiro de 2014: institui a pol{\'i}tica estadual para o desenvolvimento sustent{\'a}vel dos povos e comunidades tradicionais de Minas Gerais},' '  date = {2014-01-14},' '  url = {https://www.almg.gov.br/legislacao-mineira/texto/LEI/21147/2014/atualizado},' '  langid = {portuguese}' '}' '' '@misc{mg1992,' '  author = {{Minas Gerais}},' '  title = {Lei n{\textordmasculine} 10.883, de 2 de outubro de 1992: declara de preserva{\c c}{\~a}o permanente, de interesse comum e imune de corte, no Estado de Minas Gerais, o pequizeiro (\emph{Caryocar brasiliense})},' '  date = {1992-10-02},' '  url = {https://www.almg.gov.br/legislacao-mineira/texto/LEI/10883/1992/atualizado},' '  langid = {portuguese}' '}' '' '@misc{onu2015,' '  author = {{Organiza{\c c}{\~a}o das Na{\c c}{\~o}es Unidas}},' '  title = {Transformando nosso mundo: a Agenda 2030 para o Desenvolvimento Sustent{\'a}vel (A/RES/70/1)},' '  date = {2015-09-25},' '  url = {https://sdgs.un.org/2030agenda},' '  langid = {portuguese}' '}' >> refs.bib; echo appended**
Status: Failed

The terminal command could not be approved because terminal does not allow shell substitutions or interpolations in permission-protected commands. Forbidden examples include $VAR, ${VAR}, $(...), backticks, $((...)), <(...), and >(...). Resolve those values before calling terminal, or ask the user for the literal value to use.

## Assistant

<thinking>
I'm going to read the end of refs.bib, starting from line 464, to see the last entries before deciding how to append.


</thinking>

O terminal recusou o comando. Adiciono as referências pelo editor de arquivos.

**Tool Call: wc -l refs.bib**
Status: Completed

```
464 refs.bib
```

**Tool Call: Read file `dissertação/refs.bib` (lines 462-464)**
Status: Completed

```9. Trabalho final/dissertação/refs.bib
   462	  langid = {english},
   463	  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/MS9MHAKB/Vitorino et al. - 2020 - Landscape and Climate Influence the Patterns of Genetic Diversity and Inbreeding in Cerrado Plant Sp.pdf}
   464	}

```


## Assistant

<thinking>
I'm going to append the new reference entries via an edit on the last lines of the bib file, matching the ending after the Cerrado Plant entry so the replacement is unique. Next I'm deciding which references to add, leaning toward brasil2003, brasil2023, mg2014, mg1992, and onu2015.

I'm weighing whether to add the ADCT article 68 or the OIT 169 convention, and leaning toward skipping both to keep the list short. I'm also settling on how to write the author field: double braces should be fine for the Brazilian government entries, and I'll use plain UTF-8 characters rather than LaTeX accent escapes.


</thinking>

**Tool Call: dissertação/refs.bib**
Status: Completed

Diff: 9. Trabalho final/dissertação/refs.bib
```
@article{lausch2015,
  title = {Understanding and Quantifying Landscape Structure – {{A}} Review on Relevant Process Characteristics, Data Models and Landscape Metrics},
  author = {Lausch, Angela and Blaschke, Thomas and Haase, Dagmar and Herzog, Felix and Syrbe, Ralf-Uwe and Tischendorf, Lutz and Walz, Ulrich},
  date = {2015-01},
  journaltitle = {Ecological Modelling},
  shortjournal = {Ecol. Model.},
  volume = {295},
  pages = {31--41},
  issn = {03043800},
  doi = {10.1016/j.ecolmodel.2014.08.018},
  url = {https://linkinghub.elsevier.com/retrieve/pii/S0304380014003974},
  urldate = {2026-08-24},
  abstract = {For quantifying and modelling of landscape patterns, the patch matrix model (PMM) and the gradient model (GM) are fundamental concepts of landscape ecology. While the PMM model has been the backbone for our advances in landscape ecology, it may also hamper truly universal insights into process–pattern relationships.},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/2RKNZJ75/Lausch et al. - 2015 - Understanding and quantifying landscape structure – A review on relevant process characteristics, da.pdf}
}
@dataset{hijmans2020,
  title = {Terra: {{Spatial Data Analysis}}},
  shorttitle = {Terra},
  author = {Hijmans, Robert J. and Brown, Andrew and Barbosa, A. Márcia and Cordano, Emanuele and Dyba, Krzysztof},
  date = {2020-03-20},
  pages = {1.9-50},
  publisher = {Comprehensive R Archive Network},
  doi = {10.32614/CRAN.package.terra},
  url = {https://CRAN.R-project.org/package=terra},
  urldate = {2026-11-16},
  abstract = {Methods for spatial data analysis with vector (points, lines, polygons) and raster (grid) data. Methods for vector data include geometric operations such as intersect and buffer. Raster methods include local, focal, global, zonal and geometric operations. The predict and interpolate methods facilitate the use of regression type (interpolation, machine learning) models for spatial prediction, including with satellite remote sensing data. Processing of very large files is supported. See the manual and tutorials on {$<$}https://rspatial.org/{$>$} to get started.},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/FVKFRN7M/Hijmans et al. - 2020 - terra Spatial Data Analysis.pdf}
}
@article{morales2026,
  title = {Apparent {{Forest}}‐{{Cover Stability Conceals Structural}} and {{Functional Landscape Reorganization}} in a {{Human}}‐{{Modified Atlantic Forest}}–{{Cerrado Ecotone}}},
  author = {Morales, Milton Vinícius and Valente, Roberta Averna},
  date = {2026-06},
  journaltitle = {Journal of Biogeography},
  shortjournal = {J. Biogeogr.},
  volume = {53},
  number = {6},
  pages = {e70272},
  issn = {0305-0270, 1365-2699},
  doi = {10.1111/jbi.70272},
  url = {https://onlinelibrary.wiley.com/doi/10.1111/jbi.70272},
  urldate = {2026-10-21},
  abstract = {Aim: To evaluate how long-term forest turnover reshapes habitat structure and functional connectivity in a human-modified Atlantic Forest–Cerrado ecotone landscape. Location: Sarapuí River Basin, southeastern Brazil. Taxon: Native forest vegetation and forest-dependent taxa of the Atlantic Forest–Cerrado ecotone. Methods: Land-use and land-cover (LULC) maps from 1986 to 2021 were analysed to quantify forest persistence, loss and regeneration dynamics. Forest-cover transitions were integrated with structural landscape metrics describing patch area, shape complexity and isolation to evaluate habitat reorganization through time. Functional connectivity was assessed using the graphbased Probability of Connectivity (PC) metric combined with network analysis, modularity-based clustering and connectivity surface interpolation to identify connectivity gradients and hotspot subnetworks.},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/P6R7AGZ5/Morales e Valente - 2026 - Apparent Forest‐Cover Stability Conceals Structural and Functional Landscape Reorganization in a Hum.pdf;/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/QE6IM5V8/jbi70272-sup-0001-tables1-s2-figures1-s18.docx}
}
@article{clark2020,
  title = {Sustainability {{Science}}: {{Toward}} a {{Synthesis}}},
  shorttitle = {Sustainability {{Science}}},
  author = {Clark, William C. and Harley, Alicia G.},
  date = {2020-10-17},
  journaltitle = {Annual Review of Environment and Resources},
  shortjournal = {Annu. Rev. Environ. Resour.},
  volume = {45},
  number = {1},
  pages = {331--386},
  issn = {1543-5938, 1545-2050},
  doi = {10.1146/annurev-environ-012420-043621},
  url = {https://www.annualreviews.org/doi/10.1146/annurev-environ-012420-043621},
  urldate = {2025-12-02},
  abstract = {This review synthesizes diverse approaches that researchers have brought to bear on the challenge of sustainable development. We construct an integrated framework highlighting the union set of elements and relationships that those approaches have shown to be useful in explaining nature–society interactions in multiple contexts. Compelling evidence has accumulated that those interactions should be viewed as a globally interconnected, complex adaptive system in which heterogeneity, nonlinearity, and innovation play formative roles. The long-term evolution of that system cannot be predicted but can be understood and partially guided through dynamic interventions. Research has identified six capacities necessary to support such interventions in guiding development pathways toward sustainability. These are capacities to (a) measure sustainable development, (b) promote equity, (c) adapt to shocks and surprises, (d ) transform the system into more sustainable development pathways, (e) link knowledge with action, and ( f ) devise governance arrangements that allow people to work together in exercising the other capacities.},
  langid = {english},
  keywords = {na fila,revisão},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/VD8HXWD4/eg45_clark_harley_supmat.pdf;/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/Y7MDFPVW/Clark e Harley - 2020 - Sustainability Science Toward a Synthesis.pdf}
}
@article{haider2018,
  title = {The Undisciplinary Journey: Early-Career Perspectives in Sustainability Science},
  shorttitle = {The Undisciplinary Journey},
  author = {Haider, L. Jamila and Hentati-Sundberg, Jonas and Giusti, Matteo and Goodness, Julie and Hamann, Maike and Masterson, Vanessa A. and Meacham, Megan and Merrie, Andrew and Ospina, Daniel and Schill, Caroline and Sinare, Hanna},
  date = {2018-01},
  journaltitle = {Sustainability Science},
  shortjournal = {Sustain. Sci.},
  volume = {13},
  number = {1},
  pages = {191--204},
  issn = {1862-4065, 1862-4057},
  doi = {10.1007/s11625-017-0445-1},
  url = {http://link.springer.com/10.1007/s11625-017-0445-1},
  urldate = {2026-05-03},
  langid = {english},
  keywords = {lido},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/TW92TVAB/Haider et al. - 2018 - The undisciplinary journey early-career perspectives in sustainability science.pdf}
}
@book{ehrlich1982,
  title = {Extinction: The Causes and Consequences of the Disappearance of Species},
  shorttitle = {Extinction},
  author = {Ehrlich, Paul and Ehrlich, A.},
  date = {1982},
  publisher = {Gollancz},
  location = {London},
  isbn = {978-0-575-03114-2},
  langid = {english},
  pagetotal = {305},
  keywords = {citado_modelo_dissertação,lido}
}

@article{peng2023,
  title = {Ecosystem Services Research: {{From}} Golden Era to next Crossing},
  shorttitle = {Ecosystem Services Research},
  author = {Peng, Jian and Xia, Pei and Liu, Yanxu and Xu, Zihan and Zheng, Huining and Lan, Tianhan and Yu, Shuying},
  date = {2023-03},
  journaltitle = {Transactions in Earth, Environment, and Sustainability},
  shortjournal = {Trans. Earth Environ. Sustain.},
  volume = {1},
  number = {1},
  pages = {9--19},
  issn = {2754-124X, 2754-124X},
  doi = {10.1177/2754124X231165935},
  url = {https://journals.sagepub.com/doi/10.1177/2754124X231165935},
  urldate = {2026-06-24},
  abstract = {Ecosystem services has been widely explored in various theoretical or practical studies since its emergence more than 20\,years ago. The two big issues in the past golden era of ecosystem services research were: ecosystem services valuing and ecosystem services trade-offs. We analyzed advantages of ecosystem services in promoting the attention that government and the public pay to the natural capital and the management of ecosystem services, together with summarizing the shortcomings. It was found that ecosystem services valuing made the public aware of the importance of natural capital from an economic perspective, while ecosystem services trade-offs highlighted the relationship between various ecosystem services from an ecological perspective, which could be better applied to ecosystem services-based ecosystem management. With an increasing number of papers focusing on ecosystem services flows, it is believed that ecosystem services flows integrating ecology, economy, sociology and geography disciplines will become a new key direction after ecosystem services valuing and trade-offs. To further promote the study of ecosystem services flows that link human and nature within geographical context, we need to focus on the value of ecosystem services flows with payment and benefit accounting, the relationship of ecosystem services flows by trade-off and synergy analysis, and the direction of ecosystem services flows by spatial and temporal assessment. In addition, a more efficient and widely recognized method is also essential for the development of quantifying ecosystem services flow. This study contributes to understanding the development stage of ecosystem services research and highlights the importance of ecosystem services flow research.},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/SR5SLYTI/Peng et al. - 2023 - Ecosystem services research From golden era to next crossing.pdf}
}
@article{costanza1997,
  title = {The Value of the World's Ecosystem Services and Natural Capital},
  author = {Costanza, Robert and family=Arge, given=Ralph, prefix=d', useprefix=true and De Groot, Rudolf and Farber, Stephen and Grasso, Monica and Hannon, Bruce and Limburg, Karin and Naeem, Shahid and O'Neill, Robert V. and Paruelo, Jose and Raskin, Robert G. and Sutton, Paul and Van Den Belt, Marjan},
  date = {1997-05},
  journaltitle = {Nature},
  volume = {387},
  number = {6630},
  pages = {253--260},
  issn = {0028-0836, 1476-4687},
  doi = {10.1038/387253a0},
  url = {https://www.nature.com/articles/387253a0},
  urldate = {2026-09-01},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/R2DRM4W3/Costanza e Limburg - 1997 - The value of the world's ecosystem services and natural capital.pdf}
}
@article{assis2023,
  title = {Linking Landscape Structure and Ecosystem Service Flow},
  author = {Assis, Julia C. and Hohlenwerger, Camila and Metzger, Jean Paul and Rhodes, Jonathan R. and Duarte, Gabriela T. and Da Silva, Rafaela A. and Boesing, Andrea Larissa and Prist, Paula R. and Ribeiro, Milton Cezar},
  date = {2023-08},
  journaltitle = {Ecosystem Services},
  shortjournal = {Ecosyst. Serv.},
  volume = {62},
  pages = {101535},
  issn = {22120416},
  doi = {10.1016/j.ecoser.2023.101535},
  url = {https://linkinghub.elsevier.com/retrieve/pii/S221204162300027X},
  urldate = {2026-06-24},
  abstract = {Despite advances in understanding the effects of landscape structure on ecosystem services (ES), many challenges related to these complex spatial interactions remain. In particular, the integration of landscape effects on different components of the service provision chain (supply, demand, and flow) remains poorly understood and conceptualized. Here we propose a theoretical framework to further explore how the spatial flow of ES can vary according to landscape structure (i.e. composition and configuration) emphasizing the role played by the configuration of supply, demand, and neutral areas, as well as individual characteristics of ES (e.g., service rivalry). For this, we expand the discussion on how landscape changes can affect ES flows and propose a theoretical representation of ES flows variation led by different supply-demand ratios. Additionally, we expand this discussion by integrating the potential effects of neutral areas in the landscape as well as of supply/demand spatial overlap. This novel approach links the spatial arrangement (e.g. fragmentation, network complexity, matrix resistance) usually captured by landscape metrics, and ratios of ES supply and demand areas to potential effects on spatial flows of ES. We discuss the application of this model using widely studied ES, such as pollination, pest control by natural enemies, and microclimate regulation. Finally, we propose a research agenda to connect the presented ideas with other prominent research topics that must be further developed to support landscape management targeting ES provision. The prominence of ES science calls for contributions such as this to give the scientific community the opportunity to reflect on the underlying mechanisms of ES and avoid oversimplified spatial assessments.},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/7A9HGTP8/Assis et al. - 2023 - Linking landscape structure and ecosystem service flow.pdf}
}
@article{dearaujofonseca2025,
  title = {The Importance of Indigenous Territories for the Provision of Ecosystem Services: {{A}} Case Study in the {{Brazilian Cerrado-Amazon Transition}}},
  shorttitle = {The Importance of Indigenous Territories for the Provision of Ecosystem Services},
  author = {De Araujo Fonseca, Fernanda Nunes and Da Cunha Bustamante, Mercedes Maria},
  date = {2025-04},
  journaltitle = {Ecosystem Services},
  shortjournal = {Ecosyst. Serv.},
  volume = {72},
  pages = {101706},
  publisher = {Elsevier BV},
  issn = {2212-0416},
  doi = {10.1016/j.ecoser.2025.101706},
  url = {https://linkinghub.elsevier.com/retrieve/pii/S2212041625000105},
  urldate = {2025-07-18},
  abstract = {Ecosystem services (ES) modeling has become an essential tool for assessing the spatial distribution of nature’s benefits to people and supporting decision-making in environmental conservation. By integrating biophysical, ecological, and socio-economic data, ES models provide valuable insights into how landscapes sustain key services such as water regulation, carbon storage, and biodiversity maintenance. This study investigates the role of Indigenous Lands (ILs) in providing ES in the Brazilian Cerrado-Amazon transition, a region under intense pressure from the conversion of native vegetation to agriculture and livestock production. Using InVEST models at the watershed scale, we quantified ES related to water supply, erosion control, habitat quality, and terrestrial carbon storage, focusing on the contribution of ILs to these services. Spatial autocorrelation analyses, including the Local Indicators of Spatial Association (LISA) index, were applied to identify significant patterns of contribution from sub-watersheds overlapping ILs. The results indicate that, although ILs cover only 4\% of the Cerrado biome, they are crucial for the provision of ES, particularly those related to biodiversity and climate regulation. This research highlights the importance of ILs as protected areas that integrate Indigenous traditional knowledge with biodiversity conservation and ES provision, both of which are essential for regional economies. Public policies must recognize the reciprocal contributions between Indigenous peoples and nature, ensuring land rights and effectively protecting these territories.},
  langid = {english},
  keywords = {citado_modelo_dissertação,Comunidades tradicionais,economics,indígenas,na fila,Quilombolas,Serviços ecossistémicos},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/MCPAX6YT/De Araujo Fonseca e Da Cunha Bustamante - 2025 - The importance of indigenous territories for the provision of ecosystem services A case study in th.pdf}
}

@book{berkes2003,
  title = {Navigating {{Social-Ecological Systems}}: {{Building Resilience}} for {{Complexity}} and {{Change}}},
  author = {Berkes, Fikret and Colding, Johan and Folke, Carl},
  date = {2003},
  isbn = {978-0-511-07355-7},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/9ZPGHXKI/Berkes et al. - NAVIGATING SOCIAL-ECOLOGICAL SYSTEMS Building Resilience for Complexity and Change.pdf}
}
@article{wang2022,
  title = {Machine Learning in Modelling Land-Use and Land Cover-Change ({{LULCC}}): {{Current}} Status, Challenges and Prospects},
  shorttitle = {Machine Learning in Modelling Land-Use and Land Cover-Change ({{LULCC}})},
  author = {Wang, Junye and Bretz, Michael and Dewan, M. Ali Akber and Delavar, Mojtaba Aghajani},
  date = {2022-05},
  journaltitle = {Science of The Total Environment},
  shortjournal = {Sci. Total Environ.},
  volume = {822},
  pages = {153559},
  publisher = {Elsevier BV},
  issn = {0048-9697},
  doi = {10.1016/j.scitotenv.2022.153559},
  url = {https://linkinghub.elsevier.com/retrieve/pii/S0048969722006519},
  urldate = {2025-07-22},
  langid = {english},
  keywords = {Land Cover Change,land use,Machine Learning},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/8ZXVVCN3/Wang et al. - 2022 - Machine learning in modelling land-use and land cover-change (LULCC) Current status, challenges and.pdf}
}
@article{bezerra2025,
  title = {{{BRValuation}}: A Systematic Comparison of Ecosystem Services across {{Brazilian}} Biomes and Ecosystems},
  shorttitle = {{{BRValuation}}},
  author = {Bezerra, Luis Artur Valões and Garcez, Danielle Sequeira and Campos Da Silva, Matheus and Gurgel-Lourenço, Ronaldo César and Pinto, Leonardo Mesquita and Valentim, Gabriela Alves and Batista, Lucas Barreto and Avelar, Virna Sena and Siqueira, Wanda Letícia Xavier and Loiola, Silmara Costa and Rossi, Sergio and Gaspar De Freitas, Joana and Sánchez-Botero, Jorge Iván},
  date = {2025-09},
  journaltitle = {Environmental Development},
  shortjournal = {Environ. Dev.},
  volume = {56},
  pages = {101279},
  issn = {22114645},
  doi = {10.1016/j.envdev.2025.101279},
  url = {https://linkinghub.elsevier.com/retrieve/pii/S2211464525001459},
  urldate = {2025-09-03},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/D2L7MCXG/Bezerra et al. - 2025 - BRValuation a systematic comparison of ecosystem services across Brazilian biomes and ecosystems.pdf}
}
@article{costanza2017,
  title = {Twenty Years of Ecosystem Services: {{How}} Far Have We Come and How Far Do We Still Need to Go?},
  shorttitle = {Twenty Years of Ecosystem Services},
  author = {Costanza, Robert and De Groot, Rudolf and Braat, Leon and Kubiszewski, Ida and Fioramonti, Lorenzo and Sutton, Paul and Farber, Steve and Grasso, Monica},
  date = {2017-12},
  journaltitle = {Ecosystem Services},
  shortjournal = {Ecosyst. Serv.},
  volume = {28},
  pages = {1--16},
  issn = {22120416},
  doi = {10.1016/j.ecoser.2017.09.008},
  url = {https://linkinghub.elsevier.com/retrieve/pii/S2212041617304060},
  urldate = {2026-05-25},
  abstract = {It has been 20 years since two seminal publications about ecosystem services came out: an edited book by Gretchen Daily and an article in Nature by a group of ecologists and economists on the value of the world’s ecosystem services. Both of these have been very highly cited and kicked off an explosion of research, policy, and applications of the idea, including the establishment of this journal. This article traces the history leading up to these publications and the subsequent debates, research, institutions, policies, on-the-ground actions, and controversies they triggered. It also explores what we have learned during this period about the key issues: from definitions to classification to valuation, from integrated modelling to public participation and communication, and the evolution of institutions and governance innovation. Finally, it provides recommendations for the future. In particular, it points to the weakness of the mainstream economic approaches to valuation, growth, and development. It concludes that the substantial contributions of ecosystem services to the sustainable wellbeing of humans and the rest of nature should be at the core of the fundamental change needed in economic theory and practice if we are to achieve a societal transformation to a sustainable and desirable future.},
  langid = {english},
  keywords = {lido},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/9S5E9L8B/Costanza et al. - 2017 - Twenty years of ecosystem services How far have we come and how far do we still need to go.pdf}
}
@article{xie2008,
  title={Expert knowledge based valuation method of ecosystem services in China},
  author={Xie, Gao-di and Zhen, Lin and Lu, Chun-Xia and Xiao, Yu and Chen, Cao},
  journal={Journal of natural resources},
  volume={23},
  number={5},
  pages={911--919},
  year={2008}
}
@article{borjeson2006,
  title = {Scenario Types and Techniques: {{Towards}} a User's Guide},
  shorttitle = {Scenario Types and Techniques},
  author = {Börjeson, Lena and Höjer, Mattias and Dreborg, Karl-Henrik and Ekvall, Tomas and Finnveden, Göran},
  date = {2006-09},
  journaltitle = {Futures},
  volume = {38},
  number = {7},
  pages = {723--739},
  issn = {00163287},
  doi = {10.1016/j.futures.2005.12.002},
  url = {https://linkinghub.elsevier.com/retrieve/pii/S0016328705002132},
  urldate = {2026-09-11},
  abstract = {Various scenario typologies have been suggested in attempts to make the field of futures studies easier to overview. Our typology is based on the scenario user’s need to know what will happen, what can happen, and/or how a predefined target can be achieved. We discuss the applicability of various generating, integrating and consistency techniques for developing scenarios that provide the required knowledge. The paper is intended as a step towards a guide as to how scenarios can be developed and used.},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/2CB9NALI/Börjeson et al. - 2006 - Scenario types and techniques Towards a user's guide.pdf}
}

@article{syrbe2012,
  title = {Spatial Indicators for the Assessment of Ecosystem Services: {{Providing}}, Benefiting and Connecting Areas and Landscape Metrics},
  shorttitle = {Spatial Indicators for the Assessment of Ecosystem Services},
  author = {Syrbe, Ralf-Uwe and Walz, Ulrich},
  date = {2012-10},
  journaltitle = {Ecological Indicators},
  shortjournal = {Ecol. Indic.},
  volume = {21},
  pages = {80--88},
  issn = {1470160X},
  doi = {10.1016/j.ecolind.2012.02.013},
  url = {https://linkinghub.elsevier.com/retrieve/pii/S1470160X12000593},
  urldate = {2026-08-27},
  abstract = {The ecosystem services approach is an established framework for the balanced evaluation of ecological, economic and social landscape resources. It promotes functional synergies (win–win situations) as well as trade-offs among various benefits resulting from ecosystem processes. Spatial aspects of heterogeneity and configuration play a major role in maintaining biodiversity and ecosystem services and hence in human wellbeing. Cultural artifacts also contribute to landscape functionality. Because of the underlying areal aspects, an additional term, landscape service has been proposed and is increasingly used (Termorshuizen and Opdam, 2009). We take a particular interest in spatial aspects of this framework and the optimization of trade-offs between landscape services.},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/H84LLQCP/Syrbe e Walz - 2012 - Spatial indicators for the assessment of ecosystem services Providing, benefiting and connecting ar.pdf}
  }

@article{metzger2021,
  title = {Considering Landscape-Level Processes in Ecosystem Service Assessments},
  author = {Metzger, Jean Paul and Villarreal-Rosas, Jaramar and Suárez-Castro, Andrés F. and López-Cubillos, Sofía and González-Chaves, Adrian and Runting, Rebecca K. and Hohlenwerger, Camila and Rhodes, Jonathan R.},
  date = {2021-11},
  journaltitle = {Science of The Total Environment},
  shortjournal = {Sci. Total Environ.},
  volume = {796},
  pages = {149028},
  issn = {00489697},
  doi = {10.1016/j.scitotenv.2021.149028},
  url = {https://linkinghub.elsevier.com/retrieve/pii/S0048969721041000},
  urldate = {2026-05-16},
  langid = {english},
  keywords = {paisagem},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/G8J4IGW7/1-s2.0-S0048969721041000-mmc1.docx;/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/ZNPT6WNJ/Metzger et al. - 2021 - Considering landscape-level processes in ecosystem service assessments.pdf}
}
@article{le2025,
  title = {High Spatial Resolution Crop Type and Land Use Land Cover Classification without Labels: {{A}} Framework Using Multi-Temporal {{PlanetScope}} Images and Variational {{Bayesian Gaussian}} Mixture Model},
  shorttitle = {High Spatial Resolution Crop Type and Land Use Land Cover Classification without Labels},
  author = {Le, Minh Tri and Tran, Khuong H. and Dao, Phuong D. and El-Askary, Hesham and Ha, Tuyen V. and Park, Taejin},
  date = {2025-12},
  journaltitle = {Science of Remote Sensing},
  shortjournal = {Sci. Remote Sens.},
  volume = {12},
  pages = {100264},
  issn = {26660172},
  doi = {10.1016/j.srs.2025.100264},
  url = {https://linkinghub.elsevier.com/retrieve/pii/S2666017225000707},
  urldate = {2026-07-31},
  langid = {english},
  keywords = {unsupervisioned},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/7PPKZC7D/1-s2.0-S2666017225000707-mmc1(1).docx;/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/DGPU2D6H/Le et al. - 2025 - High spatial resolution crop type and land use land cover classification without labels A framework.pdf}
}
@article{scikit-learn,
  title={Scikit-learn: Machine Learning in {P}ython},
  author={Pedregosa, F. and Varoquaux, G. and Gramfort, A. and Michel, V.
          and Thirion, B. and Grisel, O. and Blondel, M. and Prettenhofer, P.
          and Weiss, R. and Dubourg, V. and Vanderplas, J. and Passos, A. and
          Cournapeau, D. and Brucher, M. and Perrot, M. and Duchesnay, E.},
  journal={Journal of Machine Learning Research},
  volume={12},
  pages={2825--2830},
  year={2011}
}
@article{souza2020,
  title = {Reconstructing {{Three Decades}} of {{Land Use}} and {{Land Cover Changes}} in {{Brazilian Biomes}} with {{Landsat Archive}} and {{Earth Engine}}},
  author = {Souza, Carlos M. and Z. Shimbo, Julia and Rosa, Marcos R. and Parente, Leandro L. and A. Alencar, Ane and Rudorff, Bernardo F. T. and Hasenack, Heinrich and Matsumoto, Marcelo and G. Ferreira, Laerte and Souza-Filho, Pedro W. M. and De Oliveira, Sergio W. and Rocha, Washington F. and Fonseca, Antônio V. and Marques, Camila B. and Diniz, Cesar G. and Costa, Diego and Monteiro, Dyeden and Rosa, Eduardo R. and Vélez-Martin, Eduardo and Weber, Eliseu J. and Lenti, Felipe E. B. and Paternost, Fernando F. and Pareyn, Frans G. C. and Siqueira, João V. and Viera, José L. and Neto, Luiz C. Ferreira and Saraiva, Marciano M. and Sales, Marcio H. and Salgado, Moises P. G. and Vasconcelos, Rodrigo and Galano, Soltan and Mesquita, Vinicius V. and Azevedo, Tasso},
  date = {2020-08-25},
  journaltitle = {Remote Sensing},
  shortjournal = {Remote Sens.},
  volume = {12},
  number = {17},
  pages = {2735},
  issn = {2072-4292},
  doi = {10.3390/rs12172735},
  url = {https://www.mdpi.com/2072-4292/12/17/2735},
  urldate = {2026-07-31},
  abstract = {Brazil has a monitoring system to track annual forest conversion in the Amazon and most recently to monitor the Cerrado biome. However, there is still a gap of annual land use and land cover (LULC) information in all Brazilian biomes in the country. Existing countrywide efforts to map land use and land cover lack regularly updates and high spatial resolution time-series data to better understand historical land use and land cover dynamics, and the subsequent impacts in the country biomes. In this study, we described a novel approach and the results achieved by a multi-disciplinary network called MapBiomas to reconstruct annual land use and land cover information between 1985 and 2017 for Brazil, based on random forest applied to Landsat archive using Google Earth Engine. We mapped five major classes: forest, non-forest natural formation, farming, non-vegetated areas, and water. These classes were broken into two sub-classification levels leading to the most comprehensive and detailed mapping for the country at a 30 m pixel resolution. The average overall accuracy of the land use and land cover time-series, based on a stratified random sample of 75,000 pixel locations, was 89\% ranging from 73 to 95\% in the biomes. The 33 years of LULC change data series revealed that Brazil lost 71 Mha of natural vegetation, mostly to cattle ranching and agriculture activities. Pasture expanded by 46\% from 1985 to 2017, and agriculture by 172\%, mostly replacing old pasture fields. We also identified that 86 Mha of the converted native vegetation was undergoing some level of regrowth. Several applications of the MapBiomas dataset are underway, suggesting that reconstructing historical land use and land cover change maps is useful for advancing the science and to guide social, economic and environmental policy decision-making processes in Brazil.},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/7KQQK7ER/Souza et al. - 2020 - Reconstructing Three Decades of Land Use and Land Cover Changes in Brazilian Biomes with Landsat Arc.pdf}
}
@Article{landscapemetrics,
    title = {landscapemetrics: an open-source R tool to calculate
      landscape metrics},
    author = {Maximilian H.K. Hesselbarth and Marco Sciaini and
      Kimberly A. With and Kerstin Wiegand and Jakub Nowosad},
    journal = {Ecography},
    volume = {42},
    year = {2019},
    pages = {1648-1657},
  }
@article{chaplin-kramer2015a,
  title = {Degradation in Carbon Stocks near Tropical Forest Edges},
  author = {Chaplin-Kramer, Rebecca and Ramler, Ivan and Sharp, Richard and Haddad, Nick M. and Gerber, James S. and West, Paul C. and Mandle, Lisa and Engstrom, Peder and Baccini, Alessandro and Sim, Sarah and Mueller, Carina and King, Henry},
  date = {2015-12-18},
  journaltitle = {Nature Communications},
  shortjournal = {Nat. Commun.},
  volume = {6},
  number = {1},
  pages = {10158},
  issn = {2041-1723},
  doi = {10.1038/ncomms10158},
  url = {https://www.nature.com/articles/ncomms10158},
  urldate = {2026-06-28},
  abstract = {Abstract             Carbon stock estimates based on land cover type are critical for informing climate change assessment and landscape management, but field and theoretical evidence indicates that forest fragmentation reduces the amount of carbon stored at forest edges. Here, using remotely sensed pantropical biomass and land cover data sets, we estimate that biomass within the first 500\,m of the forest edge is on average 25\% lower than in forest interiors and that reductions of 10\% extend to 1.5\,km from the forest edge. These findings suggest that IPCC Tier 1 methods overestimate carbon stocks in tropical forests by nearly 10\%. Proper accounting for degradation at forest edges will inform better landscape and forest management and policies, as well as the assessment of carbon stocks at landscape and national levels.},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/C53KJQ6X/Chaplin-Kramer et al. - 2015 - Degradation in carbon stocks near tropical forest edges.pdf}
}
@book{ibge2021,
  title = {Bacias e divisões hidrográficas do Brasil},
  editor = {IBGE, Coordenação de Recursos Naturais e Estudos Ambientais},
  date = {2021-12-30},
  series = {Relatórios metodológicos (IBGE)},
  publisher = {Ibge},
  location = {Rio de Janeiro, RJ},
  abstract = {Divulgar os procedimentos metodológicos adotados para a elaboração da Base de Bacias Hidrográficas do Brasil - BHB250, na escala 1:250 000, em caráter inédito, e da Base da Divisão Hidrográfica Nacional - DHN250, compatível com a escala 1:250 000, as quais, em conjunto, apresentam, de maneira sistematizada, os recortes hidrográficos do País. As bases de dados geográficos trazidas ao público neste relatório metodológico possibilitam uma série de estudos e trabalhos relacionados à temática dos recursos hídricos. Além disso, a sua incorporação ao Quadro Geográfico de Referência para Produção, Análise e Disseminação de Estatísticas, divulgado pelo IBGE em 2019, permitirá a sua integração com outros dados e informações dos diversos aspectos ambientais e socioeconômicos, em recortes geográficos imprescindíveis para a gestão da água, aprimorando, dessa forma, as análises do território brasileiro. Assim sendo, o presente relatório metodológico descreve os procedimentos utilizados para a elaboração dessas bases de dados e a sua incorporação ao referido Quadro Geográfico. As bases apresentadas trazem ainda informações para a caracterização geral das bacias hidrográficas brasileiras, como a estimativa de população nelas residente, a disponibilidade hídrica e as estimativas do uso de água, contribuindo sobremaneira para a sistematização e a disseminação de estatísticas e indicadores relacionados à questão hídrica no Brasil.},
  isbn = {978-65-87201-80-1},
  langid = {brazilian},
  pagetotal = {160},
  keywords = {Bacias,Base,Brasil,classificação,divisão,Estatística - Brasil,Hidrográfica,hidrográficas,Nacional}
}
@phdthesis{amaral2018,
  author      = {Amaral, Tatiana Souza do},
  title       = {Efeito da estrutura da paisagem na diversidade genética neutra e adaptativa de {Caryocar} brasiliense {Camb.} ({Caryocaraceae})},
  school      = {Universidade Federal de Goiás},
  address     = {Goiânia},
  year        = {2018},
  pagetotal   = {166},
  type        = {Tese (Doutorado em Ecologia e Evolução)}
}
@article{collevatti2010,
  title = {Short-Distance Pollen Dispersal and High Self-Pollination in a Bat-Pollinated Neotropical Tree},
  author = {Collevatti, Rosane G. and Estolano, Raquel and Garcia, Silmara F. and Hay, John D.},
  date = {2010-07},
  journaltitle = {Tree Genetics \& Genomes},
  shortjournal = {Tree Genet. Genomes},
  volume = {6},
  number = {4},
  pages = {555--564},
  issn = {1614-2942, 1614-2950},
  doi = {10.1007/s11295-010-0271-4},
  url = {http://link.springer.com/10.1007/s11295-010-0271-4},
  urldate = {2026-09-22},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/GFN3QIJ7/Tese - Tatiana Souza do Amaral - 2018.pdf}
}
@article{dias2017,
  title = {ECOLOGIA DA POLINIZAÇÃO E TROCA DE POLINIZADORES DE CARYOCAR BRASILIENSE SUBSP. INTERMEDIUM (CARYOCARACEAE), EM ÁREA MERIDIONAL DO CERRADO},
  author = {Dias, Alan Bronzeri},
  date = {2017},
  langid = {portuguese},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/V2K9NENC/Dias - 2017 - ECOLOGIA DA POLINIZAÇÃO E TROCA DE POLINIZADORES DE CARYOCAR BRASILIENSE SUBSP. INTERMEDIUM (CARYOCA.pdf}
}
@article{aguiar2014,
  title = {Habitat Use and Movements of {{Glossophaga}} Soricina and {{Lonchophylla}} Dekeyseri ({{Chiroptera}}: {{Phyllostomidae}}) in a {{Neotropical}} Savannah},
  shorttitle = {Habitat Use and Movements of {{Glossophaga}} Soricina and {{Lonchophylla}} Dekeyseri ({{Chiroptera}}},
  author = {Aguiar, Ludmilla M.S. and Bernard, Enrico and Machado, Ricardo B.},
  date = {2014-06},
  journaltitle = {Zoologia (Curitiba)},
  shortjournal = {Zool. Curitiba},
  volume = {31},
  number = {3},
  pages = {223--229},
  issn = {1984-4670},
  doi = {10.1590/S1984-46702014000300003},
  url = {http://www.scielo.br/scielo.php?script=sci_arttext&pid=S1984-46702014000300003&lng=en&nrm=iso&tlng=en},
  urldate = {2026-09-22},
  abstract = {The greatest current threat to terrestrial fauna is continuous and severe landscape modification that destroys and degrades animal habitats. This rapid and severe modification has threatened species, local biological communities, and the ecological services that they provide, such as seed dispersal, insect predation, and pollination. Bats are important pollinators of the Cerrado (woodland savanna) because of their role in the life cycles of many plant species. However, there is little information about how these bat species are being affected by habitat loss and fragmentation. We used radio-tracking to estimate the home ranges of Glossophaga soricina (Pallas, 1776) and Lonchophylla dekeyseri Taddei, Vizotto \& Sazima, 1983. The home range of G. soricina varies from 430 to 890 ha. They combine shortrange flights of up to 500 m to nearby areas with longer flights of 2 to 3 km that take them away from their core areas. The maximum flight distance tracked for L. dekeyseri was 3.8 km, and its home range varies from 564 to 640 ha. The average distance travelled by this species was 1.3 km. Our data suggest that G. soricina and L. dekeyseri are able to explore the fragmented landscape of the Central Brazilian Cerrado and that they are likely to survive in the short- to medium-term. The natural dispersal ability of these two species may enable them to compensate for continued human disturbance in the region.},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/5C88ZMMK/Aguiar et al. - 2014 - Habitat use and movements of Glossophaga soricina and Lonchophylla dekeyseri (Chiroptera Phyllostom.pdf}
}
@article{deoliveira2017,
  title = {The {{Response}} of {{Bats}} ({{Mammalia}}: {{Chiroptera}}) to {{Habitat Modification}} in a {{Neotropical Savannah}}},
  shorttitle = {The {{Response}} of {{Bats}} ({{Mammalia}}},
  author = {De Oliveira, Hernani F. M. and De Camargo, Nícholas F. and Gager, Yann and Aguiar, Ludmilla M. S.},
  date = {2017-01},
  journaltitle = {Tropical Conservation Science},
  shortjournal = {Trop. Conserv. Sci.},
  volume = {10},
  pages = {1940082917697263},
  issn = {1940-0829, 1940-0829},
  doi = {10.1177/1940082917697263},
  url = {https://journals.sagepub.com/doi/10.1177/1940082917697263},
  urldate = {2026-09-22},
  abstract = {The Brazilian savanna (Cerrado) is a biodiversity hotspot with high deforestation rates that lead to extensive habitat changes, especially around protected areas (PAs). In our study, we analyzed how bats are affected by habitat changes comparing assemblages inside and outside Cerrado PAs. We compared diversity patterns of bats in relation to species composition, number of captured bats, as well as body condition and reproductive condition in cerrado sensu stricto (s.s.) and gallery forests. From September 2007 to June 2008, we captured 495 bats belonging to 25 species, 4 families, and 6 foraging guilds. When comparing captured bats inside and outside PAs, we found different patterns for both habitats, but with no differences in species richness for both habitats in relation to habitat perturbation. In relation to the degree of preservation, bat assemblages tend to be dissimilar between cerrado s.s. and similar between gallery forests. Besides that, in cerrados s.s., bats are less captured, or negatively affected, by habitat disturbance outside PAs; while in gallery forests, they are positively affected. Likewise, some bat species in gallery forests present higher body condition and more reproductive individuals outside PAs. Finally, we suggest that the intense habitat change in cerrado s.s. does cause negative effects on bats, while the positive effects found in degraded gallery forests may be due to the higher resource availability derived mainly from pioneer plants. Therefore, the presence of both nectarivorous bats in cerrado s.s. and frugivorous bats in gallery forests can be considered good indicators for habitat disturbance.},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/6MY665WT/De Oliveira et al. - 2017 - The Response of Bats (Mammalia Chiroptera) to Habitat Modification in a Neotropical Savannah.pdf}
}
@mastersthesis{silva2019,
  author      = {Silva, Pablo Henrique da},
  title       = {Investigando o impacto das mudanças climáticas sobre a produtividade e o serviço de polinização em {Caryocar} brasiliense},
  school      = {Universidade Estadual de Goiás},
  address     = {Anápolis},
  year        = {2019},
  pagetotal   = {57},
  type        = {Dissertação (Mestrado em Recursos Naturais do Cerrado)}
}
@article{vitorino2020,
  title = {Landscape and {{Climate Influence}} the {{Patterns}} of {{Genetic Diversity}} and {{Inbreeding}} in {{Cerrado Plant Species}}},
  author = {Vitorino, Luciana Cristina and Reis, Mateus Neri Oliveira and Bessa, Layara Alexandre and Souza, Ueric José Borges De and Silva, Fabiano Guimarães},
  date = {2020-11-06},
  journaltitle = {Diversity},
  volume = {12},
  number = {11},
  pages = {421},
  issn = {1424-2818},
  doi = {10.3390/d12110421},
  url = {https://www.mdpi.com/1424-2818/12/11/421},
  urldate = {2026-10-06},
  abstract = {The anthropization of the landscape of the Cerrado biome that has occurred over the past few decades has fragmented its natural environments, impacting the connectivity of the plant populations and altering their gene flow. Plant species may also reduce population size in response to sub-optimal climatic and environmental conditions, and observed distribution patterns may align with theoretical schemes, such as the center–periphery model, that is, it is possible that populations on the edge have lower genetic diversity than center populations, theoretically submitted to environmental conditions closer to the optimum. In this context, we evaluate whether the genetic diversity and inbreeding coefficients of Cerrado plant species are affected by landscape features and climate characteristics, and in particular, if the distribution of the genetic diversity of these plants is consistent with the center–periphery model. To do this, we conducted a literature search for genetic studies of Cerrado plant populations using Scopus, Web of Science, and Scielo databases and the species found were used as a proxy to explore patterns throughout the biome. The data were analyzed using generalized linear mixed models (GLMM) and multiple matrix regressions (MMRRs) to evaluate the effects of landscape features and climatic variables on the observed (HO) and expected heterozygosity (HE), allelic richness (AR) and inbreeding (Fis) patterns of the local populations. The landscape was evaluated in terms of the percentage land cover of agriculture (AG), forestry (FO), remnant vegetation (RV), urban areas (UA), pasture (PA), and water (WA) within buffers of 1 km, 3 km, and 5 km around the study populations. We analyzed 121 populations of 31 plant species. The GLMMs showed that HO was affected by FO regardless of buffer size, while HE was also affected by FO, but also by WA and UA. AR was affected by WA and UA in all three buffer zones while the Fis was affected by FO and AU. The MMRRs showed that WA may affect HO, HE, and Fis within the 1 km buffer, while FO affects HO and UA affects AR within the 5 km buffer. In the case of the 1 km and 3 km buffers, however, the geographic distance between populations was identified as a factor determining the genetic diversity and inbreeding indices, indicating that isolation by distance may be an important factor defining the breeding patterns of the Cerrado plant populations. The GLMMs and MMRRs also showed that the mean annual temperature (MAT) and, to a lesser extent, isothermality (ISO) can explain the variation in genetic diversity observed in the Cerrado plant populations. We also found that the center–periphery model fits the distribution pattern observed in most of the species evaluated, including Annona crassiflora,Annona coriacea, Copaifera langsdorffii, and Eugenia dysenterica. Our results indicate that changes in the climate and the landscape of Brazilian Cerrado must be considered carefully to guarantee minimizing the impacts of these processes on the genetic diversity of Cerrado plant species and ensuring the long-term conservation of these species in this biome.},
  langid = {english},
  file = {/run/user/1000/doc/BXGphvQ603WFYHOUyNFFaA/data directory/storage/MS9MHAKB/Vitorino et al. - 2020 - Landscape and Climate Influence the Patterns of Genetic Diversity and Inbreeding in Cerrado Plant Sp.pdf}
}

@article{gribel1993a,
  title = {Pollination Ecology of {{Caryocar}} Brasiliense ({{Caryocaraceae}}) in {{Central Brazil}} Cerrado Vegetation},
  author = {Gribel, Rogério and Hay, John D.},
  date = {1993-05},
  journaltitle = {Journal of Tropical Ecology},
  volume = {9},
  number = {2},
  pages = {199--211},
  doi = {10.1017/S0266467400007173},
  url = {https://doi.org/10.1017/S0266467400007173},
  langid = {english}
}

@misc{brasil2003,
  author = {{Brasil}},
  title = {Decreto nº 4.887, de 20 de novembro de 2003: regulamenta o procedimento para identificação, reconhecimento, delimitação, demarcação e titulação das terras ocupadas por remanescentes das comunidades dos quilombos},
  date = {2003-11-20},
  url = {https://www.planalto.gov.br/ccivil_03/decreto/2003/d4887.htm},
  langid = {portuguese}
}

@misc{brasil2023,
  author = {{Brasil}},
  title = {Decreto nº 11.447, de 21 de março de 2023: institui o Programa Aquilomba Brasil e o seu Comitê Gestor},
  date = {2023-03-21},
  url = {https://www.planalto.gov.br/ccivil_03/_ato2023-2026/2023/decreto/d11447.htm},
  langid = {portuguese}
}

@misc{mg2014,
  author = {{Minas Gerais}},
  title = {Lei nº 21.147, de 14 de janeiro de 2014: institui a política estadual para o desenvolvimento sustentável dos povos e comunidades tradicionais de Minas Gerais},
  date = {2014-01-14},
  url = {https://www.almg.gov.br/legislacao-mineira/texto/LEI/21147/2014/atualizado},
  langid = {portuguese}
}

@misc{mg1992,
  author = {{Minas Gerais}},
  title = {Lei nº 10.883, de 2 de outubro de 1992: declara de preservação permanente, de interesse comum e imune de corte, no Estado de Minas Gerais, o pequizeiro (Caryocar brasiliense)},
  date = {1992-10-02},
  url = {https://www.almg.gov.br/legislacao-mineira/texto/LEI/10883/1992/atualizado},
  langid = {portuguese}
}

@misc{onu2015,
  author = {{Organização das Nações Unidas}},
  title = {Transformando nosso mundo: a Agenda 2030 para o Desenvolvimento Sustentável (A/RES/70/1)},
  date = {2015-09-25},
  url = {https://sdgs.un.org/2030agenda},
  langid = {portuguese}
}

```


## Assistant

<thinking>
I'm keeping to what the slide says for SDG 15 and paraphrasing it rather than quoting it. Next I'll rewrite the third intro paragraph around pollinators and add a paragraph on policy.

I'm working out the pollinator picture for the intro: the studies point mainly to glossophagine bats, with other bats and hawk moths as occasional visitors, and for the southern Cerrado subspecies Dias reports bees, hummingbirds, bats and a marsupial, with diurnal visitors proving more effective. I don't know which subspecies grows at Pontinha, so I'll note that its pollinator assemblage hasn't been characterised and that bats are a focal group but not the only one.

I'm adding a policy paragraph that covers the federal constitutional provision and its implementing decree on land titling through INCRA, the Aquilomba Brasil program, Minas Gerais state law, and the protection of pequi trees. The slides say the regularization process has been stalled at INCRA for over twenty years, so I'll state that as the user's own information and tie the structural baseline to these policy points.

I'm settling on a new title that reflects the narrower scope, moving away from the earlier one about historical land-use change and ecosystem services. I'm trying out a version that stresses the structural reorganization of the forest remnants across 1985–2025 and its relevance to pequi pollination and public policy, though it's running long, so I'm cutting it down.

I'm turning to the title and abstract now: I'll set a Portuguese abstract with the key figures, forest cover dropping from about 22.75% to 13.68%, large patches falling from 12 to 4, and silviculture growing roughly sixteenfold, plus keywords and a short English version.

I'm moving on to a discussion subsection on public policy, linking the structural results to the land-titling and pequi protection rules. I'm planning to be careful that the tree-protection law covers individual trees rather than habitat structure or pollinator movement, so I'll present any connection to compensatory planting as my own inference.

Next I'm checking how the occupied area compares with the whole territory, and I'll be clear that my landscape-level results can't yet separate occupied land from the rest.


</thinking>

Referências adicionadas. Agora reescrevo a introdução com o polinizador corrigido e o enquadramento de políticas públicas.

**Tool Call: dissertação/chapters/1.intro.typ**
Status: Completed

Diff: 9. Trabalho final/dissertação/chapters/1.intro.typ
```
#import "temp_conf.typ": *
#import "../confs/utils.typ": *

= Introdução

A conversão de vegetação nativa em pastagens, silvicultura e agricultura é um dos principais vetores de perda e fragmentação de habitats em paisagens tropicais, e está no centro da tensão entre o aumento do bem-estar humano e a degradação ambiental que motiva a ciência da sustentabilidade @clark2020. Avaliar essa transformação exige mais do que quantificar a área de vegetação remanescente. Ao longo do tempo, a quantidade, o tamanho, a forma e o grau de isolamento das manchas de habitat determinam a capacidade da paisagem de abrigar espécies e sustentar processos ecológicos, e por isso as métricas de paisagem são ferramentas centrais para inferir fragmentação e perda de capacidade de suporte @lausch2015.

Uma cobertura florestal aparentemente estável pode ocultar mudanças expressivas em sua composição. #prose(<morales2026>) mostraram, em um ecótono entre Mata Atlântica e Cerrado, que a proporção de floresta na paisagem permaneceu em torno de 20% por décadas, enquanto a floresta persistente diminuía e a floresta em regeneração, resultante de ganhos posteriores, passava a responder por parte crescente da cobertura. Nesse cenário de rejuvenescimento, a área total de floresta deixa de ser um indicador suficiente, e a distinção entre floresta persistente e em regeneração, somada à estrutura das manchas, passa a ser necessária para interpretar a trajetória da paisagem. Essa abordagem ainda foi pouco aplicada ao Cerrado, bioma que, apesar de ser o segundo maior da América Latina, está sub-representado nos estudos de serviços ecossistêmicos @bezerra2025, e cuja leitura exige ir além da composição, uma vez que processos como proximidade entre manchas, configuração e permeabilidade da matriz condicionam a entrega de serviços ecossistêmicos @metzger2021.

Territórios de comunidades tradicionais são particularmente efetivos na proteção da vegetação nativa @dearaujofonseca2025, o que torna a paisagem em que se inserem um caso relevante para esse tipo de análise. Este estudo trata da paisagem do Território Quilombola de Pontinha, nos municípios de Paraopeba e Caetanópolis (Minas Gerais), cuja área efetivamente ocupada pela comunidade é de 1.182 ha, inserida em um território de 12,4 mil ha registrado no Cadastro Ambiental Rural. Parte dos saberes e das práticas da comunidade depende do extrativismo e do beneficiamento do pequi (_Caryocar brasiliense_), de modo que a estrutura dos remanescentes de vegetação nativa tem implicações diretas para a cadeia produtiva local.

O pequizeiro é autocompatível, mas produz mais frutos por polinização cruzada @gribel1993a, e apresenta dispersão de pólen a curtas distâncias e alta autopolinização, o que torna sua diversidade genética sensível à estrutura da paisagem @collevatti2010 @amaral2018. Seus polinizadores mais registrados no Cerrado central são morcegos glossofagíneos (_Glossophaga soricina_ e _Anoura geoffroyi_), mas outros grupos também atuam: morcegos não glossofagíneos e mariposas esfingídeas são polinizadores ocasionais @gribel1993a, e em populações da porção meridional do Cerrado (_C. brasiliense_ subsp. _intermedium_) abelhas grandes, beija-flores, morcegos e um marsupial foram polinizadores efetivos, com os visitantes diurnos contribuindo mais para a formação de frutos do que os noturnos @dias2017. A guilda de polinizadores, portanto, varia entre populações e pode incluir grupos com requisitos de habitat e capacidades de deslocamento distintos, o que ainda não foi caracterizado em Pontinha. Os morcegos nectarívoros, em particular, têm áreas de vida de centenas de hectares (430 a 890 ha em _G. soricina_), realizam voos curtos de até 500 m e deslocamentos de 2 a 3 km @aguiar2014, e respondem de forma distinta à modificação do habitat conforme a espécie e a fitofisionomia @deoliveira2017. Assim, o tamanho e o isolamento das manchas determinam em que medida os remanescentes podem funcionar como habitat e como rede de deslocamento para ao menos parte dos polinizadores do pequi.

A estrutura da paisagem de Pontinha também se insere em um conjunto de instrumentos de política pública que tratam do território, da vegetação e da espécie. O direito à propriedade definitiva das terras quilombolas é garantido pelo art. 68 do Ato das Disposições Constitucionais Transitórias, e seu procedimento de identificação, delimitação e titulação é regulamentado pelo Decreto nº 4.887/2003, sob responsabilidade do INCRA @brasil2003; no caso de Pontinha, o processo de regularização tramita há mais de 20 anos, e a área ocupada corresponde a menos de um décimo do território registrado. O Programa Aquilomba Brasil, instituído pelo Decreto nº 11.447/2023, organiza ações intersetoriais em eixos que incluem o acesso à terra e ao território e a inclusão produtiva e o desenvolvimento local, e reconhece o modo de vida tradicional quilombola como prática sustentável de relação com a natureza @brasil2023. Em Minas Gerais, a Lei nº 21.147/2014 institui a política estadual para o desenvolvimento sustentável dos povos e comunidades tradicionais @mg2014, e a Lei nº 10.883/1992 declara o pequizeiro de preservação permanente, de interesse comum e imune de corte, condicionando sua supressão a autorização e a compensação por plantio @mg1992. No plano internacional, o Objetivo de Desenvolvimento Sustentável 15 propõe proteger, restaurar e promover o uso sustentável dos ecossistemas terrestres e deter a perda de biodiversidade @onu2015. Esses instrumentos protegem indivíduos da espécie, o território e os modos de vida, mas nenhum deles trata explicitamente da configuração dos remanescentes de vegetação nativa, que condiciona o habitat dos polinizadores, e por isso a caracterização da estrutura da paisagem ao longo do tempo fornece subsídios para sua implementação.

Este trabalho caracteriza, com base na Coleção 11 do MapBiomas @souza2020 e em intervalos de cinco anos entre 1985 e 2025, a mudança de uso e cobertura do solo e a reorganização estrutural dos remanescentes florestais da paisagem de Pontinha, seguindo a proposição de que a estabilidade aparente da cobertura florestal pode ocultar reorganização estrutural @morales2026. Os resultados constituem a linha de base estrutural para etapas posteriores do projeto, que modelarão a conectividade funcional para os polinizadores do pequi, e para a discussão de políticas públicas aplicáveis à paisagem.

== Objetivos
*Objetivo geral.* Caracterizar a mudança de uso e cobertura do solo e a reorganização estrutural dos remanescentes florestais na paisagem do Território Quilombola de Pontinha entre 1985 e 2025, e discutir suas implicações para os polinizadores do pequi e para as políticas públicas incidentes sobre o território.

*Objetivos específicos.*
+ Quantificar a mudança na composição de uso e cobertura do solo da paisagem em nove datas, de 1985 a 2025.
+ Quantificar a dinâmica florestal (floresta estável, ganho e perda), distinguindo floresta persistente de floresta em regeneração, e identificar os usos de destino da floresta perdida e de origem da floresta ganha.
+ Caracterizar a estrutura das manchas florestais ao longo da série, em termos de número, tamanho, forma, agregação e isolamento, por classes de tamanho de mancha.
+ Relacionar os resultados aos instrumentos de política pública federais, estaduais e internacionais que incidem sobre o território, a vegetação nativa e o pequi.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>

```


## User

Continue
