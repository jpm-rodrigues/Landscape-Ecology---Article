// RS Indices
#let ndvi = $ "NDVI" &&= ("NIR" - "red") / ("NIR" + "red") $
#let ndwi = $ "NDWI" &&= ("green" - "NIR") / ("green" + "NIR") $
#let evi = $ "EVI" &&= 2.5 dot ("NIR" - "red") / ("NIR" + 6.0 dot "red" - 7.5 dot "blue" + 1.0) $
#let savi = $ "SAVI" &&= 1.5 dot ("NIR" - "red") / ("NIR" + "red" + 0.5) $

// Forest Dynamics Analysis
// 1. Pairwise transitions between t_(n-1) and t_n
#let event_stable = $ "Stable"_n = "Forest"_(n-1) dot "Forest"_n $
#let event_gain = $ "Gain"_n = (1 - "Forest"_(n-1)) dot "Forest"_n $
#let event_loss = $ "Loss"_n = "Forest"_(n-1) dot (1 - "Forest"_n) $

// 2. Cumulative trajectory of persistence and regeneration since the baseline year (1985)
#let forest_persistent = $ "Persistent"_n = "Persistent"_(n-1) dot "Forest"_n $
#let forest_regenerating = $ "Regenerating"_n = "Forest"_n dot (1 - "Persistent"_n) $

// 3. Stratification of forest loss by persistence history
#let persistent_loss = $ "Persistent loss"_n = "Loss"_n dot "Persistent"_(n-1) $
#let regenerating_loss = $ "Regenerating loss"_n = "Loss"_n dot (1 - "Persistent"_(n-1)) $
