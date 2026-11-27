#import "@preview/touying:0.7.4": *
#import "temp_conf.typ": *
#import themes.simple: *
#import "formulas.typ": *
#set math.equation(numbering: "(1)")

// Estilo de citações em azul e itálico
#show cite: set text(fill: luma(70), style: "italic", size: 18pt)

#show: simple-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [Estabilidade aparente e reorganização estrutural],
    subtitle: [Mudança de uso e cobertura do solo e dinâmica dos remanescentes florestais na paisagem do Território Quilombola de Pontinha (1985–2025)],
    author: [João Pedro Machado Rodrigues],
    date: datetime.today(),
    institution: [Ecologia da Paisagem | ECMVS — UFMG],
    contact: [joaopedromachadorodrigues\@gmail.com],
  )
)

// Slide de título
#title-slide([
  #set text(20pt)
  Ecologia da Paisagem | Artigo final
  #v(1.2em)

  #set text(32pt)
  *Estabilidade aparente e reorganização estrutural: mudança de uso e cobertura do solo e dinâmica dos remanescentes florestais na paisagem do Território Quilombola de Pontinha (1985–2025)*
  #v(1em)
  #set text(20pt)
  *Discente*: João Pedro Machado Rodrigues \
  #text(20pt, fill: luma(50))[
    *Docente*: Sónia Carvalho Ribeiro]])
// ==========================================
// INTRODUÇÃO
// ==========================================
= Introdução
== *Quilombo de Pontinha* #text(18pt)[\~12,4 mil ha (CAR)]
#set text(20pt)
Sistema socioecológico com saberes e práticas tradicionais fundamentais, incluindo a extração do minhocuçu (_Rhinodrilus alatus_) e o extrativismo e beneficiamento do pequi (_Caryocar brasiliense_).

*Contexto territorial e pressões*:
- Área efetivamente ocupada pela comunidade é de apenas *1.182 ha* (\< 10% do território registrado);
- Processo de titulação fundiária *paralisado no INCRA há mais de 20 anos* (Proc. 54170.002490/2004-98);
- Território registrado no CAR (*12,4 mil ha*) sujeito a pressões de grandes propriedades e empreendimentos;
- Matriz dominada por pastagens e intensa expansão de *silvicultura (16×)* e *agricultura (25×)*.

== Ecologia das espécies alvo
#cols(columns: (2fr, 1.2fr), gutter: 0.8em, [
  === Pequizeiro (_Caryocar brasiliense_)
  #set text(20pt)
  - Espécie autocompatível, mas produz significativamente *mais frutos por polinização cruzada* @gribel1993a;
  - Dispersão de pólen predominantemente a *curtas distâncias* (média \~132 m, máxima \~500 m) e alta autopolinização @collevatti2010;
  - Diversidade genética sensível à estrutura e conectividade da paisagem @amaral2018 @vitorino2020;
  - Alta taxa de aborto de sementes por *depressão endogâmica* em populações isoladas @collevatti2009.
], [
  #image("images/flor_pequi.jpg", width: 100%)
  #credit([“Flor do Pequizeiro” por (Bob) Ricardo Solar, CC BY-NC-SA 2.0])
])

---

#cols(columns: (1fr, 2fr), gutter: 1.5em, [
  #image("images/g_soricina.jpg", height: 65%)
  #text(size: 15pt, fill: luma(70), style: "italic")[
    _Glossophaga soricina_, \ por Atsme, CC BY-SA 4.0
  ]
], [
  === Guilda de polinizadores e morcegos
  #set text(20pt)
  - _Glossophaga soricina_ e _Anoura geoffroyi_ (Phyllostomidae): principais polinizadores no Cerrado central @gribel1993a @silva2019;
  - Em populações meridionais do Cerrado, visitantes diurnos (abelhas grandes, beija-flores) também atuam como polinizadores efetivos @dias2017;
  - *Área de vida* (_G. soricina_): *430 a 890 ha*;
    - Voos locais curtos (\< 500 m) e deslocamentos de 2 a 3 km pela matriz aberta @aguiar2014;
    - Respostas funcionais distintas à perda e modificação de habitat entre espécies @deoliveira2017.
])

== Marco Legal e Políticas Públicas relevantes
#set text(18pt)
- *Âmbito Federal*:
  - *ADCT art. 68 & Decreto nº 4.887/2003*: titulação das terras quilombolas pelo INCRA (em Pontinha tramita há \> 20 anos) @brasil2003;
  - *Programa Aquilomba Brasil (Decreto nº 11.447/2023)*: eixos de acesso à terra, infraestrutura e inclusão produtiva/sociobiodiversidade @brasil2023;
- *Âmbito Estadual (Minas Gerais)*:
  - *Lei Estadual nº 21.147/2014*: desenvolvimento sustentável de povos e comunidades tradicionais @mg2014;
  - *Lei Estadual nº 10.883/1992*: declara o pequizeiro de preservação permanente e imune de corte (incide sobre o espécime individual, sem regular configuração de manchas) @mg1992;
- *Âmbito Internacional*:
  - *ODS 15 (Agenda 2030)*: proteção, restauração e uso sustentável de ecossistemas terrestres @onu2015.

== Problema e Perguntas

#set text(22pt)
*Perguntas orientadoras*:
1. Como a composição de LULC se transformou na paisagem regional ao longo de 40 anos (1985–2025)?
2. Qual a dinâmica da floresta: persistência vs. regeneração, e quais os destinos da perda florestal?
3. Houve reorganização estrutural das manchas (tamanho, forma, agregação e isolamento)?
4. Quais as implicações dessa linha de base estrutural para a conservação dos polinizadores do pequi e para as políticas públicas incidentes sobre o território?

== Hipóteses
#set text(22pt)
- *H1 (Estabilidade Aparente)*: A estabilidade na área agregada de vegetação nativa arbórea oculta a perda de áreas-núcleo e a fragmentação das grandes manchas contíguas.
- *H2 (Rejuvenescimento e Ciclos Curtos)*: A floresta em regeneração sofre taxas relativas de supressão mais elevadas do que a floresta persistente, indicando ciclos de pousio ou corte raso secundário.
- *H3 (Vulnerabilidade Funcional)*: A fragmentação das manchas e o aumento do isolamento reduzem a capacidade de suporte da paisagem para morcegos nectarívoros e outros polinizadores, ameaçando o fluxo gênico do pequi.

== Objetivos
#set text(20pt)
*Objetivo geral*: Caracterizar a mudança de uso e cobertura do solo e a reorganização estrutural dos remanescentes florestais na paisagem do Território Quilombola de Pontinha entre 1985 e 2025, e discutir suas implicações para os polinizadores do pequi e para as políticas públicas territoriais.

*Objetivos específicos*:
1. *Quantificar a composição de LULC* na paisagem em 9 datas quinquenais (1985–2025);
2. *Quantificar a dinâmica florestal* (estável, ganho, perda), distinguindo floresta persistente de regeneração, e identificar matrizes de destino e origem;
3. *Caracterizar a estrutura das manchas florestais* (número, tamanho, forma, agregação e isolamento por classes de área funcional);
4. *Relacionar os resultados* aos instrumentos jurídicos e de políticas públicas federais, estaduais e internacionais incidentes sobre o território.

// ==========================================
// MÉTODOS
// ==========================================
#set text(24pt)
= Métodos

== Área de estudo e extensão espacial
#cols(columns: (1.2fr, 1.3fr), gutter: 1em, [
  #align(center, [#utils.fit-to-height(height: 1.4fr, [#figure(image("images/mapa.png"))])])
], [
  #set text(20pt)
  - *Escala regional*: Municípios de Paraopeba e Caetanópolis (MG), totalizando *148.092 ha*;
  - Inserção na Bacia do Rio São Francisco / Sub-bacia do Rio Paraopeba;
  - *Território Quilombola de Pontinha*:
    - 1.182 ha ocupados diretamente pela comunidade;
    - 12,4 mil ha cadastrados no CAR;
  - *Série temporal*: Coleção 11 do MapBiomas (30 m), intervalos quinquenais de 1985 a 2025 (9 pontos).
])

== Reprojeção métrica e reclassificação
#set text(20pt)
- *Reprojeção métrica planar*:
  - Rasters originais em WGS84 (pixel geográfico de \~845 m² na latitude local);
  - Reprojeção única para *UTM SIRGAS 2000 Zona 23S* (EPSG:31983) com resolução de *30 m (900 m²)*;
  - Garante consistência exata de áreas métricas e distâncias euclidianas em todas as análises.

- *Reclassificação em 9 classes funcionais*:
  - *Vegetação nativa arbórea*: Formação Florestal (1) e Formação Savânica (2);
  - *Formação Campestre (3)*: unifica campos, campos alagados e afloramentos rochosos;
  - *Matriz antrópica*: Pastagem (5), Silvicultura (4) e Agricultura unificada (7) (agrupando soja, lavouras temporárias e perenes);
  - *Outras classes*: Área Urbanizada (8), Mineração (9) e Água (10).

== Análise da dinâmica florestal
#credit(text(18pt, [Adaptada de #cite(<morales2026>, form: "prose")]))
#v(1em)
#cols(columns: (1fr, 1fr), gutter: 1em, [
  #event_stable <estavel>
  #event_gain <ganho>
  #event_loss <perda>
]
)
#v(0.5em)
#set text(20pt)
- *Floresta Persistente*: floresta mantida ininterruptamente desde 1985;
- *Floresta em Regeneração*: cobertura resultante de ganhos acumulados pós-1985;
- Taxas relativas de perda calculadas sobre o estoque disponível de cada categoria no início de cada intervalo.



== Métricas estruturais das manchas
#set text(21pt)
- Métricas calculadas via pacote _landscapemetrics_ (R 4.5.2) @landscapemetrics;
- Conectividade de vizinhança pela regra de 8 vizinhos (_queen's case_);
- *Métricas avaliadas*:
  - Quantidade e extensão: NP, PLAND, AREA_MN, CPLAND;
  - Complexidade de contorno: SHAPE (índice de forma da mancha);
  - Agregação e contiguidade: AI, CLUMPY, CONTIG_MN;
  - Isolamento espacial: Distância Euclidiana ao Vizinho Mais Próximo (ENN).
- *Estratificação em 5 classes de área funcional para morcegos*:
  - $< 10$ ha, $10–60$ ha, $60–180$ ha, $180–400$ ha e $> 400$ ha.

// ==========================================
// RESULTADOS
// ==========================================
#set text(24pt)
= Resultados

== Análise da mudança de uso e cobertura do solo (LULCC)
#slide(repeat: 2, [
  #only("1", [
    #align(center, [#utils.fit-to-height(height: 1.5fr, [#figure(image("images/LULC_analysis.png"))])])
  ])
  #only("2", [
    #cols(columns: (1.1fr, 1.8fr), gutter: 0.6em, [
      #align(center, [#utils.fit-to-height(height: 1.4fr, [#figure(image("images/LULC_analysis.png"))])])
    ], [
      #set text(18pt)
      - *Pastagem*: matriz dominante ao longo de toda a série (*55,9% a 65,3%*, 56,5% em 2025).
      - *Intensa expansão dos usos antrópicos produtivos*:
        - *Silvicultura*: cresceu ~*16×* (de 0,54% / 806 ha para *8,66% / 12.821 ha*), com ápice entre 2005 e 2015;
        - *Agricultura (classe unificada)*: cresceu >*25×* (de 0,12% / 177 ha para *3,06% / 4.532 ha*, 310 manchas, AI 91,4%).
      - *Formação florestal*: declínio de *22,75% para 13,68%* (-39,9%), quase toda perda em 1985–1995.
      - *Estabilidade aparente*: a vegetação arbórea nativa (floresta + savana) estabilizou em torno de *20%* desde 1995 (*20,5% em 2025*).
    ])
  ])
])

== Transição florestal
#slide(repeat: 2, [
  #only("1", [
    #align(center, [#utils.fit-to-height(height: 1.5fr, [#figure(image("images/forest_transitions_analysis.png"))])])
  ])
  #only("2", [
    #cols(columns: (1.1fr, 1.2fr), gutter: 0.5em, [
      #align(center, [#utils.fit-to-height(height: 1.4fr, [#figure(image("images/forest_transitions_analysis.png"))])])
    ], [
      #set text(19pt)
      - *Destinos da floresta convertida*:
        - *Pastagem* é o principal destino em todos os intervalos (*47,5% a 74,4%* da perda total);
        - *Silvicultura* consolidou-se como segundo destino entre 1990 e 2015 (*13% a 30%* da perda em cada intervalo);
        - Conversão direta de floresta nativa para monocultivos de eucalipto.
      - *Origens do ganho florestal*:
        - Regeneração ocorre predominantemente sobre *pastagens abandonadas* (*41,2% a 68,4%*) e *savanas* (*12,1% a 36,5%*).
    ])
  ])
])

== Dinâmica florestal
#slide(repeat: 2, [
  #only("1", [
    #align(center, [#utils.fit-to-height(height: 1.5fr, [#figure(image("images/forest_dynamics.png"))])])
  ])
  #only("2", [
    #cols(columns: (1.1fr, 1.2fr), gutter: 0.8em, [
      #align(center, [#utils.fit-to-height(height: 1.4fr, [#figure(image("images/forest_dynamics.png"))])])
    ], [
      #set text(18pt)
      - *Desaceleração do desmatamento bruto*: queda de ~*89%* (de 116,5 km² em 1985–1990 para 12,9 km² em 2020–2025).
      - *Erosão contínua da floresta persistente*: reduziu de *92,9%* (1990) para *58,7%* da cobertura florestal em 2025.
      - *Rejuvenescimento florestal*: floresta em regeneração passou a responder por *41,3%* (84 km²) em 2025.
      - *Supressão preferencial da regeneração*: taxa relativa de perda sobre a área disponível foi *4× maior* na regenerada (*11,0%*) do que na persistente (*2,7%*) em 2020–2025 (ciclos curtos de pousio e corte secundário).
    ])
  ])
])

== Estrutura das manchas
#slide(repeat: 2, [
  #only("1", [
    #align(center, [#utils.fit-to-height(height: 1.5fr, [#figure(image("images/patches.png"))])])
  ])
  #only("2", [
    #cols(columns: (1.1fr, 1.4fr), gutter: 0.4em, [
      #align(center, [#utils.fit-to-height(height: 1.4fr, [#figure(image("images/patches.png"))])])
    ], [
      #set text(16pt)
      - *Colapso das grandes manchas (> 400 ha)*:
        - Redução drástica de *12 para apenas 4 manchas*;
        - Participação em área despencou de *43,6% para 11,1%* da floresta (~14.700 ha para ~2.250 ha);
        - Maior fragmento florestal encolheu de *3.483 ha para 790 ha*.
      - *Pulverização em manchas \< 10 ha*:
        - 87% das manchas em número (2.187 em 1985 e 2.226 em 2025);
        - Participação na área florestal saltou de *13,0% para 21,8%*.
      - *Perda contínua de agregação*:
        - AI florestal caiu de *87,7% para 83,2%* (CLUMPY: 0,841 para 0,806);
        - Isolamento (\< 10 ha): ENN médio aumentou de 139 m para 159 m.
    ])
  ])
])

// ==========================================
// DISCUSSÃO
// ==========================================
#set text(24pt)
= Discussão

== Estabilidade aparente e reorganização estrutural
#set text(21pt)
- A estabilidade aparente da cobertura florestal (\~20% da paisagem desde 1995) mascara *profunda perda de integridade ecológica e funcional* @lausch2015;
- *Divergência marcante em relação a Morales & Valente (2026)*:
  - No ecótono SP, os autores observaram recuperação de grandes manchas e aumento de agregação;
  - Em Pontinha/MG, as manchas \> 400 ha *continuaram a colapsar* e a agregação decresceu de forma contínua;
- O ganho florestal recente (pós-2010) é *disperso em pequenas manchas (\< 10 ha)*, sem restabelecer condições de área-núcleo e resiliência ecológica.

== Implicações para polinizadores do pequi
#set text(21pt)
- O pequizeiro apresenta dispersão curta de pólen (\~132 m) e alta autopolinização, dependendo de polinização cruzada para viabilidade genética @collevatti2010 @amaral2018;
- Morcegos nectarívoros (*G. soricina* e *A. geoffroyi*) realizam voos noturnos pela matriz aberta, mas dependem de áreas de suporte amplas (430 a 890 ha) e refúgios @aguiar2014;
- A redução para apenas 4 manchas grandes e o aumento do isolamento de manchas pequenas restringem o fluxo gênico e podem agravar a depressão por endogamia;
- A rápida expansão de *silvicultura (8,7%)* e *agricultura (3,1%)* modifica o contraste estrutural da matriz e altera a resistência ecológica da paisagem @metzger2021.

== Políticas públicas e governança territorial
#set text(19pt)
- *Proteção da espécie (Lei Estadual MG nº 10.883/1992)*:
  - Declara o pequizeiro imune de corte, mas foca exclusivamente no *indivíduo arbóreo* @mg1992;
  - Compensações por plantio isolado não recuperam a configuração espacial de manchas nem a rede de suporte aos polinizadores.
- *Regularização fundiária quilombola (ADCT art. 68 & Dec. nº 4.887/2003)*:
  - Processo tramita no INCRA há mais de 20 anos @brasil2003;
  - O descompasso entre a área ocupada (1.182 ha) e o território registrado no CAR (12,4 mil ha) deixa a maior parte da paisagem sob decisões privadas desarticuladas da conservação.
- *Aquilomba Brasil (Dec. nº 11.447/2023) & Lei Estadual nº 21.147/2014*:
  - Reconhecem o modo de vida tradicional quilombola como prática sustentável de conservação @brasil2023 @mg2014;
  - *ODS 15*: Linha de base quantitativa essencial para orientar ações de manejo, conservação e restauração com base territorial explícita @onu2015.

== Limitações metodológicas
#set text(20pt)
- *Resolução e extensão*: pixels de 30 m limitam detecção de manchas menores e corredores ripários finos; ENN mínimo de 60 m restringe resolução do isolamento;
- *Ruído de classificação*: oscilações em classes de pequena extensão nos anos iniciais da série (MapBiomas Col. 11) requerem cautela nas primeiras transições @souza2020;
- *Reprojeção métrica*: o método do vizinho mais próximo gerou alterações desprezíveis em área (\< 0,4%), mas valores absolutos de configuração dependem da grade (tendências temporais conservadas);
- *Regra de vizinhança*: métricas calculadas com regra de 8 vizinhos;
- *Escala regional vs. governança local*: análise atual abrange a paisagem municipal integrada; o recorte interno por governança (Área Ocupada vs. CAR) é a etapa seguinte @dearaujofonseca2025.

// ==========================================
// PRÓXIMOS PASSOS
// ==========================================
#set text(24pt)
= Próximos passos
#set text(22pt)
== Próximos passos na pesquisa
#slide([
1. *Recorte por unidades de governança territorial*:
   - Comparar métricas estruturais e dinâmica entre a Área Ocupada (1.182 ha), o Território CAR (12,4 mil ha) e a matriz externa regional @dearaujofonseca2025.
2. *Análises de sensibilidade metodológica*:
   - Testar tendências com série iniciando em 1990 para mitigar eventuais ruídos da transição 1985–1990.
])

#slide([

3. *Modelagem da conectividade funcional*:
   - Teoria dos Grafos e/ou Probabilidade de Conectividade (PC) @saura2007;
   - Parametrização de superfícies de resistência e limiares de dispersão para morcegos nectarívoros.
4. *Co-criação de cenários participativos*:
   - Articulação com a comunidade de Pontinha para subsidiar o manejo extrativista e a titulação territorial.
])

== Modelagem de conectividade funcional (Índice PC)
#set text(20pt)
Índice de Probabilidade de Conectividade @saura2007:
$ "PC" = (sum_(i=1)^n sum_(j=1)^n a_i a_j P_(i j)^*)/(A_L^2) $

onde:
- $n$: número total de manchas de habitat na paisagem;
- $a_i, a_j$: atributo de área (capacidade de suporte) das manchas $i$ e $j$;
- $P_(i j)^*$: probabilidade máxima de dispersão entre $i$ e $j$ (considerando conexões diretas e nós intermediários / _stepping stones_);
- $A_L$: área total da paisagem.

Permite decompor a importância de cada fragmento ($d"PC"$) nas frações intra-mancha ($d"PC"_"intra"$), fluxo direto ($d"PC"_"flux"$) e mediação conectora ($d"PC"_"connector"$).

// ==========================================
// REFERÊNCIAS
// ==========================================
= Referências bibliográficas <touying:skip>

== Referências bibliográficas
#set text(15pt)
#bibliography("refs.bib", style: "apa", title: none)

#set text(32pt)
#focus-slide([Obrigado!])
