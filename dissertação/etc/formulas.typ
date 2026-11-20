// Índices RS
#let ndvi = $ "NDVI" &&= ("NIR" - "red") / ("NIR" + "red") $
#let ndwi = $ "NDWI" &&= ("green" - "NIR") / ("green" + "NIR") $
#let evi = $ "EVI" &&= 2.5 dot ("NIR" - "red") / ("NIR" + 6.0 dot "red" - 7.5 dot "blue" + 1.0) $
#let savi = $ "SAVI" &&= 1.5 dot ("NIR" - "red") / ("NIR" + "red" + 0.5) $

// Análise da Dinâmica Florestal
#let event_stable = $ "Estável"_n = "Estável"_(n-1) dot "Floresta"_n $
#let event_gain = $ "Ganho"_n = "Floresta"_n - "Floresta"_(n-1) $
#let event_loss = $ "Perda"_n = "Floresta"_(n-1) - "Floresta"_n $
#let persistent_loss = $ "Perda persistente"_n = "Perda"_n dot "Estável"_(n-1) $
#let regenerating_loss = $ "Perda regeneração"_n = "Perda"_n dot (1 - "Persistente"_(n-1)) $
