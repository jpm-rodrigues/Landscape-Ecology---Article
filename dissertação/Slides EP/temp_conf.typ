#set text(lang:"pt", region:"BR")
//  //  //  //  //  //  //  //  //  //  //
//          HEADINGS                     //
//  //  //  //  //  //  //  //  //  //  //

// Ativa a numeração dos títulos
#set heading(numbering: "1.1 ")

//  //  //  //  //  //  //  //  //  //  //
//          LEGENDAS E FIGURAS          //
//  //  //  //  //  //  //  //  //  //  //


// List indentation
#let conf(doc) = {
  set list(
    indent: 1.5em,
  )

  doc
}



#let credit(body) = text(
  fill: luma(70),
  style: "italic",
  size: 14pt,
  body
)



// Fórmula de Referência faltando
#let ref(body) = {
  highlight(
  body)

  body
}

//  //  //  //  //  //  //  //  //  //  //
//          TABELAS                     //
//  //  //  //  //  //  //  //  //  //  //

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
    {
      set text(size: 15pt)
      set par(justify: false, leading: 0.5em)

      table(
        columns: columns,
        stroke: none,
        inset: 4pt,
        align: (col, row) => (
          if row == 0 { left + top }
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

