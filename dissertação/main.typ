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
    email: "jpmachado.r@gmail.com",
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
  A conversão de vegetação nativa em pastagens, silvicultura e agricultura é o principal vetor de perda e fragmentação de habitats na paisagem do Território Quilombola de Pontinha (Paraopeba e Caetanópolis, MG). Este trabalho caracterizou a mudança de uso e cobertura do solo e a reorganização estrutural dos remanescentes florestais em nove datas entre 1985 e 2025, com base na Coleção 11 do MapBiomas (30 m), seguindo a proposição de que a estabilidade aparente da cobertura florestal pode ocultar reorganização estrutural. A área florestal declinou de 22,75% (33.698 ha) para 13,68% (20.252 ha) da paisagem (148.092 ha), com a maior parte da queda concentrada no intervalo 1985–1995. A silvicultura cresceu cerca de 16 vezes (de 806 para 12.821 ha) e a agricultura expandiu mais de 25 vezes (de 177 para 4.532 ha). A soma de formações florestal e savânica manteve-se entre 19,0% e 20,8% da paisagem de 1995 a 2025, mas as manchas acima de 400 ha passaram de 12 para 4 e a sua participação na área florestal caiu de 43,6% para 11,1%, enquanto a agregação florestal diminuiu continuamente (AI de 87,7% para 83,2%). A floresta persistente, presente desde 1985, reduziu-se de 92,9% para 58,7% da cobertura florestal, e a floresta em regeneração passou a responder por 41,3% (84 km²). No último intervalo (2020–2025), a taxa de perda sobre a área disponível foi quatro vezes maior na floresta em regeneração (11,0%) do que na persistente (2,7%). Os resultados constituem a linha de base estrutural para a modelagem da conectividade funcional para os polinizadores do pequi (_Caryocar brasiliense_) e para a discussão de políticas públicas incidentes sobre o território, incluindo a regularização fundiária em curso no INCRA há mais de 20 anos e os instrumentos de proteção do pequizeiro e das comunidades tradicionais.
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
    Ecologia da paisagem \
    Fragmentação Florestal \
    Território Quilombola \
    _Caryocar brasiliense_ \

    #v(0.8em)
    *Afiliações:* \
    #render-affiliations(affiliations)

    *Autor correspondente:* \
   jpmachado-r\@ufmg.br
  ],
  [
    #heading(outlined: false, numbering: none)[Resumo]
    #resumo
  ]
)

#v(0.5em)
// #line(length: 100%, stroke: 0.3pt)

// #outline(depth: 2)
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
  style: "apa",
  title: none,
  full: false
)
