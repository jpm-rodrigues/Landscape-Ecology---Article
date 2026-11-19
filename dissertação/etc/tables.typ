#import "../confs/temp_conf.typ": *
#let id_reassign = {figtable(
  caption: [Reclassificação dos Usos e Coberturas utilizados no presente trabalho.],
  columns: (auto, auto, auto, auto),
  align: (left, center, left, center),
  table.header(
    [*Nome MapBiomas*], [*ID \ MapBiomas*], [*Nova Classe*], [*Novo ID*],
  ),
  [Formação florestal], [3], [Formação Florestal], [1],
  [Formação savânica], [4], [Formação Savânica], [2],
  [Campo alagado e área pantanosa], [11], [Formação campestre], [3],
  [Formação campestre], [12], [Formação campestre], [3],
  [Afloramento Rochoso], [29], [Formação campestre], [3],
  [Silvicultura], [9], [Silvicultura], [4],
  [Pastagem], [15], [Pastagem], [5],
  [Mosaico de usos], [21], [Pastagem], [5],
  [Soja], [39], [Lavoura (perene)], [6],
  [Outras lavouras temporárias], [41], [Lavoura (anual)], [7],
  [Outras Lavouras Perenes], [48], [Lavoura (perene)], [6],
  [Área urbanizada], [24], [Área urbanizada], [8],
  [Outras Áreas não Vegetadas], [25], [Área urbanizada], [8],
  [Mineração], [30], [Mineração], [9],
  [Rio Lago e Oceano], [33], [Água], [10],
)
}
