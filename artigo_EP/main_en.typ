#import "@preview/stellar-springer-nature:0.1.0": article, bmhead
#import "confs/utils.typ": *
#import "etc/tables.typ": *
#import "etc/formulas_en.typ": *
#show figure.where(kind: table): set figure.caption(position: top)
#let doc-title = [The patterns of land use change in Maroon community of Pontinha, Brazil]

#set text(lang: "en")
#show "Caryocar brasiliense": set text(style: "italic")

#show text.where(text: "Abstract "): none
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
  abstract: {
    [*Context:* Conversion of native Neotropical vegetation to pastures, silviculture, and croplands drives habitat loss across the Cerrado–Atlantic Forest ecotone. Apparent stability in total tree cover can conceal structural reorganization and forest rejuvenation, compromising carrying capacity for culturally vital species such as pequi (_Caryocar brasiliense_) and its bat pollinators (_Glossophaga soricina_ and _Anoura geoffroyi_).

    *Objectives:* We evaluated four-decade (1985–2025) native arboreal cover reorganization in the Pontinha landscape (Minas Gerais, Brazil), testing whether net cover stability masks continuous stand rejuvenation and whether quilombola land tenure buffers against clearing relative to topographically matched surroundings.

    *Methods:* Using MapBiomas Collection 11 (30 m resolution), we tracked unified native arboreal cover (Forest + Savanna) across 40 annual transitions (1985–2025), partitioning persistent old-growth stands (since 1985) from secondary regrowth and quantifying annual clearing rates across five tenure zones. Topographic confounding was controlled via 1:1 nearest-neighbor Mahalanobis matching ($3,265$ sample pairs balanced on elevation and slope).

    *Results:* Native arboreal cover declined from $31.13\%$ ($461.08 "km"^2$) in 1985 to $20.47\%$ ($303.16 "km"^2$) in 2025, stabilizing post-1995. However, persistent arboreal cover fell to $50.64\%$ ($153.52 "km"^2$) of standing habitat as post-1985 regrowth reached $49.36\%$ ($149.64 "km"^2$), with $2.4$-fold higher annual clearing rates in regenerating stands (median $4.23\% "yr"^(-1)$) than persistent stands ($1.75\% "yr"^(-1)$). Pooled Rural Environmental Registry (CAR) comparisons showed no overall buffering ($"ATT" = +1.26 "pp"$, $p = 0.2376$), masking sharp internal divergence: the occupied community core (`Ocupada`, $1,182 "ha"$) retained $40.30\%$ arboreal and $22.65\%$ persistent cover in 2025 with minimal silviculture ($0.63\%$), whereas the untitled CAR sector (`CAR_nao_ocupada`) dropped to $22.66\%$ arboreal cover ($14.15\%$ silviculture), converging toward the external matrix.

    *Conclusions:* Net cover stability conceals rapid stand rejuvenation and secondary turnover. Protective buffering depends strictly on _de facto_ collective stewardship, showing that isolated tree-protection laws require collective tenure security and landscape-scale remnant conservation.]
  },
  keywords: (
    "Forest rejuvenation",
    "Bat pollination",
    "Traditional territories",
    "Cerrado",
    "Landscape connectivity",
    "Caryocar brasiliense",
  ),
)
#show text.where(text: "Abstract"): it => it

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
