#import "@local/diretrizes-UFMG:0.0.0": *
#import "etc/tables.typ"
// numbering para formulas (permite citar)
#set math.equation(numbering: "(1)")

// Change "Figure" to your desired text (e.g., "Fig." or "Figura")
#set figure(supplement: [Fig.])

// Change "Equation" to your desired text (e.g., "Eq." or "Equação")
#set math.equation(supplement: [Eq.])

// text
#set text(lang: "pt", region:"br")
#set page(
    paper: "a4",
    margin: (top: 2cm, left: 2cm, right: 2cm, bottom: 2cm),
  )
// main.typ document metadata
#let orientadores = ("Maria Auxiliadora Drumond", "Sónia Carvalho Ribeiro")
#set document(
  title: [Paisagem passadas e cenários futuros:  uma avaliação histórica da mudança do uso e cobertura do solo na Paisagem de Pontinha e seus impactos em serviços ecossistêmicos.],
  author: ("João Pedro Machado Rodrigues"),
  )
// // Capa de rosto
// #show: ufmg-capa-rosto.with(
  // unidade: "Instituto de Ciências Biológicas",
  // programa: "Progama de Pós-graduação em Ecologia, Conservação e Manejo da Vida Silvestre",
  // autor: [#context document.author.join(", ")],
  // titulo: "Projeto de Pesquisa",
  // subtitulo: none,
  // local: "Belo Horizonte",
  // ano: "2026",
  // natureza: "",
  // orientador: "Maria Auxiliadora Drumond",
  // coorientador: "Sónia Carvalho Ribeiro",
  // )


// Configurações
#import "confs/temp_conf.typ": *
#set page(numbering: "1")
#show: conf
#set par(justify: true)
// Legendas
// Tabelas acima
#show figure.where(kind: table): set figure.caption(
  position: top,
)
// Figuras abaixo
#show figure.where(kind: figure): set figure.caption(
  position: top,
)

// Início do meu rolê de diário
//#include "confs/querys.typ"
//#pagebreak()

// Início do Texto

// Título, disciplina e autores
#text(size:10pt, title())
*Discente*: \
#context document.author.join(", ")\
*Orientadoras*: \
#context orientadores.join("
")

= Resumo
Rasters de uso e cobertura do solo da coleção histórica (1985-2025) na resolução 30m para a região de Pontinha (Caetanópolis e Paraopeba) foram obtidos, e script no R para calcular métricas da paisagem já operacional.
Imagens de satélite em resolução 3m estão disponíveis e Modelos de Classificação de Uso e Cobertura de solo para classifica-las já estão operacionais, mas sendo necessário ajustes para melhorar o resultado.
Minha pergunta inicial era como as diferentes governanças na área de estudo influenciaram na LUCC, fragmentação e entrega de serviços ecossistêmicos (comparando território efetivamente ocupado e território total do quilombo, bem como outras áreas do município).
Ainda não sei muito bem como avaliar a LUCC. Para a avaliação de serviços ecossistêmicos, analisei a suite de modelos InVEST, mas não senti que os modelos não apresentam muita relevância para a comunidade (exceto modelos de avaliação de risco e geração de cenário, que não estão ligados a serviços ecossistêmicos).
Dessa maneira, recentemente tenho pensado em modelar a conectividade funcional da paisagem para morcegos nectarívoros, o que acredito ser mais relevante para pontinha, com foco em avaliar a resiliência da cadeia produtiva e manutenção das práticas tradicionais, e realizar a co-criação de cenários com a comunidade.

#set heading(numbering: "1.1.") // ta aqui para não contar como página

#line(length: 100%, stroke: 0.3pt)


#outline(depth: 2)
#pagebreak()

// Hide anything tagged with <skip>
// Desativar isso para poder juntar numa bibliografia única no final
#show <skip>: none
#show <nota>: none
#show <post-it>: none
#show <projetos-paralelos>: none
#show <citation-needed>: none


// CAPÍTULOS
// #include "chapters/1.intro.typ"
#include "chapters/2.methods.typ"
#include "chapters/3.results.typ"
// #include "chapters/4.discussion.typ"

#pagebreak()
TIRAR DEPOIS PRA JUNTAR NUM DOC SÓ SEM BIBLIOGRAFIA NO MEIO
// Não vai funcionar por enquanto por conta de bibliografias duplicadas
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
