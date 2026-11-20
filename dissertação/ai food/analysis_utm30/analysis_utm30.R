# Analise dos resultados recalculados sobre os rasters UTM 30 m (resultado_brutos_utm30.csv)
# Classes de tamanho = as da tese: <10, 10-60, 60-180, 180-400, >400 ha.
# Rodar:  Rscript --vanilla "ai food/analysis_utm30/analysis_utm30.R"   (a partir de dissertação/)
suppressMessages({library(dplyr); library(tidyr)})
options(width = 220, digits = 5)
root <- "/home/jpmr/Mestrado/9. Trabalho final"
out  <- file.path(root, "dissertação/ai food/analysis_utm30")
raw  <- read.csv(file.path(root, "R/main/data/raw/resultado_brutos_utm30.csv"))
old  <- read.csv(file.path(root, "R/main/data/raw/resultado_brutos.csv"))
dyn  <- read.csv(file.path(root, "R/main/output/utm/forest_dynamics_metrics.csv"))

id_names <- c("1"="Formacao florestal","2"="Formacao savanica","3"="Formacao campestre","4"="Silvicultura",
              "5"="Pastagem","6"="Lavoura perene","7"="Lavoura temporaria","8"="Area urbanizada","9"="Mineracao","10"="Agua")

## ---- 0. Integridade --------------------------------------------------------
cat("\n===== 0. INTEGRIDADE =====\n")
cat("niveis:", paste(unique(raw$level), collapse = ", "), " | anos:", paste(unique(raw$date), collapse = " "), "\n")
cls <- raw %>% filter(level == "class")
tot <- cls %>% filter(metric == "ca") %>% group_by(date) %>% summarise(total_ha = sum(value), .groups = "drop")
cat("area total (ha) por ano:\n"); print(as.data.frame(tot))
cat("sum(pland) por ano:\n")
print(cls %>% filter(metric == "pland") %>% group_by(date) %>% summarise(s = sum(value)) %>% as.data.frame())
pt <- raw %>% filter(level == "patch")
chk <- pt %>% filter(metric == "area") %>% group_by(date, class) %>% summarise(n = n(), a = sum(value), .groups = "drop") %>%
  left_join(cls %>% filter(metric == "ca") %>% select(date, class, ca = value), by = c("date", "class")) %>%
  left_join(cls %>% filter(metric == "np") %>% select(date, class, np = value), by = c("date", "class"))
cat("max |sum(area patches) - ca| (ha):", max(abs(chk$a - chk$ca)), " | patches != np:", sum(chk$n != chk$np), "\n")
cat("celula minima de patch (ha):", min(pt$value[pt$metric == "area"]), "(esperado 0.09 = 900 m2)\n")
cat("ENN minimo (m):", min(pt$value[pt$metric == "enn"], na.rm = TRUE), "(esperado 60 = 2 pixels)\n")
cat("ENN valores discretos mais comuns:\n"); print(head(sort(table(round(pt$value[pt$metric == "enn"], 2)), decreasing = TRUE), 6))
A <- mean(tot$total_ha)

## ---- 1. Composicao --------------------------------------------------------
wide <- cls %>% select(date, class, metric, value) %>% pivot_wider(names_from = metric, values_from = value)
cat("\n===== 1. PLAND (%) =====\n")
print(wide %>% select(date, class, pland) %>% mutate(class = id_names[as.character(class)]) %>%
        pivot_wider(names_from = date, values_from = pland) %>% as.data.frame(), digits = 3)
cat("\nCA (ha):\n")
print(wide %>% select(date, class, ca) %>% mutate(class = id_names[as.character(class)]) %>%
        pivot_wider(names_from = date, values_from = ca) %>% as.data.frame(), digits = 6)
cat("\nForest + savanna (ha, %):\n")
print(wide %>% filter(class %in% 1:2) %>% group_by(date) %>% summarise(ha = sum(ca), pct = sum(pland)) %>% as.data.frame())

## ---- 2. Configuracao classe florestal --------------------------------------
cat("\n===== 2. FLORESTA: metricas de classe =====\n")
print(wide %>% filter(class == 1) %>% select(date, np, area_mn, ai, clumpy, contig_mn, cpland) %>% as.data.frame())
cat("\nOutras classes (np, area_mn, ai):\n")
for (k in c(2, 3, 4, 8, 10)) { cat("--", id_names[as.character(k)], "\n")
  print(wide %>% filter(class == k) %>% select(date, ca, np, area_mn, ai) %>% as.data.frame()) }
cat("\nPaisagem (np, ai):\n")
print(raw %>% filter(level == "landscape") %>% select(date, metric, value) %>% pivot_wider(names_from = metric, values_from = value) %>% as.data.frame())

## ---- 3. Classes de tamanho --------------------------------------------------
cat("\n===== 3. CLASSES DE TAMANHO (floresta) =====\n")
patch <- pt %>% select(date, class, id, metric, value) %>% pivot_wider(names_from = metric, values_from = value) %>%
  mutate(size = cut(area, c(0, 10, 60, 180, 400, Inf), labels = c("<10", "10-60", "60-180", "180-400", ">400"), right = FALSE))
sz <- function(cl) { p <- patch %>% filter(class == cl)
  tt <- p %>% group_by(date) %>% summarise(n_tot = n(), a_tot = sum(area), .groups = "drop")
  p %>% group_by(date, size, .drop = FALSE) %>%
    summarise(n = n(), area_ha = sum(area), shape_mean = mean(shape), enn_mean = mean(enn, na.rm = TRUE), .groups = "drop") %>%
    left_join(tt, by = "date") %>% mutate(pct_patches = 100 * n / n_tot, pct_area = 100 * area_ha / a_tot) }
s1 <- sz(1); write.csv(s1, file.path(out, "t_forest_size_classes.csv"), row.names = FALSE)
sh <- function(v) s1 %>% select(size, date, all_of(v)) %>% pivot_wider(names_from = date, values_from = all_of(v)) %>% as.data.frame()
for (v in c("n", "pct_patches", "pct_area", "area_ha", "shape_mean", "enn_mean")) { cat("\n--", v, "\n"); print(sh(v), digits = 4) }
cat("\nForest patch stats:\n")
print(patch %>% filter(class == 1) %>% group_by(date) %>%
  summarise(np = n(), area_max = max(area), lpi = 100 * max(area) / A, top10 = 100 * sum(sort(area, decreasing = TRUE)[1:10]) / sum(area),
            shape_aw = weighted.mean(shape, area), shape_mean = mean(shape),
            enn_mean_lt10 = mean(enn[area < 10], na.rm = TRUE),
            le100 = 100 * mean(enn <= 100, na.rm = TRUE), le200 = 100 * mean(enn <= 200, na.rm = TRUE), .groups = "drop") %>% as.data.frame())
cat("\nSHAPE medio por classe de tamanho, >400 ha: ", paste(round(s1$shape_mean[s1$size == ">400"], 2), collapse = " "), "\n")

## ---- 4. Spearman -----------------------------------------------------------
cat("\n===== 4. SPEARMAN floresta (n=9) =====\n")
tr <- function(x, y) unname(suppressWarnings(cor.test(x, y, method = "spearman"))$estimate)
f <- wide %>% filter(class == 1)
print(sapply(c("np", "area_mn", "ai", "clumpy"), function(m) c(all = tr(f$date, f[[m]]), from1990 = tr(f$date[f$date >= 1990], f[[m]][f$date >= 1990]))))

## ---- 5. Comparacao com a versao anterior (grade ~28.8 m) --------------------
cat("\n===== 5. NOVO (UTM 30 m) vs ANTERIOR (28.8 m), floresta =====\n")
g <- function(d, nm) d %>% filter(level == "class", class == 1, metric %in% c("ca", "np", "ai", "clumpy", "area_mn")) %>%
  select(date, metric, value) %>% pivot_wider(names_from = metric, values_from = value) %>% rename_with(~paste0(.x, "_", nm), -date)
print(left_join(g(old, "old"), g(raw, "new"), by = "date") %>%
        mutate(d_ca_pct = 100 * (ca_new / ca_old - 1), d_np_pct = 100 * (np_new / np_old - 1), d_ai = ai_new - ai_old) %>%
        select(date, ca_old, ca_new, d_ca_pct, np_old, np_new, d_np_pct, ai_old, ai_new, d_ai) %>% as.data.frame())

## ---- 6. Dinamica vs metricas (devem fechar) ---------------------------------
cat("\n===== 6. DINAMICA x METRICAS: area florestal =====\n")
fm <- wide %>% filter(class == 1) %>% select(date, ca_ha = ca)
print(inner_join(dyn %>% transmute(date = Year, forest_km2_dyn = Forest_km2), fm, by = "date") %>%
        mutate(forest_km2_metrics = ca_ha / 100, diff_km2 = forest_km2_dyn - forest_km2_metrics) %>% as.data.frame())
cat("\nDinamica (km2) e % :\n"); print(round(dyn, 2), row.names = FALSE)
