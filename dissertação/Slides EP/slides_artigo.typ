#import "@preview/touying:0.7.4": *
#import "temp_conf.typ": *
#import themes.simple: *

// Exemplo: Deixa todas as citações em azul e itálico
#show cite: set text(fill: luma(70), style: "italic", size: 18pt)

#show: simple-theme.with(aspect-ratio: "16-9",
  // footer: self => self.info.institution, //??investigar essa para de self
  config-info(
    title: [Título do docu/mento],
    subtitle: [Subtitle],
    author: [João Pedro Machado Rodrigues],
    date: datetime.today(),
    institution: [Ecologia da paisagem],
    contact: [m\@mail.com],

   ))

  // Slide de título
  #title-slide([
 #set text(20pt)
 Ecologia da Paisagem | Proposta de artigo
 #v(2em)

  #set text(38pt)
  *Análise da mudança de uso de solo e conectividade funcional para polinizadores do _Caryocar brasiliense_*
 #v(2em)
 #set text(20pt)
  João Pedro Machado Rodrigues
  ])

#set text(24pt)
= Introdução
== *Quilombo de pontinha* #text(18pt)[\~12.400 ha]

Sistema socioecológico com saberes e práticas tradicionais, como extração do minhocuçu (_Rhinodrilus alatus_) e a extração e beneficiamento do pequi (_Caryocar brasiliense_).

*Problemas*: \
- Área efetivamente ocupada pelos quilombolas é de apenas (\~1,182 ha);
- Processo de regularização do território parado no INCRA +20 anos;
- Presença de diversos empreendimentos (silvicultura, agricultura, pastagem, mineração) ocorrem no território;
- Mudanças climáticas, desmatamento, urbanização.


== Ecologia das espécies alvo
#cols(columns: (2fr, 1fr),
  gutter: 0.5em,[
=== Pequizeiro
- Sistema de cruzamento misto (auto polinização e polinização cruzada) @collevatti2010;
- Predominantemente polinizado por morcegos nectarívoros @gribel1993a @dias2017.
- Alta taxa de aborto de sementes resultante de depressão endogâmica @collevatti2009 @amaral2018;
- Distância média/máxima de dispersão de pólen: \~132m/\~500 m; @collevatti2010
],
[
#image("images/flor_pequi.jpg", width:100%)
#credit([“Flor do Pequizeiro (Caryocar brasiliense)” por (Bob) Ricardo Solar, CC BY-NC-SA 2.0])
])

---
#cols(columns: (auto, auto),
  gutter: 1.5em,
  [#image("images/g_soricina.jpg", height: 65%)  #text(size: 16pt, fill: luma(70), style: "italic")[
  Glossophaga soricina, \ por Atsme, CC BY-SA 4.0]],
  [
=== Morcegos polinizadores
#set text(24pt)
- _Glossophaga soricina_ e _Anoura geoffroyi_ (Chiroptera: Phyllostomidae): espécies mais registradas como polinizadores de pequi. @dias2017 @collevatti2010 @silva2019;
- Área de vida (_G. soricina_): 430\~890 ha
  - Habitats de pouso e nidificação: Cerradão, cerrado _strictu senso_, matas de galeria. @aguiar2014
  ])


== Peguntas
- Como as diferentes governanças no território do Quilombo da Pontinha influenciam a mudança do uso e cobertura da terra?
  - Há diferença na entrega de serviços ecossistêmicos nas áreas com diferentes governanças?

- Quais as implicações da mudança no uso e cobertura do solo da região para a resiliência do sistema socioecológico das comunidades tradicionais?
  - Como ela impacta a conectividade funcional dos polinizadores do pequi?
  // - Como a comunidade pode se preparar para enfrentar essas tendências?

== Hipóteses e previsões
=== Fragmentação e serviços ecossistêmicos
*Hipótese*: Áreas que possuem algum nível de proteção (governança) terão menor níveis de fragmentação de habitats, e maior área de cobertura de habitats naturais. \
*Previsão*: O território efetivamente ocupado pelos quilombolas terá um menor nível de fragmentação de habitat, e maior área de habitats não antropizados.
=== Impacto na cadeia socioecológica do pequi
A fragmentação de habitat pode apresentar uma tendência de isolamento populacional de polinizadores do _C. brasiliense_.




= Métodos
== Área de estudo
#align(center,[#utils.fit-to-height(height:1fr,[#figure(image("images/mapa.png"))])])
#set text(22pt)


// COMENTADO DEVIDO A MUDANÇAS
// == Análise em duas escalas
// #set text(22pt)
// // - *Regional* (30m): Base de dados do MapBiomas; \
// // - *Local* (3m): Mapas gerados por modelo de RF, imagens de satélite do PlanetScope.
// // #set text(22pt)

== Análise estrutural: LULCC e Transição Florestal
#cols([
#align(center,[#utils.fit-to-height(height:1fr,[#image("images/transiçãoflorestal.jpg")])#credit([adaptado de #cite(<morales2026a>, form: "prose")])])], [
  - Quantificação da transição florestal
  - Comparação entre território total e território efetivamente ocupado.

=== Manchas florestais
  - Número de manchas;
  - Área total
  - Área média de manchas;
  - Proporção que ocupa na paisagem (%)
  - Forma (shape index)
//   - Densidade de bordas;
  - Distância média do vizinho mais próximo;
//   - Distância média do vizinho mais próximo ponderada pelo tamanho da área.
])

#empty-slide(
figure(image("images/serie_histórica.png", width: 80%))
)
#set text(19pt)
== Análise de conectividade de habitat para polinizadores do _C. brasiliense_
#set text(22pt)
#cols(
  [
  - Classificação das áreas de habitat e não habitat;
  - Classificação das matrizes e suas permeabilidades;
  - Avaliação de fluxo e conectividade. \
  #v(0.5em)
  === Duas escalas
  Teoria dos grafos - 30m - Mapbiomas: @saura2007 @martensen2017 \
  Teoria dos circuitos -  3m - Planet: \ @mcrae2008 @dickson2019 \
  ],
  [
  #figure(image("images/diagram_met.png", width:109%))
  ]
)


  #set text(18pt)
== Teoria dos circuitos
#slide([
  #align(center)[
    #image("images/resist.png", height: 65%)
    #credit[Adaptada de #cite(<mcrae2008>, form: "prose")]]
$ "Se" hat(R) = V/I, "então"
hat(R)_D = 2;
hat(R)_E = 1;
hat(R)_F = 2/3 $
 ])

 == Resistência relativa
#figtable(
 caption: [Resistência relativa de matriz por classe de cobertura do solo para morcegos nectarívoros.],
  columns: (1fr, 1fr, 3fr),
  headers: (
    [*Classe / Formação*],
    [*Resistência Relativa*],
    [*Mecanismo Ecológico e Resposta por Guilda*]
  ),
  [Formação Florestal],
  [Mínima (1)],
  [Core habitat e corredor de menor custo. Alta complexidade vertical, recursos alimentares contínuos e proteção contra predadores.],

  [Formação Savânica],
  [Baixa a Moderada],
  [Estrutura arbórea esparsa atua como matriz permeável/corredor. Fornece pontos de descanso e recursos.],

  [Silvicultura ],
  [Baixa a Moderada],
  [Permeável para trânsito por manter a cobertura de dossel.],

  [Formação Herbáceo-Arbustiva],
  [Moderada],
  [Estratificação vertical limitada. Pode funcionar como stepping stones ou matriz de transição.],

  [Corpos d'Água],
  [Variável (Baixa a Alta)],
  [Baixa resistência para rios e cursos d’agua, alta para lagos e reservatórios.],

  [Afloramento Rochoso],
  [Moderada a Alta],
  [Pouca cobertura vegetal durante o voo, pode atuar como abrigo diurno em caso de fendas e cavernas.],

  [Formação Campestre],
  [Alta],
  [Sem estrato arbóreo, pouca permeabilidade.],

  [Pastagem],
  [Alta],
  [Matriz homogênea e simplificada. Matriz pouco permeável para nectarívoros.],

  [Área Urbanizada],
  [Alta a Muito Alta],
  [Barreira física e contaminação sensorial (luz artificial e ruído) para nectarívoros especializados.],

  [Mineração],
  [Máxima / Barreira],
  [Decapeamento total da vegetação, alteração topográfica, falta de abrigos.]
)


 == Teoria de grafos
 #slide([
  #align(center)[
    #image("images/grafos.jpg", height: 80%)
    #credit([Adaptada de #cite(<martensen2017>, form: "prose")])
  ]
])




#set text(24pt)
= Resultados
== Análise da Mudança do Uso e Cobertura do Solo





// == Classificação de LULC por algoritmos de ML
// #figure(grid(
//     columns: (1fr, 1fr, 1fr),
//     gutter: 0.5em,
//     image("images/planet.png", width:80%),
//     image("images/RF_predicted.png", width:80%),
//     image("images/VBGMM_cetto.png", width:80%),
//  none, image("images/RF_confusion_matrix.png", width: 80%), image("images/vbgmm_entropy.png", width: 80%)) )





#set text(24pt)
= Próximos passos
== Análise da mudança do uso e cobertura do solo
- Definir e interpretar as métricas da paisagem;
  - Métricas estruturais para a análise de LUCC em geral;
  - Métricas funcionais para quirópteros nectarívoros.

- Melhorar predição dos modelos de classificação de LULC.




== Análise de conectividade funcional

Parametrização do modelo
- Aquisição de dados empíricos de respostas de morcegos à diferentes classes LULC para definir permeabilidade/resistência;
  - Revisão bibliográfica;
  - Enviar formulário para especialistas;
  - Amostragem em campo (probabilidade de _gap-crossing_) #cite(<pinaud2018>, form: "prose").

Definição dos nodos e conexões
  - Filtrar habitats do pequi e de refúgio dos morcegos;

Análise de oferta e demanda da polinização no Quilombo. #cite(<metzger2021>, form: "prose")



= Discussão
#set text(20pt)
== Possíveis políticas públicas
=== Âmbito Federal
*Programa Aquilomba Brasil*: Decreto Nº 11.447, de 21/03/2023 \
Política intersetorial estruturada nos eixos de acesso à terra, infraestrutura e qualidade de vida, _inclusão produtiva e desenvolvimento local_, direito e cidadania.

=== Âmbito Estadual
*Política Estadual para o Desenvolvimento Sustentável dos Povos e Comunidades Tradicionais de Minas Gerais*: Lei Nº 21.147, de 14/01/2014 \
Lei nº 10.883/1992 - Define o pequi como espécie de preservação permanente.


=== Âmbito Internacional
* ODS 15:  Vida terrestre* : Proteger, restaurar e promover o uso sustentável dos ecossistemas terrestres, gerir de forma sustentável as florestas, combater a desertificação, travar e reverter a degradação dos solos e travar a perda da biodiversidade

#set text(22pt)

= Referências bibliográficas <touying:skip>
== Referências bibliográficas

#set text(16pt)
#bibliography("refs.bib", style:"apa", title: none)

#set text(32pt)
#focus-slide([Obrigado!])
