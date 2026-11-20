library(terra)
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")
r <- rast("data/raw/binary_forest_cover_utm/binary_forest_2025.tif")
cat("lonlat:", is.lonlat(r), " res:", res(r), "\n")
cs_ell <- global(cellSize(r, unit = "m"), c("min", "mean", "max"))
cs_pl  <- global(cellSize(r, unit = "m", transform = FALSE), c("min", "mean", "max"))
cat("cellSize default (elipsoidal) m2:\n"); print(cs_ell)
cat("cellSize transform=FALSE (planar) m2:\n"); print(cs_pl)
n <- global(r, "sum", na.rm = TRUE)[1, 1]
cat("n celulas floresta 2025:", n, "\n")
cat("km2 elipsoidal:", global(r * cellSize(r, unit = "km"), "sum", na.rm = TRUE)[1, 1], "\n")
cat("km2 planar    :", global(r * cellSize(r, unit = "km", transform = FALSE), "sum", na.rm = TRUE)[1, 1], "\n")
cat("n * 0.0009    :", n * 0.0009, "\n")
e <- expanse(r, unit = "km", byValue = TRUE); print(e)
e2 <- expanse(r, unit = "km", byValue = TRUE, transform = FALSE); print(e2)

# taxas de perda 2020-2025 e Spearman da savana
d <- read.csv("output/utm/forest_dynamics_metrics.csv")
l <- d[d$Year == 2025, ]; p <- d[d$Year == 2020, ]
pl <- l$Loss_km2 * l$Persistent_Loss_perc / 100; rl <- l$Loss_km2 - pl
cat(sprintf("\nperda pers 2025: %.2f km2 / persist 2020 %.2f = %.2f%% ; perda reg %.2f / reg 2020 %.2f = %.2f%%\n",
            pl, p$Persistent_km2, 100 * pl / p$Persistent_km2, rl, p$Regenerating_km2, 100 * rl / p$Regenerating_km2))
m <- read.csv("data/raw/resultado_brutos_utm30.csv")
s <- m[m$level == "class" & m$class == 2 & m$metric %in% c("ai", "np", "area_mn"), ]
for (mt in c("ai", "np", "area_mn")) { x <- s[s$metric == mt, ]; t <- suppressWarnings(cor.test(x$date, x$value, method = "spearman"))
  cat(sprintf("savana %s: rho=%.2f p=%.3f\n", mt, t$estimate, t$p.value)) }
