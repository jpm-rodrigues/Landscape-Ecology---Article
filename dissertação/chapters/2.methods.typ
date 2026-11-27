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
  A área de estudo compreende os municípios de Paraopeba e Caetanópolis (Minas Gerais), nos quais está inserido o Território Quilombola de Pontinha. A comunidade ocupa efetivamente uma área de 1.182 hectares, parcela aqui denominada Pontinha (área ocupada), inserida em um território total registrado no Cadastro Ambiental Rural (CAR; código MG-3147402-031B373B36064777A4B3CA5E1F8B5D79) de 12,4 mil hectares (@fig-area). O processo de regularização fundiária e titulação quilombola tramita no INCRA sob o nº 54170.002490/2004-98 há mais de duas décadas. A paisagem regional analisada abrange a totalidade dos dois municípios (148.092 ha), inserida no ecótono entre o Cerrado e a Mata Atlântica na bacia hidrográfica do Rio Paraopeba.

  #figure(image("images/methods/mapa.png", width:50%), caption: [Área de estudo com localização do Território Quilombola de Pontinha nos municípios de Paraopeba e Caetanópolis, Minas Gerais.]) <fig-area>

== Aquisição de dados
  Para a análise da série temporal de uso e cobertura do solo foi utilizada a base cartográfica da Coleção 11 do MapBiomas @souza2020 com resolução espacial nominal de 30 m.

  #[
    _PlanetScope_:
    A empresa de imagem de satélites Planet possui mais de 200 satélites que fornecem imagens diárias de todo o planet em altas resoluções (3~4m). Apesar de as imagens serem comercializadas a alto custo, a Planet disponibiliza o acesso à essas imagens de graça para fins acadêmicos por meio do seu #abrev([Programa de Educação e Pesquisa (_Education and Research Program_)]).
    O programa dá acesso a até 3,000km² por mês de imagens obtidas dos satélites das missões RapidEye e PlanetScope. As imagens utilizadas para esse trabalho foram obtidas da frota de satélite _Dove_ e o instrumento _SuperDove_.
  ] <projetos-paralelos>

== Análise de Uso e Cobertura do Solo
    Os dados de uso e cobertura da terra (LULC) foram analisados em intervalos quinquenais entre 1985 e 2025, totalizando nove datas (1985, 1990, 1995, 2000, 2005, 2010, 2015, 2020 e 2025). Esse intervalo temporal permite capturar reorganizações estruturais da paisagem em escalas decenais sem perda de sensibilidade aos principais vetores de expansão antrópica, reduzindo a demanda computacional para o cálculo de métricas espaciais de mancha @morales2026.

    As análises de composição foram quantificadas pela métrica de proporção da paisagem (PLAND), calculada com o pacote _landscapemetrics_ (versão 2.2.1) @landscapemetrics em ambiente R (versão 4.5.2).

    Os rasters originais da Coleção 11 do MapBiomas são distribuídos em coordenadas geográficas (WGS84), sistema no qual o pixel nominal de 30 m possui dimensões variáveis (cerca de 845 m² na latitude da área de estudo). Para garantir consistência métrica e geométrica nos cálculos de área, forma e distância, cada camada foi reclassificada e reprojetada uma única vez para o sistema UTM SIRGAS 2000 Zona 23S (EPSG:31983) pelo método do vizinho mais próximo (_nearest neighbor_), adequado a dados categóricos, sobre uma grade planar de 30 m (900 m² por célula) compartilhada por todos os anos. A reprojeção alterou em menos de 0,4% a área das classes dominantes em relação ao cálculo com área geodésica no raster original, gerando células sem informação (0,8%) exclusivamente nas bordas externas do recorte municipal, descartadas do cômputo das métricas.

  === Reclassificação
    Para viabilizar a análise ecológica focada nos principais vetores de modificação da paisagem, as classes originais da Coleção 11 do MapBiomas foram reclassificadas em dez categorias operacionais (@id-reassign).

    As classes de campo alagado e área pantanosa (ID 11), formação campestre (ID 12) e afloramento rochoso (ID 29) foram agrupadas na classe Formação Campestre (ID 3).
    A classe de Mosaico de Usos (ID 21 do MapBiomas), que reúne áreas agrícolas e pecuárias onde a escala espacial do sensor Landsat não individualiza os alvos, foi incorporada à classe Pastagem (ID 5). Na bacia do Rio Paraopeba e no ecótono regional, a pecuária extensiva com pastagens heterogêneas e pequenas áreas de subsistência constitui a forma predominante dessa classe, atuando estruturalmente como matriz aberta de baixa cobertura arbórea.
    As classes agrícolas presentes no mapeamento original (Soja [ID 39], Outras Lavouras Temporárias [ID 41] e Outras Lavouras Perenes [ID 48]) foram unificadas em uma única classe de Agricultura (ID 7).

    #id_reassign <id-reassign>

== Análise da dinâmica florestal
  A análise da dinâmica temporal da cobertura florestal seguiu a metodologia proposta por #prose(<morales2026>), diferenciando transições par a par entre intervalos sucessivos da trajetória cumulativa de persistência ao longo de toda a série histórica.
  
  Considerando que a cobertura florestal é dinâmica e os remanescentes encontram-se em diferentes estágios sucessionais, cada píxel foi inicialmente classificado de forma binária ($1 = "floresta", 0 = "não floresta"$ ). Para cada intervalo entre uma data $t_n$ e a data anterior $t_(n-1)$, foram definidos três eventos elementares par a par:
  - *Floresta estável:* píxels com cobertura florestal presente tanto em $t_(n-1)$ quanto em $t_n$ (@estavel);
  - *Ganho florestal:* píxels sem floresta em $t_(n-1)$ que passaram a apresentar floresta em $t_n$ (@ganho);
  - *Perda florestal:* píxels com floresta em $t_(n-1)$ suprimidos em $t_n$ (@perda).

  #event_stable <estavel>
  #event_gain <ganho>
  #event_loss <perda>

  Para avaliar o rejuvenescimento florestal ao longo de quatro décadas, estabeleceu-se 1985 ($t_0$) como linha de base, considerando 100% da cobertura florestal inicial como *floresta persistente*. Nos anos subsequentes, a floresta persistente foi rastreada de forma contínua (@floresta-persistente), correspondendo aos píxels florestais que permaneceram sem qualquer evento de supressão desde 1985. Por exclusão, a *floresta em regeneração* em $t_n$ reúne toda a cobertura florestal originada de ganhos em qualquer intervalo pós-1985 (@floresta-regeneracao):

  #forest_persistent <floresta-persistente>
  #forest_regenerating <floresta-regeneracao>

  Para identificar se o desmatamento atinge preferencialmente remanescentes primários/antigos ou secundários, estratificou-se a perda florestal em $t_n$ segundo o histórico do píxel em $t_(n-1)$ (@perda-persistente e @perda-regeneracao):

  #persistent_loss <perda-persistente>
  #regenerating_loss <perda-regeneracao>

  Como a perda absoluta de área depende do estoque pré-existente de cada categoria, calculou-se a taxa de perda relativa de cada categoria dividindo a perda observada no intervalo pela respectiva área disponível no início do intervalo ($t_(n-1)$). As transições de origem da floresta ganha e de destino da floresta perdida foram identificadas por sobreposição espacial das classes de uso e cobertura entre $t_(n-1)$ e $t_n$. Os cálculos foram realizados com o pacote _terra_ (versão 1.9-50) @hijmans2020 em R.

== Análise da estrutura funcional das manchas florestais
  Para caracterizar a fragmentação e a reorganização da vegetação, calcularam-se métricas de mancha, de classe e de paisagem com o pacote _landscapemetrics_ @landscapemetrics, definindo manchas pela regra de oito vizinhos (_queen's case_, `directions = 8`).

  Em nível de classe, foram avaliados o número de manchas (NP), a área total (AREA, em hectares), a área média (AREA_MN) e a proporção da paisagem (PLAND). A porcentagem de área-núcleo (CPLAND) foi calculada adotando profundidade de borda de 30 m (1 célula). A complexidade do formato foi quantificada pelo índice de forma (SHAPE; @patton1975). A agregação espacial foi medida pelo índice de agregação (AI; @he2000), pelo índice de aglutinação (CLUMPY; @mcgarigal2012) e pela contiguidade média (CONTIG_MN). Em nível de paisagem, quantificaram-se NP e AI.

  As manchas florestais foram categorizadas em cinco classes de tamanho (< 10 ha, 10–60 ha, 60–180 ha, 180–400 ha e > 400 ha), adaptando a estratificação de @morales2026 aos requisitos ecológicos de morcegos nectarívoros e pequenos mamíferos do Cerrado. Fragmentos < 10 ha e de 10–60 ha atuam primariamente como elementos de passo (_stepping stones_) e fontes complementares de alimento; manchas de 60–180 ha e 180–400 ha suportam áreas de vida parciais e poleiros temporários; e manchas > 400 ha correspondem à escala de uma área de vida completa para espécies focais como _Glossophaga soricina_ (cujas áreas de vida variam de 430 a 890 ha; @aguiar2014), constituindo os refúgios estruturais capazes de abrigar populações residentes viáveis.

  === Complexidade de Forma e Isolamento
  O índice de forma da mancha (_shape index_) quantifica a razão entre o perímetro observado e o perímetro de um quadrado de mesma área ($"SHAPE" = 0,25 dot p slash sqrt(a)$), sendo igual a 1 para manchas perfeitamente quadradas e aumentando progressivamente com a irregularidade e o potencial de efeito de borda @patton1975.
  
  O grau de isolamento foi avaliado pela distância euclidiana ao vizinho mais próximo (ENN). Em função da grade discreta de 30 m, a menor ENN entre manchas não contíguas é de 60 m (separação por uma célula). Para caracterizar a proximidade na escala de deslocamento diário de polinizadores, avaliaram-se a ENN média e as proporções de manchas florestais com vizinho a até 100 m e até 200 m.

#[== Reconstrução de mapas de uso e cobertura do solo em resolução 3x3 por meio das imagens do PlanetScope
Para a classificação do Uso e Cobertura de Terra na resolução de 3 metros, foram testados dois modelos de classificação: um supervisionado e um não supervisionado. Ambos foram utilizados na mesma imagem ortoretificada, com reflectância da superfície.
Ambas as análises foram realizadas utilizando a biblioteca do Python de aprendizagem de máquina _scikit-learn_, versão 1.9.0 @scikit-learn.
=== Modelo de Random Forest
Foi empregado o algoritmo de aprendizado de máquina Random Forest para a classificação por meio das bandas vermelha, verde, azul, próxima ao infravermelho (NIR), nova borda vermelha, verde I, azul costal e amarelo do instrumento _SuperDove_, além dos índices NDVI, NDBI e NDWI.
=== Modelo de Mistura Gaussiana com Inferêcia Bayesiana Variacional
Foi utilizado um modelo de classificação não supervisionado, com Modelo de Mistura Gaussiana com Inferência Bayesiana Variacional #abrev([_Variational Bayesian Gaussian Mixture_ - VBGMM]) @le2025.
] <projetos-paralelos>

#[ === InVEST Suite
  A suite de modelos do InVEST é um conjunto de modelos para mapeamento e avaliação de serviços ecossistêmicos.
  #figure(image("images/methods/InVEST_exclusion.png", width: 80%), caption: [Modelos do Invest e avaliação preliminar.]) <fig-exclusion>
] <projetos-paralelos>

#[== Cenários<cenarios>
  - Resiliência frente à mudanças climáticas;
  - Como a regularização fundiária poderia mudar o cenário do Território Quilombola de Pontinha?
  - Utilizar o mapa de 1985 como linha de base para medir algum processo.
] <projetos-paralelos>
