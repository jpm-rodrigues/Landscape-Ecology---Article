#import "@local/diretrizes-UFMG:0.0.0": *
#import "confs/temp_conf.typ": *
#import "confs/utils.typ": *

#let orientadores = ("Maria Auxiliadora Drumond", "Sónia Carvalho Ribeiro")
#let doc-title = [Estabilidade aparente e reorganização estrutural: mudança de uso e cobertura do solo e dinâmica dos remanescentes florestais na paisagem do Território Quilombola de Pontinha]

#set document(
  title: doc-title,
  author: ("João Pedro Machado Rodrigues"),
)

#set text(lang: "pt", region: "br")
#set page(
  paper: "a4",
  margin: (top: 2cm, left: 2cm, right: 2cm, bottom: 2cm),
  numbering: "1",
)
#set par(justify: true)
#set math.equation(numbering: "(1)", supplement: [Eq.])
#set figure(supplement: [Fig.])

#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: figure): set figure.caption(position: top)

// Metadados dos autores
#let authors = (
  (
    name: "João Pedro Machado Rodrigues",
    affiliation: "a",
    email: "jpmachado-r@ufmg.br",
    is-corresponding: true,
  ),
  (
    name: "Maria Auxiliadora Drumond",
    affiliation: ("b", "c"),
  ),
  (
    name: "Sónia Carvalho Ribeiro",
    affiliation: "d",
  ),
)

#let affiliations = (
  a: "Programa de Pós-Graduação em Ecologia, Conservação e Manejo da Vida Silvestre, Instituto de Ciências Biológicas, Universidade Federal de Minas Gerais",
  b: "Departamento de Genética, Ecologia e Evolução, Instituto de Ciências Biológicas, UFMG",
  c: "Laboratório de Manejo e Conservação da Fauna Silvestre, ICB, UFMG",
  d: "Centro de Sensoriamento Remoto, IGC, UFMG"
)

#let resumo = [
  *Contexto:* A conversão de vegetação nativa em pastagens, silvicultura e agricultura pressiona remanescentes no Cerrado. A estabilidade aparente da cobertura vegetal pode ocultar intensa reorganização estrutural e rejuvenescimento florestal, com consequências diretas para a biodiversidade e recursos associados a modos de vida tradicionais, como o pequi (_Caryocar brasiliense_). \
  *Objetivos:* Caracterizou-se a mudança de uso e cobertura do solo e a dinâmica estrutural dos remanescentes florestais na paisagem do Território Quilombola de Pontinha (MG) entre 1985 e 2025, distinguindo floresta persistente de floresta em regeneração e avaliando a perda de habitat funcional para polinizadores do pequi. \
  *Métodos:* Com base na Coleção 11 do MapBiomas (30 m) em intervalos quinquenais (1985–2025; 148.092 ha), quantificaram-se a composição, transições de cobertura, taxas de perda em floresta persistente versus regenerada e métricas espaciais das manchas florestais (área, número, forma, agregação e isolamento por classes de tamanho). \
  *Resultados:* A área florestal declinou de 22,8% (33.698 ha) para 13,7% (20.252 ha), estabilizando-se após 1995. A soma de formações florestal e savânica manteve-se entre 19,0% e 20,8% da paisagem. Contudo, as manchas > 400 ha caíram de 12 para 4 (de 43,6% para 11,1% da área florestal), com aumento do número de manchas pequenas (< 10 ha) e redução contínua da agregação florestal (AI de 87,7% para 83,2%). A floresta persistente presente desde 1985 encolheu para 58,7% da cobertura florestal, enquanto a floresta em regeneração atingiu 41,3% (84 km²). No intervalo 2020–2025, a taxa de perda sobre a área disponível foi quatro vezes maior na floresta regenerada (11,0%) do que na persistente (2,7%). \
  *Conclusões:* A estabilidade aparente da cobertura nativa encobre profundo rejuvenescimento e fragmentação estrutural, transferindo a cobertura para manchas menores, mais isoladas e efêmeras. Essa reorganização compromete a rede de habitat requerida por polinizadores de grande área de vida (morcegos nectarívoros), evidenciando a insuficiência de políticas públicas focadas apenas na proteção individual de árvores em detrimento da configuração da paisagem.
]

#let abstract-en = [
  *Context:* Native vegetation conversion to pasture, silviculture, and agriculture drives habitat loss and fragmentation in the Cerrado. Apparent stability in total forest cover may conceal profound structural reorganization and forest rejuvenation, directly affecting biodiversity and cultural resources such as pequi (_Caryocar brasiliense_). \
  *Objectives:* We characterized land-use and land-cover change and structural reorganization of forest remnants in the Pontinha Quilombola Territory landscape (Minas Gerais, Brazil) across nine dates between 1985 and 2025, distinguishing persistent from regenerating forest to evaluate functional habitat loss for pequi pollinators. \
  *Methods:* Using MapBiomas Collection 11 (30 m) across five-year intervals (1985–2025; 148,092 ha), we quantified landscape composition, transition matrices, loss rates stratified by persistence history, and patch-level structural metrics (number, area, shape, aggregation, and isolation across patch-size classes). \
  *Results:* Forest cover declined from 22.8% (33,698 ha) to 13.7% (20,252 ha), stabilizing after 1995. Total arboreal native vegetation (forest plus savanna) remained between 19.0% and 20.8% of the landscape. However, large patches (> 400 ha) decreased from 12 to 4, dropping from 43.6% to 11.1% of total forest area, while small patches (< 10 ha) proliferated and aggregation continuously eroded (AI from 87.7% to 83.2%). Persistent forest since 1985 shrank to 58.7% of forest cover, while regenerating forest reached 41.3% (84 km²). In 2020–2025, the loss rate per available area was fourfold higher in regenerating (11.0%) than in persistent forest (2.7%). \
  *Conclusions:* Apparent cover stability masks extensive forest rejuvenation and structural disintegration into smaller, more isolated, and ephemeral patches. This turnover jeopardizes the habitat network needed by wide-ranging pollinators (nectarivorous bats), demonstrating that legal frameworks protecting isolated individual trees are inadequate without safeguarding landscape spatial configuration.
]

#set heading(numbering: "1.1.")

// Aplica cabeçalho com título e autores
#show: article.with(
  title: doc-title,
  authors: authors,
)

#line(length: 100%, stroke: 0.3pt)
#v(0.5em)

// Abstract e palavras-chave em forma de grid
#grid(
  columns: (1fr, 2fr),
  gutter: 1.5em,
  [
    *Palavras-chave:* \
    Rejuvenescimento florestal; \
    Polinização por morcegos; \
    Territórios tradicionais; \
    Cerrado; \
    Conectividade da paisagem; \
    _Caryocar brasiliense_

    #v(0.8em)
    *Keywords:* \
    Forest rejuvenation; \
    Bat pollination; \
    Traditional territories; \
    Cerrado; \
    Landscape connectivity

    #v(0.8em)
    *Afiliações:* \
    #render-affiliations(affiliations)

    #v(0.8em)
    *Autor correspondente:* \
    jpmachado-r\@ufmg.br
  ],
  [
    #heading(outlined: false, numbering: none)[Resumo]
    #resumo

    #v(0.8em)
    #heading(outlined: false, numbering: none)[Abstract]
    #abstract-en
  ]
)

#v(0.5em)
#pagebreak()

// Hide anything tagged with <skip>
#show <skip>: none
#show <nota>: none
#show <post-it>: none
#show <projetos-paralelos>: none
#show <citation-needed>: none

// CAPÍTULOS
#include "chapters/1.intro.typ"
#include "chapters/2.methods.typ"
#include "chapters/3.results.typ"
#include "chapters/4.discussion.typ"

#pagebreak()
= Referências Bibliográficas
#bibliography(
  ("refs.bib"),
  style: "springer-basic-author-date",
  title: none,
  full: false
)
