# Compara areas por classe: (A) raster geografico original com area real por celula,
# (B) novo raster UTM 30 m, (C) metricas atuais (resultado_brutos.csv, UTM ~28.83 m).
library(terra)
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")
yrs <- seq(1985, 2025, 5)

area_by_class <- function(f) {
  r <- rast(f)
  e <- expanse(r, unit = "ha", byValue = TRUE)
  setNames(e$area, e$value)
}
res <- list()
for (y in yrs) {
  a <- area_by_class(sprintf("data/raw/5y_reclassify/reclass_mapbiomas_%d.tif", y))
  b <- area_by_class(sprintf("data/raw/5y_reclassify_utm/reclass_mapbiomas_%d.tif", y))
  ids <- as.character(1:10)
  A <- a[ids]; B <- b[ids]; A[is.na(A)] <- 0; B[is.na(B)] <- 0
  res[[as.character(y)]] <- data.frame(year = y, class = 1:10, geo_ha = as.numeric(A), utm_ha = as.numeric(B))
}
d <- do.call(rbind, res)

m <- read.csv("data/raw/resultado_brutos.csv")
m <- m[m$level == "class" & m$metric == "ca", c("date", "class", "value")]
names(m) <- c("year", "class", "metrics_ha")
d <- merge(d, m, by = c("year", "class"), all.x = TRUE)
d$utm_vs_geo_pct <- 100 * (d$utm_ha - d$geo_ha) / d$geo_ha
d$utm_vs_metrics_pct <- 100 * (d$utm_ha - d$metrics_ha) / d$metrics_ha
write.csv(d, "output/diagnostico/compara_projecao.csv", row.names = FALSE)

cat("\n== Area total (ha) por ano ==\n")
print(aggregate(cbind(geo_ha, utm_ha, metrics_ha) ~ year, d, sum))

cat("\n== Diferenca % UTM 30 m vs geografico (area real), classes grandes ==\n")
print(round(reshape(d[d$class %in% c(1, 2, 3, 4, 5), c("year", "class", "utm_vs_geo_pct")],
                    idvar = "year", timevar = "class", direction = "wide"), 2), row.names = FALSE)
cat("\n== Diferenca % UTM 30 m vs metricas atuais (28.83 m) ==\n")
print(round(reshape(d[d$class %in% c(1, 2, 3, 4, 5), c("year", "class", "utm_vs_metrics_pct")],
                    idvar = "year", timevar = "class", direction = "wide"), 2), row.names = FALSE)

cat("\n== Celulas NA e identidade dos binarios ==\n")
u <- rast("data/raw/5y_reclassify_utm/reclass_mapbiomas_1990.tif")
cat("NA cells UTM 1990:", global(is.na(u), "sum")[1, 1], "de", ncell(u), "\n")
cat("class 1 antigo binario == reclass==1 (pixel a pixel, 1990):",
    all(values(rast("data/raw/binary_forest_cover/binary_forestmapbiomas_1990.tif")) ==
        values(rast("data/raw/5y_reclassify/reclass_mapbiomas_1990.tif") == 1)), "\n")
