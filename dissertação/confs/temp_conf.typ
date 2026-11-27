#set text(lang:"pt", region:"BR")
#set heading(numbering: "1.1 ")

// List indentation
#let conf(doc) = {
  set list(indent: 1.5em)
  doc
}

// Função de tabela
#let figtable(
  caption: none,
  columns: auto,
  headers: (),
  ..cells
) = {
  let num-cols = if type(columns) == array { columns.len() } else { columns }

  figure(
    caption: caption,
    kind: table,
    supplement: [Tabela],
    {
      set text(size: 8pt)
      set par(justify: false, leading: 0.5em)

      table(
        columns: columns,
        stroke: none,
        inset: 2pt,
        align: (col, row) => (
          if row == 0 { left + top }
          else if col == 1 or col == (num-cols - 1) { left + horizon }
          else { left + top }
        ),
        table.hline(y: 0, stroke: 1pt),
        ..headers,
        table.hline(y: 1, stroke: 0.5pt),
        ..cells,
        table.hline(stroke: 1pt)
      )
    }
  )
}

// Authors & Affiliations helpers
#let render-authors(authors) = {
  for (i, author) in authors.enumerate() [
    #author.name
    #let keys = if type(author.affiliation) == array {
      author.affiliation
    } else {
      (author.affiliation,)
    }
    #super(keys.join(", "))
    #if i < authors.len() - 1 [\ ]
  ]
}

#let render-affiliations(affiliations) = {
  set text(size: 11pt, style: "italic")
  for (key, inst) in affiliations.pairs() [
    #super[#key] #inst \
  ]
}

#let old_article(
  title: [],
  authors: (),
  body,
) = {
  align(left)[
    #text(size: 18pt, weight: "bold")[#title]
    #v(0.3em)
    #align(left)[
      #render-authors(authors)
    ]
  ]
  // v(1.2em)
  body
}
