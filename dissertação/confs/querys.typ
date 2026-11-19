= Lembretes e anotações de texto
// Auto-generated Summaries based on tags defined in utils.typ
#context {
  let track-list = (
    (tag: <citation-needed>, title: "Citações para verificar"),
    (tag: <projetos-paralelos>, title: "Projetos futuros para verificar"),
    (tag: <abreviaturas>, title: "Incluir lista de abreviações"),
    (tag: <script>, title: "Scripts úteis do diário"),
  )

  for track in track-list {
    let reminders = query(track.tag)

    if reminders.len() > 0 [
      == ⚠️ #track.title (#reminders.len())

      #for item in reminders [
        - *Page #item.location().page():* #box(
            fill: luma(240),
            inset: (x: 4pt, y: 1pt),
            radius: 2pt
          )[#text(font: "Liberation Mono", size: 0.9em)[
            // Dynamically gets the text to avoid the 'raw' error
            #if "value" in item.fields() [
              #item.value
            ] else if "body" in item.fields() [
              #item.body
            ] else if "text" in item.fields() [
              #item.text
            ] else [
              #item
            ]
          ]]
      ]
    ]
  }
}

#context {
  let notes-list = (
    (tag: <nota>, title: "Anotações"),
    (tag: <post-it>, title: "Lembretes"),
  )

  for note in notes-list {
    let notes-found = query(note.tag)

    if notes-found.len() > 0 [
      == 📝 #note.title (#notes-found.len())

      #for item in notes-found [
        - *Page #item.location().page():* #box(
            fill: luma(240),
            inset: (x: 4pt, y: 1pt),
            radius: 2pt
          )[
            // Dynamically gets the text depending on how the element was tagged
            #if "value" in item.fields() [
              #item.value
            ] else if "body" in item.fields() [
              #item.body
            ] else if "text" in item.fields() [
              #item.text
            ] else [
              #item
            ]
          ]
      ]
    ]
  }
}
