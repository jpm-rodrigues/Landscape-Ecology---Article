#import "../confs/temp_conf.typ": *
#let id_reassign = {figtable(
  caption: [Reclassification of land-use and land-cover classes used in this study.],
  columns: (auto, auto, auto, auto),
  align: (left, center, left, center),
  table.header(
    [*MapBiomas Name*], [*MapBiomas \ ID*], [*New Class*], [*New ID*],
  ),
  [Forest formation], [3], [Forest Formation], [1],
  [Savanna formation], [4], [Savanna Formation], [2],
  [Wetland and swampy area], [11], [Grassland Formation], [3],
  [Grassland formation], [12], [Grassland Formation], [3],
  [Rocky outcrop], [29], [Grassland Formation], [3],
  [Forest plantation], [9], [Silviculture], [4],
  [Pasture], [15], [Pasture], [5],
  [Mosaic of uses], [21], [Pasture], [5],
  [Soybean], [39], [Agriculture], [7],
  [Other temporary crops], [41], [Agriculture], [7],
  [Other perennial crops], [48], [Agriculture], [7],
  [Urban area], [24], [Urban Area], [8],
  [Other non-vegetated areas], [25], [Urban Area], [8],
  [Mining], [30], [Mining], [9],
  [River, lake, and ocean], [33], [Water], [10],
)
}
