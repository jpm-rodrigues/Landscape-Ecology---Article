# Recalcula a dinamica com area planar (900 m2) a partir dos binarios UTM, so para conferir valores
# (equivale a forest_dynamics.r corrigido, sem escrever rasters).
library(terra)
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")
yrs <- seq(1985, 2025, 5)
rs <- lapply(yrs, function(y) rast(sprintf("data/raw/binary_forest_cover_utm/binary_forest_%d.tif", y)))
A <- function(r) global(r, "sum", na.rm = TRUE)[1, 1] * 0.0009
prev <- rs[[1]]; pp <- prev; out <- list()
for (i in 2:length(rs)) {
  cur <- rs[[i]]; loss <- ifel(prev - cur > 0, 1, 0); pers <- pp * cur
  pl <- loss * pp
  out[[i - 1]] <- data.frame(Year = yrs[i], Forest = A(cur), Stable = A(prev * cur), Gain = A(ifel(cur - prev > 0, 1, 0)),
                             Loss = A(loss), Pers = A(pers), PersLoss = A(pl))
  prev <- cur; pp <- pers
}
d <- do.call(rbind, out)
d$Regen <- d$Forest - d$Pers; d$RegenLoss <- d$Loss - d$PersLoss
d$pctPersLoss <- 100 * d$PersLoss / d$Loss; d$pctRegenLoss <- 100 - d$pctPersLoss
d$pctPers <- 100 * d$Pers / d$Forest; d$pctRegen <- 100 - d$pctPers
d$rate_pers <- NA; d$rate_reg <- NA
for (i in 2:nrow(d)) { d$rate_pers[i] <- 100 * d$PersLoss[i] / d$Pers[i - 1]; d$rate_reg[i] <- 100 * d$RegenLoss[i] / d$Regen[i - 1] }
d$loss_pct_prev_forest <- c(100 * d$Loss[1] / (global(rs[[1]], "sum")[1, 1] * 0.0009), 100 * d$Loss[-1] / d$Forest[-nrow(d)])
write.csv(d, "output/diagnostico/dinamica_planar.csv", row.names = FALSE)
print(round(d, 2), row.names = FALSE)
cat("floresta 1985 km2:", global(rs[[1]], "sum")[1, 1] * 0.0009, "\n")
