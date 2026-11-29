#import "@preview/stellar-springer-nature:0.1.0": article, bmhead
#import "confs/utils.typ": *
#import "etc/tables.typ": *
#import "etc/formulas_en.typ": *
#show figure.where(kind: table): set figure.caption(position: top)
#let doc-title = [The patterns of land use change in Maroon community of Pontinha, Brazil]

#set text(lang: "en")
#show "Caryocar brasiliense": set text(style: "italic")
#show: article.with(
  title: doc-title,
  short-title: [The patterns of land use change in Maroon community of Pontinha, Brazil],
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
      department: "Graduate Program in Ecology, Conservation and Wildlife Management, Institute of Biological Sciences",
      institution: "Universidade Federal de Minas Gerais",
      address: "Belo Horizonte, MG, Brazil",
    ),
    (
      id: 2,
      department: "Department of Genetics, Ecology and Evolution, Institute of Biological Sciences",
      institution: "Universidade Federal de Minas Gerais",
      address: "Belo Horizonte, MG, Brazil",
    ),
    (
      id: 3,
      department: "Wildlife Management and Conservation Laboratory, ICB",
      institution: "Universidade Federal de Minas Gerais",
      address: "Belo Horizonte, MG, Brazil",
    ),
    (
      id: 4,
      department: "Center for Remote Sensing, IGC",
      institution: "Universidade Federal de Minas Gerais",
      address: "Belo Horizonte, MG, Brazil",
    ),
  ),
  abstract: [
    *Context:* Native vegetation conversion to pasture, silviculture, and agriculture drives habitat loss and fragmentation in the Cerrado. Apparent stability in total forest cover may conceal profound structural reorganization and forest rejuvenation, directly affecting biodiversity and cultural resources such as pequi (_Caryocar brasiliense_). \
    *Objectives:* We characterized land-use and land-cover change and structural reorganization of forest remnants in the Pontinha Quilombola Territory landscape (Minas Gerais, Brazil) across nine dates between 1985 and 2025, distinguishing persistent from regenerating forest to evaluate functional habitat loss for pequi pollinators. \
    *Methods:* Using MapBiomas Collection 11 (30 m) across five-year intervals (1985–2025; 148,092 ha), we quantified landscape composition, transition matrices, loss rates stratified by persistence history, and patch-level structural metrics (number, area, shape, aggregation, and isolation across patch-size classes). \
    *Results:* Forest cover declined from 22.8% (33,698 ha) to 13.7% (20,252 ha), stabilizing after 1995. Total arboreal native vegetation (forest plus savanna) remained between 19.0% and 20.8% of the landscape. However, large patches (> 400 ha) decreased from 12 to 4, dropping from 43.6% to 11.1% of total forest area, while small patches (< 10 ha) proliferated and aggregation continuously eroded (AI from 87.7% to 83.2%). Persistent forest since 1985 shrank to 58.7% of forest cover, while regenerating forest reached 41.3% (84 km²). In 2020–2025, the loss rate per available area was fourfold higher in regenerating (11.0%) than in persistent forest (2.7%). \
    *Conclusions:* Apparent cover stability masks extensive forest rejuvenation and structural disintegration into smaller, more isolated, and ephemeral patches. This turnover jeopardizes the habitat network needed by wide-ranging pollinators (nectarivorous bats), demonstrating that legal frameworks protecting isolated individual trees are inadequate without safeguarding landscape spatial configuration.
  ],
  keywords: (
    "Forest rejuvenation",
    "Bat pollination",
    "Traditional territories",
    "Cerrado",
    "Landscape connectivity",
    "Caryocar brasiliense",
  ),
)

// Hide drafts and project notes
#show <skip>: none
#show <nota>: none
#show <post-it>: none
#show <projetos-paralelos>: none
#show <citation-needed>: none

// CHAPTERS
#include "chapters/1.intro_en.typ"
#include "chapters/2.methods_en.typ"
#include "chapters/3.results_en.typ"
#include "chapters/4.discussion_en.typ"

// ========================================
// BACKMATTER
// ========================================

#bmhead[Acknowledgments]
We thank the Pontinha Quilombola Territory for welcoming us and sharing their traditional knowledge. We also thank the Coordination for the Improvement of Higher Education Personnel (CAPES) and the Graduate Program in Ecology, Conservation and Wildlife Management (ECMVS/ICB/UFMG) for institutional support, as well as the Graduate Program in Environmental Systems Analysis and Modeling for the opportunity to attend the course.

#heading(numbering: none)[Declarations]
- *Funding:* This study was financed in part by the Coordenação de Aperfeiçoamento de Pessoal de Nível Superior - Brasil (CAPES) - Finance Code 001.
- *Conflict of interest:* The authors declare no conflicts of interest.
- *Data and code availability:* Land-use and land-cover data are publicly available and were obtained from MapBiomas Collection 11 (https://mapbiomas.org/). The R computational scripts used to process landscape metrics and forest transitions are available in the repository at (https://github.com/jpm-rodrigues/Landscape-Ecology---Article).
- *Author contributions:* J.P.M.R.: conceptualization, data curation, formal analysis, methodology, visualization, writing – original draft. M.A.D. and S.C.R.: conceptualization, supervision, review and editing.


// Better bibtex bibliography error fix
#show bibliography: it => {
  show regex("\\\\emph\\{([^}]+)\\}"): m => emph(m.text.slice(6, -1))
  it
}
// Better biblatex bibliography error fix
#show bibliography: it => {
  show regex("\\\\mkbibemph\\{([^}]+)\\}"): m => emph(m.text.slice(11, -1))
  show regex("\\\\mkbibbold\\{([^}]+)\\}"): m => strong(m.text.slice(11, -1))
  show regex("\\\\emph\\{([^}]+)\\}"): m => emph(m.text.slice(6, -1))
  it
}

#bibliography(
  ("refs.bib"),
  style: "springer-basic-author-date",
  title: "References",
  full: false
)
