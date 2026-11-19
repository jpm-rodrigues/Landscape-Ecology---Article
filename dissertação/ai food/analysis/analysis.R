# Analysis of landscape-metric results (resultado_brutos.csv)
# Mirrors the structural analysis in Morales & Valente (2026): LULC composition,
# forest patch size classes (SP Forest Inventory thresholds), shape and ENN.
# Run from the project root:  Rscript "ai food/analysis/analysis.R"
suppressMessages({library(dplyr); library(tidyr); library(ggplot2); library(scales)})
options(width = 200, digits = 4)

out <- "ai food/analysis"
raw <- read.csv("ai food/resultado_brutos.csv")

id_names <- c("1"="Formação florestal","2"="Formação savânica","3"="Formação campestre",
              "4"="Silvicultura","5"="Pastagem","6"="Lavoura (perene)","7"="Lavoura (temporária)",
              "8"="Área urbanizada","9"="Mineração","10"="Água")
id_colors <- c("Formação florestal"="#1f8d49","Formação savânica"="#7dc975","Formação campestre"="#d6bc74",
               "Silvicultura"="#7a5900","Pastagem"="#edde8e","Lavoura (perene)"="#d082de",
               "Lavoura (temporária)"="#C27BA0","Área urbanizada"="#d4271e","Mineração"="#9c0027","Água"="#2532e4")
lab <- function(x) factor(id_names[as.character(x)], levels = id_names)

cls <- raw %>% filter(level == "class") %>%
  mutate(classe = lab(class)) %>% select(date, class, classe, metric, value)
wide <- cls %>% select(-class) %>% pivot_wider(names_from = metric, values_from = value)

# ---- 1. LULC composition --------------------------------------------------
pl <- wide %>% select(classe, date, pland) %>% pivot_wider(names_from = date, values_from = pland)
write.csv(pl, file.path(out, "t1_pland.csv"), row.names = FALSE)
ca <- wide %>% select(classe, date, ca) %>% pivot_wider(names_from = date, values_from = ca)
write.csv(ca, file.path(out, "t1_ca_ha.csv"), row.names = FALSE)

delta <- wide %>% select(classe, date, ca) %>%
  pivot_wider(names_from = date, values_from = ca) %>%
  transmute(classe,
            ca_1985 = `1985`, ca_2010 = `2010`, ca_2025 = `2025`,
            d_85_25_ha = `2025` - `1985`, d_85_25_pct = 100 * (`2025` / `1985` - 1),
            d_85_10_ha = `2010` - `1985`, d_10_25_ha = `2025` - `2010`)
write.csv(delta, file.path(out, "t1_delta.csv"), row.names = FALSE)
cat("\n== Delta area (ha)\n"); print(as.data.frame(delta))

# native woody vegetation (1+2) and native (1+2+3)
nat <- wide %>% filter(classe %in% c("Formação florestal","Formação savânica","Formação campestre")) %>%
  group_by(date) %>% summarise(ca = sum(ca), np = sum(np), .groups = "drop")
woody <- wide %>% filter(classe %in% c("Formação florestal","Formação savânica")) %>%
  group_by(date) %>% summarise(ca_ha = sum(ca), pland = sum(pland), np = sum(np), .groups = "drop")
cat("\n== Forest + savanna\n"); print(as.data.frame(woody))
cat("\n== All native (F+S+C), ha\n"); print(as.data.frame(nat))
write.csv(woody, file.path(out, "t1_forest_plus_savanna.csv"), row.names = FALSE)

p1 <- ggplot(wide, aes(date, pland, fill = classe)) + geom_col() +
  scale_fill_manual(values = id_colors, name = NULL) + scale_x_continuous(breaks = unique(wide$date)) +
  labs(x = NULL, y = "% da paisagem", title = "Composição do uso e cobertura da terra") + theme_minimal()
ggsave(file.path(out, "f1_pland.png"), p1, width = 8, height = 5, dpi = 200)

# ---- 2. Class-level configuration metrics ----------------------------------
keep <- wide %>% filter(classe %in% levels(classe)[c(1,2,3,4,5,8)])
long <- keep %>% select(classe, date, np, area_mn, ai, clumpy, contig_mn) %>%
  pivot_longer(-c(classe, date), names_to = "metrica", values_to = "valor")
p2 <- ggplot(long, aes(date, valor, colour = classe)) + geom_line() + geom_point(size = 1) +
  facet_wrap(~metrica, scales = "free_y") + scale_colour_manual(values = id_colors, name = NULL) +
  scale_x_continuous(breaks = seq(1985, 2025, 10)) + labs(x = NULL, y = NULL) + theme_minimal()
ggsave(file.path(out, "f2_class_metrics.png"), p2, width = 10, height = 6, dpi = 200)

# ---- 3. Patch-level: size classes -----------------------------------------
patch <- raw %>% filter(level == "patch") %>% select(date, class, id, metric, value) %>%
  pivot_wider(names_from = metric, values_from = value) %>%
  mutate(size = cut(area, c(0, 10, 50, 100, 400, Inf),
                    labels = c("<10 ha", "10-50 ha", "50-100 ha", "100-400 ha", ">400 ha"), right = FALSE))

size_tab <- function(cl) {
  p <- patch %>% filter(class == cl)
  tot <- p %>% group_by(date) %>% summarise(n_tot = n(), a_tot = sum(area), .groups = "drop")
  p %>% group_by(date, size, .drop = FALSE) %>%
    summarise(n = n(), area_ha = sum(area), shape_mean = mean(shape), shape_med = median(shape),
              enn_mean = mean(enn, na.rm = TRUE), enn_med = median(enn, na.rm = TRUE), .groups = "drop") %>%
    left_join(tot, by = "date") %>%
    mutate(pct_patches = 100 * n / n_tot, pct_area = 100 * area_ha / a_tot)
}
sz1 <- size_tab(1); sz2 <- size_tab(2)
write.csv(sz1, file.path(out, "t2_forest_size_classes.csv"), row.names = FALSE)
write.csv(sz2, file.path(out, "t2_savanna_size_classes.csv"), row.names = FALSE)

show <- function(t, v) t %>% select(size, date, all_of(v)) %>% pivot_wider(names_from = date, values_from = all_of(v)) %>% as.data.frame()
for (v in c("n", "pct_patches", "pct_area", "area_ha", "shape_mean", "enn_mean", "enn_med")) {
  cat("\n== Forest:", v, "\n"); print(show(sz1, v))
}
for (v in c("n", "pct_area")) { cat("\n== Savanna:", v, "\n"); print(show(sz2, v)) }

# whole-patch stats (all patches of a class)
pst <- function(cl) patch %>% filter(class == cl) %>% group_by(date) %>%
  summarise(np = n(), area_mean = mean(area), area_med = median(area), area_max = max(area),
            lpi = 100 * max(area) / 148091, shape_mean = mean(shape), shape_med = median(shape),
            enn_mean = mean(enn, na.rm = TRUE), enn_med = median(enn, na.rm = TRUE),
            top10_share = 100 * sum(sort(area, decreasing = TRUE)[1:10]) / sum(area), .groups = "drop")
cat("\n== Forest patch stats\n"); print(as.data.frame(pst(1)))
cat("\n== Savanna patch stats\n"); print(as.data.frame(pst(2)))
write.csv(pst(1), file.path(out, "t3_forest_patch_stats.csv"), row.names = FALSE)

# area-weighted shape (large patches dominate forest area)
cat("\n== Forest area-weighted shape\n")
print(patch %>% filter(class == 1) %>% group_by(date) %>% summarise(shape_aw = weighted.mean(shape, area)) %>% as.data.frame())

# largest-patch distance fractions: proportion of forest patches with ENN < thresholds
cat("\n== Forest: % of patches with ENN <= 100/200/500 m\n")
print(patch %>% filter(class == 1) %>% group_by(date) %>%
  summarise(le100 = 100 * mean(enn <= 100), le200 = 100 * mean(enn <= 200), le500 = 100 * mean(enn <= 500),
            .groups = "drop") %>% as.data.frame())

# area share of forest in patches <10ha that are within 200 m of a neighbour
# ---- 4. Figures for size classes ------------------------------------------
fig_sz <- function(t, title, fn) {
  d <- t %>% select(date, size, n, pct_area, shape_mean, enn_mean) %>%
    pivot_longer(c(n, pct_area, shape_mean, enn_mean), names_to = "m", values_to = "v") %>%
    mutate(m = recode(m, n = "N de fragmentos", pct_area = "% da área", shape_mean = "SHAPE médio", enn_mean = "ENN médio (m)"))
  g <- ggplot(d, aes(date, v, colour = size)) + geom_line() + geom_point(size = 1) +
    facet_wrap(~m, scales = "free_y") + scale_colour_viridis_d(name = NULL) +
    scale_x_continuous(breaks = seq(1985, 2025, 10)) + labs(x = NULL, y = NULL, title = title) + theme_minimal()
  ggsave(file.path(out, fn), g, width = 10, height = 6, dpi = 200)
}
fig_sz(sz1, "Formação florestal: classes de tamanho de fragmento", "f3_forest_size.png")
fig_sz(sz2, "Formação savânica: classes de tamanho de fragmento", "f4_savanna_size.png")

# ---- 5. Monotonic trend tests (n = 9, descriptive only) ---------------------
tr <- function(x, y) { s <- suppressWarnings(cor.test(x, y, method = "spearman")); c(rho = unname(s$estimate), p = s$p.value) }
tt <- wide %>% filter(classe %in% levels(classe)[1:5]) %>%
  pivot_longer(c(np, area_mn, ai, clumpy, pland), names_to = "metrica", values_to = "v") %>%
  group_by(classe, metrica) %>% summarise(rho = tr(date, v)["rho"], p = tr(date, v)["p"], .groups = "drop")
cat("\n== Spearman trend (date vs metric), n=9\n"); print(as.data.frame(tt %>% filter(classe %in% c("Formação florestal","Formação savânica"))))
# also trend after 1990 (removing the 1985 step) for forest
tt2 <- wide %>% filter(classe == "Formação florestal", date >= 1990) %>%
  pivot_longer(c(np, area_mn, ai, clumpy, pland), names_to = "metrica", values_to = "v") %>%
  group_by(metrica) %>% summarise(rho = tr(date, v)["rho"], p = tr(date, v)["p"], .groups = "drop")
cat("\n== Forest trend 1990-2025 only\n"); print(as.data.frame(tt2))

# ---- 6. 5-year change rates for forest -------------------------------------
cat("\n== Forest: 5-year change in ca (ha) and %\n")
print(wide %>% filter(classe == "Formação florestal") %>% arrange(date) %>%
  transmute(date, ca, d_ha = ca - lag(ca), d_pct = 100 * (ca / lag(ca) - 1), np, d_np = np - lag(np)) %>% as.data.frame())
cat("\n== Pasture and silviculture 5-year change (ha)\n")
print(wide %>% filter(classe %in% c("Pastagem", "Silvicultura")) %>% arrange(classe, date) %>% group_by(classe) %>%
  transmute(date, ca, d_ha = ca - lag(ca)) %>% as.data.frame())
