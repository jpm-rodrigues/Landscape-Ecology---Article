#set text(lang:"pt", region:"br")
// Ativa a numeração dos títulos
#set heading(numbering: "1.1 ")


// List indentation
#let conf(doc) = {
  set list(
    indent: 1.5em,
  )

  doc
}

// Função de tabela
#let figtable(
  caption: none,
  columns: auto,
  headers: (),
  ..cells
) = {
  // Identifica o número de colunas para a lógica de alinhamento
  let num-cols = if type(columns) == array { columns.len() } else { columns }

  figure(
    caption: caption,
    kind: table,
    supplement: [Tabela],
    {
      set text(size: 8pt)
      set par(justify: false, )

      table(
        columns: columns,
        stroke: none,
        inset: 2pt,
        align: (col, row) => (
          if row == 0 {left + top}
          else if col == 1 or col == (num-cols - 1) { left + top }
          else { left + top }
        ),

        table.hline(y: 0, stroke: 1pt),
        ..headers,
        table.hline(y: 1, stroke: 0.5pt),

        ..cells,

        table.hline(stroke: 1pt) // Insere automaticamente a linha no final da tabela
      )
    }
  )
}


// Elsupb stuf
//
// // conf.typ (or entry.typ)
#let my-template(
  title: [],
  authors: (),
  affiliations: (:),
  body,
) = {
  // 1. Render Title
  align(center)[
    #text(size: 16pt, weight: "bold")[#title]
    #v(0.8em)

    // 2. Render Authors with superscript affiliation keys
    #for (i, author) in authors.enumerate() [
      #author.name
      // Handle either a single affiliation string ("a") or multiple (("a", "b"))
      #let keys = if type(author.affiliation) == array {
        author.affiliation
      } else {
        (author.affiliation,)
      }
      #super(keys.join(","))
      // Add comma between authors
      #if i < authors.len() - 1 [, ]
    ]

    #v(0.6em)

    // 3. Render Affiliations list matched by key
    #set text(size: 9pt, style: "italic")
    #for (key, inst) in affiliations.pairs() [
      #super[#key] #inst \
    ]
  ]

  v(1.5em)
  body
}
