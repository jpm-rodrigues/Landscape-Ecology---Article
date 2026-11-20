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
    A empresa de imagem de satélites Planet possui mais de 200 satélites que fornecem imagens diárias de todo o planet em altas resoluções (3~4m). Apesar de as imagens serem comercializadas a alto custo, a Planet disponibiliza o acesso à essas imagens de graça para fins acadêmicos por meio do seu #abrev([Programa de Educação e Pesquisa (_Education and Research Program_)]).
    O programa dá acesso a até 3,000km² por mês de imagens obtidas dos satélites das missões RapidEye e PlanetScope. As imagens utilizadas para esse trabalho foram obtidas da frota de satélite _Dove_ e o instrumento _SuperDove_.
  ] <projetos-paralelos> // Parágrafo de sobre aquisição de imagens no Planet
  #post-it(
    [Acabei usando landsat 9 para pegar a banda SWIR e compor o índice de NDBI pro RF, mas não acho que ele seja estritamente necessário.]
  ) <projetos-paralelos> // Bandas utilizadas

== Análise de Uso e Cobertura do Solo
    Os dados de LULC foram analisados em intervalos de cinco anos, de 1985 até 2025, resultando na análise de 9 anos (1985, 1990, 1995, 2000, 2005, 2010, 2015, 2020, 2025). Esse intervalo de resolução temporal permite a análise de mudanças estruturais na paisagem em escalas de tempo maiores sem perder a capacidade de diferenciação estrutural, e reduz a demanda computacional necessária para análise das métricas da paisagem @morales2026.
    #[// Apud
      - Alta autocorrelação temporal e diferenciação estrutural limitada à nível de paisagem (#ref([@kennedy2018]))
      - Esse intervalo espacial permite a análise em análises de fragmentação e conectividade, onde mudanças estruturais na paisagem ocorrem geralmente em maiores escalas de tempo. (#ref([@song2018 @vogelmann2012 @winkler2021]))] <nota>

    As análises de uso e cobertura do solo foram realizadas utilizando a métrica de proporção da paisagem (PLAND), que calcula a porcentagem de área que cada classe de uso e cobertura ocupa na paisagem, por meio da biblioteca _landscapemetrics_ @landscapemetrics, versão 2.2.1, em ambiente virtual R, versão 4.5.2.

    Os rasters originais da Coleção 11 estão em coordenadas geográficas (WGS84), sistema no qual o pixel nominal de 30 m ocupa cerca de 845 m² na área de estudo, e não 900 m². Para que áreas e distâncias fossem calculadas em unidades métricas de forma consistente em todas as análises, cada raster foi reclassificado e, em seguida, reprojetado uma única vez para o sistema UTM SIRGAS 2000 zona 23S (EPSG:31983) pelo método do vizinho mais próximo, adequado a dados categóricos, sobre uma grade única de 30 m compartilhada por todos os anos. Todas as análises seguintes (métricas de paisagem, dinâmica florestal e transições) partem dessa mesma grade, de modo que as áreas calculadas em cada etapa são diretamente comparáveis. A reprojeção alterou em menos de 0,4% a área das classes principais em relação ao cálculo com área real de cada célula no raster original, e gerou células sem dado nas bordas da grade (0,8%), ignoradas no cálculo das métricas.


  === Reclassificação
    Para simplificar a análise em classes representativas de cada uso e cobertura, as classes presentes na área do estudo da Coleção 11 do MapBiomas foram reclassificadas. A @id-reassign apresenta as reclassificações realizadas.

    As classes de campo alagado e área pantanosa, formação campestre e afloramento rochoso foram classificadas em uma única classe de formação campestre.
    As classes agrícolas presentes no mapeamento original (Soja, Outras Lavouras Temporárias e Outras Lavouras Perenes) foram unificadas em uma única classe de Agricultura (ID 7).

    #id_reassign <id-reassign> // Tabela de reclassificação (vide table.typ)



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
