#import "@preview/stellar-springer-nature:0.1.0": article, bmhead
#import "confs/utils.typ": *
#import "etc/tables.typ": *
#import "etc/formulas.typ": *
#show figure.where(kind: table): set figure.caption(position: top)
#let doc-title = [Estabilidade aparente e reorganização estrutural: mudança de uso e cobertura do solo e dinâmica dos remanescentes florestais na paisagem do Território Quilombola de Pontinha]

#show: article.with(
  title: doc-title,
  short-title: [Estabilidade aparente e reorganização estrutural da paisagem de Pontinha],
  authors: (
    (
      name: "João Pedro Machado Rodrigues",
      affiliations: (1,),
      corresponding: true,
      email: "jpmachado-r@ufmg.br",
    ),
    (
      name: "Maria Auxiliadora Drumond",
      affiliations: (2, 3),
    ),
    (
      name: "Sónia Carvalho Ribeiro",
      affiliations: (4,),
    ),
  ),
  affiliations: (
    (
      id: 1,
      department: "Programa de Pós-Graduação em Ecologia, Conservação e Manejo da Vida Silvestre, Instituto de Ciências Biológicas",
      institution: "Universidade Federal de Minas Gerais",
      address: "Belo Horizonte, MG, Brasil",
    ),
    (
      id: 2,
      department: "Departamento de Genética, Ecologia e Evolução, Instituto de Ciências Biológicas",
      institution: "Universidade Federal de Minas Gerais",
      address: "Belo Horizonte, MG, Brasil",
    ),
    (
      id: 3,
      department: "Laboratório de Manejo e Conservação da Fauna Silvestre, ICB",
      institution: "Universidade Federal de Minas Gerais",
      address: "Belo Horizonte, MG, Brasil",
    ),
    (
      id: 4,
      department: "Centro de Sensoriamento Remoto, IGC",
      institution: "Universidade Federal de Minas Gerais",
      address: "Belo Horizonte, MG, Brasil",
    ),
  ),
  abstract: [
    *Context:* Native vegetation conversion to pasture, silviculture, and agriculture drives habitat loss and fragmentation in the Cerrado. Apparent stability in total forest cover may conceal profound structural reorganization and forest rejuvenation, directly affecting biodiversity and cultural resources such as pequi (_Caryocar brasiliense_). \
    *Objectives:* We characterized land-use and land-cover change and structural reorganization of forest remnants in the Pontinha Quilombola Territory landscape (Minas Gerais, Brazil) across nine dates between 1985 and 2025, distinguishing persistent from regenerating forest to evaluate functional habitat loss for pequi pollinators. \
    *Methods:* Using MapBiomas Collection 11 (30 m) across five-year intervals (1985–2025; 148,092 ha), we quantified landscape composition, transition matrices, loss rates stratified by persistence history, and patch-level structural metrics (number, area, shape, aggregation, and isolation across patch-size classes). \
    *Results:* Forest cover declined from 22.8% (33,698 ha) to 13.7% (20,252 ha), stabilizing after 1995. Total arboreal native vegetation (forest plus savanna) remained between 19.0% and 20.8% of the landscape. However, large patches (> 400 ha) decreased from 12 to 4, dropping from 43.6% to 11.1% of total forest area, while small patches (< 10 ha) proliferated and aggregation continuously eroded (AI from 87.7% to 83.2%). Persistent forest since 1985 shrank to 58.7% of forest cover, while regenerating forest reached 41.3% (84 km²). In 2020–2025, the loss rate per available area was fourfold higher in regenerating (11.0%) than in persistent forest (2.7%). \
    *Conclusions:* Apparent cover stability masks extensive forest rejuvenation and structural disintegration into smaller, more isolated, and ephemeral patches. This turnover jeopardizes the habitat network needed by wide-ranging pollinators (nectarivorous bats), demonstrating that legal frameworks protecting isolated individual trees are inadequate without safeguarding landscape spatial configuration.

    #v(0.6em)
    #text(weight: "bold")[Resumo:] \
    *Contexto:* A conversão de vegetação nativa em pastagens, silvicultura e agricultura pressiona remanescentes no Cerrado. A estabilidade aparente da cobertura vegetal pode ocultar intensa reorganização estrutural e rejuvenescimento florestal, com consequências diretas para a biodiversidade e recursos associados a modos de vida tradicionais, como o pequi (_Caryocar brasiliense_). \
    *Objetivos:* Caracterizou-se a mudança de uso e cobertura do solo e a dinâmica estrutural dos remanescentes florestais na paisagem do Território Quilombola de Pontinha (MG) entre 1985 e 2025, distinguindo floresta persistente de floresta em regeneração e avaliando a perda de habitat funcional para polinizadores do pequi. \
    *Métodos:* Com base na Coleção 11 do MapBiomas (30 m) em intervalos quinquenais (1985–2025; 148.092 ha), quantificaram-se a composição, transições de cobertura, taxas de perda em floresta persistente versus regenerada e métricas espaciais das manchas florestais (área, número, forma, agregação e isolamento por classes de tamanho). \
    *Resultados:* A área florestal declinou de 22,8% (33.698 ha) para 13,7% (20.252 ha), estabilizando-se após 1995. A soma de formações florestal e savânica manteve-se entre 19,0% e 20,8% da paisagem. Contudo, as manchas > 400 ha caíram de 12 para 4 (de 43,6% para 11,1% da área florestal), com aumento do número de manchas pequenas (< 10 ha) e redução contínua da agregação florestal (AI de 87,7% para 83,2%). A floresta persistente presente desde 1985 encolheu para 58,7% da cobertura florestal, enquanto a floresta em regeneração atingiu 41,3% (84 km²). No intervalo 2020–2025, a taxa de perda sobre a área disponível foi quatro vezes maior na floresta regenerada (11,0%) do que na persistente (2,7%). \
    *Conclusões:* A estabilidade aparente da cobertura nativa encobre profundo rejuvenescimento e fragmentação estrutural, transferindo a cobertura para manchas menores, mais isoladas e efêmeras. Essa reorganização compromete a rede de habitat requerida por polinizadores de grande área de vida (morcegos nectarívoros), evidenciando a insuficiência de políticas públicas focadas apenas na proteção individual de árvores em detrimento da configuração da paisagem.
  ],
  keywords: (
    "Forest rejuvenation",
    "Bat pollination",
    "Traditional territories",
    "Cerrado",
    "Landscape connectivity",
    "Caryocar brasiliense",
    "Rejuvenescimento florestal",
    "Polinização por morcegos",
  ),
)

// Hide drafts and project notes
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

// ========================================
// BACKMATTER
// ========================================

#bmhead[Agradecimentos]
Ao Território Quilombola de Pontinha pelo acolhimento e partilha de saberes. À Coordenação de Aperfeiçoamento de Pessoal de Nível Superior (CAPES) e ao Programa de Pós-Graduação em Ecologia, Conservação e Manejo da Vida Silvestre (ECMVS/ICB/UFMG) e ao pelo apoio institucional e ao Programa de Pós Graduação em Análise e Modelagem de Sistemas Ambientais pela oportunidade da cursar a disciplina.

#heading(numbering: none)[Declarações]
- *Financiamento:* O presente trabalho foi realizado com apoio da Coordenação de Aperfeiçoamento de Pessoal de Nível Superior - Brasil (CAPES) - Código de Financiamento 001.
- *Conflito de interesses:* Os autores declaram não haver conflitos de interesse.
- *Disponibilidade de dados e código:* Os dados de uso e cobertura do solo são públicos e foram obtidos da Coleção 11 do MapBiomas (https://mapbiomas.org/). Os scripts computacionais em linguagem R utilizados para o processamento das métricas e das transições florestais estão  disponíveis no repositório de link (https://github.com/jpm-rodrigues/Landscape-Ecology---Article).
- *Contribuição dos autores:* J.P.M.R.: conceituação, curadoria de dados, análise formal, metodologia, visualização, redação do rascunho original. M.A.D. e S.C.R.: conceituação, supervisão, revisão e edição.





#bibliography(
  (
    "refs/1.intro_en.bib",
    "refs/2.methods_en.bib",
    "refs/3.results_en.bib",
    "refs/4.discussion_en.bib",
    ),
  title: "Referências Bibliográficas",
  full: false
)
