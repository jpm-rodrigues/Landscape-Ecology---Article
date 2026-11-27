// Índices RS
#let ndvi = $ "NDVI" &&= ("NIR" - "red") / ("NIR" + "red") $
#let ndwi = $ "NDWI" &&= ("green" - "NIR") / ("green" + "NIR") $
#let evi = $ "EVI" &&= 2.5 dot ("NIR" - "red") / ("NIR" + 6.0 dot "red" - 7.5 dot "blue" + 1.0) $
#let savi = $ "SAVI" &&= 1.5 dot ("NIR" - "red") / ("NIR" + "red" + 0.5) $

// Análise da Dinâmica Florestal
// 1. Transições par a par entre t_(n-1) e t_n
#let event_stable = $ "Estável"_n = "Floresta"_(n-1) dot "Floresta"_n $
#let event_gain = $ "Ganho"_n = (1 - "Floresta"_(n-1)) dot "Floresta"_n $
#let event_loss = $ "Perda"_n = "Floresta"_(n-1) dot (1 - "Floresta"_n) $

// 2. Trajetória cumulativa de persistência e regeneração desde o ano-base (1985)
#let forest_persistent = $ "Persistente"_n = "Persistente"_(n-1) dot "Floresta"_n $
#let forest_regenerating = $ "Regeneração"_n = "Floresta"_n dot (1 - "Persistente"_n) $

// 3. Estratificação da perda florestal por histórico de persistência
#let persistent_loss = $ "Perda persistente"_n = "Perda"_n dot "Persistente"_(n-1) $
#let regenerating_loss = $ "Perda em regeneração"_n = "Perda"_n dot (1 - "Persistente"_(n-1)) $
