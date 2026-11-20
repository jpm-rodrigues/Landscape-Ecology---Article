# Read-only: compara a dinâmica "como está" com a versão corrigida (área real + decomposição completa)
library(terra)
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")
yrs <- seq(1985, 2025, 5)
rs <- lapply(yrs, function(y) rast(sprintf("data/raw/binary_forest_cover/binary_forestmapbiomas_%d.tif", y)))
cs <- cellSize(rs[[1]], unit = "km")
A <- function(r) global(r * cs, "sum", na.rm = TRUE)[1, 1]

prev <- rs[[1]]; pers_prev <- prev; out <- list()
for (i in 2:length(rs)) {
  cur <- rs[[i]]
  stable <- prev * cur
  gain <- ifel(cur - prev > 0, 1, 0)
  loss <- ifel(prev - cur > 0, 1, 0)
  pers <- pers_prev * cur
  pl <- loss * pers_prev                # perda de floresta persistente
  rl <- loss * (1 - pers_prev)          # perda de floresta em regeneração (qualquer idade)
  out[[i - 1]] <- data.frame(
    Year = yrs[i], Forest_km2 = A(cur), Stable_km2 = A(stable), Gain_km2 = A(gain), Loss_km2 = A(loss),
    Persistent_km2 = A(pers), Regen_km2 = A(cur) - A(pers),
    PersLoss_km2 = A(pl), RegenLoss_km2 = A(rl))
  prev <- cur; pers_prev <- pers
}
d <- do.call(rbind, out)
d$Perc_PersLoss <- 100 * d$PersLoss_km2 / d$Loss_km2
d$Perc_RegenLoss <- 100 - d$Perc_PersLoss
d$Perc_Persistent_of_forest <- 100 * d$Persistent_km2 / d$Forest_km2
d$Perc_Regen_of_forest <- 100 - d$Perc_Persistent_of_forest
d$check_stable_plus_gain <- d$Stable_km2 + d$Gain_km2 - d$Forest_km2
write.csv(d, "output/diagnostico/dinamica_corrigida.csv", row.names = FALSE)
print(round(d, 2), row.names = FALSE)
