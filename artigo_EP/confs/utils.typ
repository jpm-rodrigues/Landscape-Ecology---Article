// utils.typ
// Custom Functions

// Automaticamente faz a citação ficar em prosa
#let prose(body) = cite(body, form: "prose")




// Reminders e outras paradas
// reminders

#let reminder(body) = [
  #text(fill: rgb("C7AA65"), weight: "bold")[#body] <reminder>
]

// Tagas para puxar depois

// Color + tag for query using metadata to prevent infinite loops
#let ref(body) = [
  #highlight(
    text(fill: rgb("000000"), weight: "bold")[#body]
  )
  #metadata(body) <citation-needed>
]

#let ideia(body) = [
  #text(fill: rgb("65A0C7"), weight: "bold")[#body]
  #metadata(body) <projetos-paralelos>
]

#let abrev(body) = [
  #text(fill: rgb("4eae00"), style: "oblique")[#body]
  #metadata(body) <abreviaturas>
]

#let nota(body) = [
  #block(
    fill: luma(230),
    inset: 8pt,
    radius: 4pt,
  )[#body] <nota>
]

#let post-it(body) = [
  #block(
    fill: rgb("#ffd86e"),
    inset: 8pt,
    radius: 4pt,
  )[#body] <post-it>
]

// Nomeando imagens para clareza textual
// Introdução
//
// Métodos
//
// Resultados
//
// Discussão
//
// Material suplementar
// Outras images
// Comparação do rolê de ML
#let SI_RF_VGBMM = figure(grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 0.5em,
  image("../chapters/images/results/planet.png", width: 100%),
  image("../chapters/images/results/RF_predicted.png", width: 100%),
  image("../chapters/images/results/VBGMM_cetto.png", width: 100%),
))
