# Diagnóstico read-only: por que as áreas de forest_dynamics.r excedem as das métricas de paisagem?
library(terra)
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")

f <- function(y) rast(sprintf("data/raw/binary_forest_cover/binary_forestmapbiomas_%d.tif", y))
rc <- function(y) rast(sprintf("data/raw/5y_reclassify/reclass_mapbiomas_%d.tif", y))

r85 <- f(1985)
cat("== Raster binário 1985 ==\n"); print(r85)
cat("CRS é lon/lat?", is.lonlat(r85), "\n")
cat("res:", res(r85), "\n")
cs <- cellSize(r85, unit = "m")
cat("área de célula (m2) min/mean/max:", unlist(global(cs, c("min", "mean", "max"))), "\n")

# 1) Área florestal 1990: contagem*900 vs área real vs mapa reclassificado (classe 1)
for (y in c(1985, 1990, 2025)) {
  b <- f(y)
  n <- global(b, "sum", na.rm = TRUE)[1, 1]
  real_km2 <- global(b * cellSize(b, unit = "km"), "sum", na.rm = TRUE)[1, 1]
  cat(sprintf("%d  binário: n=%d  n*0.0009=%.2f km2  area real=%.2f km2  razao=%.4f\n",
              y, n, n * 0.0009, real_km2, n * 0.0009 / real_km2))
}

# 2) Binário (forest.tif) vs classe 1 do reclass: são o mesmo conjunto?
for (y in c(1985, 1990, 2025)) {
  b <- f(y); r <- rc(y)
  nb <- global(b, "sum", na.rm = TRUE)[1, 1]
  nr <- global(r == 1, "sum", na.rm = TRUE)[1, 1]
  cat(sprintf("%d  binário(sum)=%d  reclass==1 (sum)=%d\n", y, nb, nr))
}
cat("\nValores únicos binário 1990:\n"); print(unique(values(f(1990))))
cat("\nBinário forestreclass 1990 (soma):\n")
print(global(rast("data/raw/binary_forest_cover/binary_forestreclass_mapbiomas_1990.tif"), "sum", na.rm = TRUE))

# 3) Decomposição da perda: persistent_loss + regenerating_loss == loss ?
yrs <- seq(1990, 2025, 5)
for (y in yrs) {
  d <- "data/raw/binary_forest_cover/"
  L  <- global(rast(sprintf("%sloss_%d.tif", d, y)), "sum", na.rm = TRUE)[1, 1]
  P  <- global(rast(sprintf("%spersistent_loss_%d.tif", d, y)), "sum", na.rm = TRUE)[1, 1]
  rg <- file.path(d, sprintf("regenerating_loss_%d.tif", y))
  R  <- if (file.exists(rg)) global(rast(rg), "sum", na.rm = TRUE)[1, 1] else NA
  cat(sprintf("%d  loss=%d  pers=%d  regen=%s  pers+regen=%s  nao_atribuido=%s  (pct pers/(p+r)=%.1f ; pct pers/loss=%.1f)\n",
              y, L, P, R, P + R, L - P - R, 100 * P / (P + R), 100 * P / L))
}
