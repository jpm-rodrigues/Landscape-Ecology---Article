#import "@preview/elspub:1.0.0": *
// #import "../src/elspub.typ": *

#show: elspub.with(
  journal: mssp,
  paper-type: none,
  title: [Estabilidade aparente e reorganização estrutural: mudança de uso e cobertura do solo e dinâmica dos remanescentes florestais na paisagem do Território Quilombola de Pontinha],
  keywords: (
    "Ecologia da Paisagem",
    "Mudança do Uso e Cobertura do Solo",
    "Transição florestal",
  ),
  authors: (
    (name: [João Pedro Machado Rodrigues], affiliations: ("a",), corresponding: true, orcid: "0000-0001-2345-6789", email:"jpmachado-r@ufmg.br"),
  ),
  affiliations: (
    "a": [Laboratório de Sistemas Socioecológicos - ICBUFMG],
    "b": [PPG-MSA e PPG-ECMVS - Universidade Federal de Minas Gerais],
  ),
  abstract: [A conversão de vegetação nativa em pastagens e silvicultura é o principal vetor de perda e fragmentação de habitats na paisagem do Território Quilombola de Pontinha (Paraopeba e Caetanópolis, MG). Este trabalho caracterizou a mudança de uso e cobertura do solo e a reorganização estrutural dos remanescentes florestais em nove datas entre 1985 e 2025, com base na Coleção 11 do MapBiomas (30 m), seguindo a proposição de que a estabilidade aparente da cobertura florestal pode ocultar reorganização estrutural. A área florestal declinou de 22,75% (33.698 ha) para 13,68% (20.252 ha) da paisagem (148.092 ha), com a maior parte da queda concentrada no intervalo 1985–1995. A silvicultura cresceu cerca de 16 vezes (de 806 para 12.821 ha). A soma de formações florestal e savânica manteve-se entre 19,0% e 20,8% da paisagem de 1995 a 2025, mas as manchas acima de 400 ha passaram de 12 para 4 e a sua participação na área florestal caiu de 43,6% para 11,1%, enquanto a agregação florestal diminuiu continuamente (AI de 87,7% para 83,2%). A floresta persistente, presente desde 1985, reduziu-se de 92,9% para 58,7% da cobertura florestal, e a floresta em regeneração passou a responder por 41,3% (84 km²). No último intervalo (2020–2025), a taxa de perda sobre a área disponível foi quatro vezes maior na floresta em regeneração (11,0%) do que na persistente (2,7%). Os resultados constituem a linha de base estrutural para a modelagem da conectividade funcional para os polinizadores do pequi (_Caryocar brasiliense_) e para a discussão de políticas públicas incidentes sobre o território, incluindo a regularização fundiária em curso no INCRA há mais de 20 anos e os instrumentos de proteção do pequizeiro e das comunidades tradicionais.
],
  paper-info: (
    year: [2026],
    paper-id: [2018001447],
    volume: [1],
    issn: [7441008102],
    received: [2026],
    revised: [2026],
    accepted: [2026],
    online: [2026],
    doi: "https://doi.org/10.0000/placeholder",
    open: cc-by,
    extra-info: [],
  )
)
= Referências Bibliográficas
#bibliography(
  (
    "refs.bib",
    // "chapters/refs/1_intro.bib",
    // "chapters/refs/2_methods.bib",
    // "chapters/refs/3_results.bib",
    // "chapters/refs/4_discussion.bib"
   ),
  style: "apa",
  title: none,
  full: false
)

#include "/dissertação/chapters/1.intro.typ"
#include "/dissertação/chapters/2.methods.typ"
#include "/dissertação/chapters/3.results.typ"
#include "/dissertação/chapters/4.discussion.typ"
