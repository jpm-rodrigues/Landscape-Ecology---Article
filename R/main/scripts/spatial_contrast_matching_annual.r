# =============================================================================
# Spatial Contrast & Matching Analysis (ANNUAL SERIES 1985–2025)
# =============================================================================

library(terra)
library(sf)
library(dplyr)
library(tidyr)
library(ggplot2)
library(patchwork)
library(MatchIt)
library(cobalt)

source("scripts/conf/useful_objects.r")   # id_names, id_colors

# Output directory
out_dir <- "output/spatial_contrast_annual"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

# Configuration
target_crs <- "EPSG:31983"
years      <- 1985:2025 

# Class codes (from reclassified rasters)
forest_classes   <- c(1L)       # Formação florestal
savanna_classes  <- c(2L)       # Formação savânica
arboreal_classes <- c(1L, 2L)   # Combined native arboreal vegetation

cat("╔══════════════════════════════════════════════════════════╗\n")
cat("║  Spatial Contrast & Matching – Annual Series             ║\n")
cat("╚══════════════════════════════════════════════════════════╝\n\n")

# ─────────────────────────────────────────────────────────────────────────────
# 1. LOAD & BUILD SPATIAL ZONES
# ─────────────────────────────────────────────────────────────────────────────
cat("── Step 1: Building spatial zones ──────────────────────────\n")

ocupada_raw <- st_read("data/raw/shapes/Ocupada_Pontinha.shp", quiet = TRUE) |>
  st_zm(drop = TRUE, what = "ZM") |> st_make_valid() |> st_collection_extract("POLYGON")
ocupada_geom <- st_union(st_transform(ocupada_raw, target_crs))
ocupada_sf <- st_sf(zone = "Ocupada", geometry = ocupada_geom)

car_raw <- st_read("data/raw/shapes/Pontinha_CAR.shp", quiet = TRUE) |>
  st_zm(drop = TRUE, what = "ZM") |> st_make_valid() |> st_collection_extract("POLYGON")
car_geom <- st_union(st_transform(car_raw, target_crs))
car_sf <- st_sf(zone = "CAR_total", geometry = car_geom)

car_no_ocupada_geom <- st_difference(car_geom, ocupada_geom)
car_nao_ocupada <- st_sf(zone = "CAR_nao_ocupada", geometry = car_no_ocupada_geom)

buf_2km_raw <- st_buffer(car_geom, dist = 2000)
buf_5km_raw <- st_buffer(car_geom, dist = 5000)

buf_0_2km_geom <- st_difference(buf_2km_raw, car_geom)
buf_0_2km <- st_sf(zone = "Buffer_0_2km", geometry = buf_0_2km_geom)

buf_2_5km_geom <- st_difference(buf_5km_raw, buf_2km_raw)
buf_2_5km <- st_sf(zone = "Buffer_2_5km", geometry = buf_2_5km_geom)

ref_raster <- rast("data/raw/full_series_reclassify_utm/reclass_mapbiomas_2025.tif")
landscape_poly <- as.polygons(ext(ref_raster), crs = crs(ref_raster))
landscape_extent <- st_as_sf(landscape_poly)

matrix_geom <- st_difference(st_geometry(landscape_extent), buf_5km_raw)
matrix_sf <- st_sf(zone = "Matriz_externa", geometry = matrix_geom)

clean_poly <- function(sf_obj) {
  sf_obj |> st_zm(drop = TRUE, what = "ZM") |> st_make_valid() |>
    st_collection_extract("POLYGON") |> st_union() |> st_cast("MULTIPOLYGON")
}

zones_sf <- rbind(
  st_sf(zone = "Ocupada",         geometry = clean_poly(ocupada_sf)),
  st_sf(zone = "CAR_nao_ocupada", geometry = clean_poly(car_nao_ocupada)),
  st_sf(zone = "Buffer_0_2km",    geometry = clean_poly(buf_0_2km)),
  st_sf(zone = "Buffer_2_5km",    geometry = clean_poly(buf_2_5km)),
  st_sf(zone = "Matriz_externa",  geometry = clean_poly(matrix_sf))
)

zones_sf$area_ha <- as.numeric(st_area(zones_sf)) / 1e4

# ─────────────────────────────────────────────────────────────────────────────
# 2. PREPARE TOPOGRAPHIC COVARIATES (DEM & SLOPE)
# ─────────────────────────────────────────────────────────────────────────────
cat("── Step 2: Preparing DEM & Slope covariates ────────────────\n")

study_extent_utm <- ext(ref_raster)
study_extent_poly <- as.polygons(study_extent_utm, crs = target_crs) |> st_as_sf() |> st_buffer(1000)
study_extent_wgs84 <- st_transform(study_extent_poly, "EPSG:4326")
crop_extent <- ext(vect(study_extent_wgs84))

dem_full <- rast("data/clean/SDM/contEV/dem.tif")
dem_crop <- crop(dem_full, crop_extent)
rm(dem_full); gc()

dem_utm <- project(dem_crop, ref_raster, method = "bilinear")
rm(dem_crop); gc()

slope_utm <- terrain(dem_utm, v = "slope", unit = "degrees")
covariates <- c(dem_utm, slope_utm)
names(covariates) <- c("elevation", "slope")

# ─────────────────────────────────────────────────────────────────────────────
# 3. ZONAL LULC COMPOSITION & TRAJECTORY
# ─────────────────────────────────────────────────────────────────────────────
cat("── Step 3: Extracting LULC composition per zone ────────────\n")

zone_names <- zones_sf$zone
zone_raster <- rast(ref_raster)
values(zone_raster) <- NA_integer_

for (z in rev(seq_along(zone_names))) {
  zv <- vect(st_buffer(zones_sf[z, ], 0))
  zr <- rasterize(zv, ref_raster, field = 1, touches = TRUE)
  zone_raster[!is.na(zr)] <- z
}

cell_area_km2 <- prod(res(ref_raster)) / 1e6
cell_area_ha  <- prod(res(ref_raster)) / 1e4

df_composition <- data.frame()

for (yr in years) {
  cat("  Processing", yr, "...\n")
  r <- rast(sprintf("data/raw/full_series_reclassify_utm/reclass_mapbiomas_%d.tif", yr))
  
  for (z in seq_along(zone_names)) {
    zone_mask <- ifel(zone_raster == z, 1, NA)
    r_zone <- mask(r, zone_mask)
    
    fr <- freq(r_zone)
    if (nrow(fr) == 0) next
    
    total_px <- sum(fr$count)
    
    for (j in seq_len(nrow(fr))) {
      cid <- as.integer(fr$value[j])
      cnt <- fr$count[j]
      df_composition <- rbind(df_composition, data.frame(
        year       = yr,
        zone       = zone_names[z],
        class_id   = cid,
        class_name = ifelse(as.character(cid) %in% names(id_names),
                            id_names[as.character(cid)], paste0("Class_", cid)),
        pixel_count = cnt,
        area_ha    = cnt * cell_area_ha,
        area_km2   = cnt * cell_area_km2,
        pland      = round(cnt / total_px * 100, 2)
      ))
    }
  }
}

write.csv(df_composition, file.path(out_dir, "zone_composition_full_annual.csv"), row.names = FALSE)

df_summary <- df_composition |>
  group_by(year, zone) |>
  summarise(
    total_ha       = sum(area_ha),
    forest_ha      = sum(area_ha[class_id %in% forest_classes]),
    arboreal_ha    = sum(area_ha[class_id %in% arboreal_classes]),
    forest_pland   = round(sum(pland[class_id %in% forest_classes]), 2),
    arboreal_pland = round(sum(pland[class_id %in% arboreal_classes]), 2),
    pasture_pland  = round(sum(pland[class_id == 5]), 2),
    silvic_pland   = round(sum(pland[class_id == 4]), 2),
    agric_pland    = round(sum(pland[class_id == 7]), 2),
    .groups = "drop"
  )

write.csv(df_summary, file.path(out_dir, "zone_composition_summary_annual.csv"), row.names = FALSE)

# ─────────────────────────────────────────────────────────────────────────────
# 4. ZONAL ARBOREAL DYNAMICS (Directly reading from full_series_dynamics_utm)
# ─────────────────────────────────────────────────────────────────────────────
cat("── Step 4: Arboreal dynamics per zone ─────────────────────────\n")

safe_sum <- function(r) {
  v <- global(r, "sum", na.rm = TRUE)[1, 1]
  if (length(v) == 0 || is.na(v) || is.nan(v)) 0 else as.numeric(v)
}

df_dynamics <- data.frame()

for (z in seq_along(zone_names)) {
  zone_mask <- ifel(zone_raster == z, 1, NA)
  zone_total_cells <- safe_sum(!is.na(zone_mask))
  
  prev_arboreal_px <- 0
  
  for (i in 1:length(years)) {
    yr <- years[i]
    
    # Persistent arboreal
    persistent_curr <- rast(sprintf("data/raw/full_series_dynamics_utm/persistent_%d.tif", yr))
    persistent_curr_zone <- mask(persistent_curr, zone_mask)
    persistent_px <- safe_sum(persistent_curr_zone)
    
    if (yr == 1985) {
      regenerating_px <- 0
      loss_px <- 0
      pers_loss_px <- 0
      regen_loss_px <- 0
      arboreal_px <- persistent_px
    } else {
      regenerating_curr <- rast(sprintf("data/raw/full_series_dynamics_utm/regenerating_%d.tif", yr))
      regenerating_curr_zone <- mask(regenerating_curr, zone_mask)
      regenerating_px <- safe_sum(regenerating_curr_zone)
      
      loss_curr <- rast(sprintf("data/raw/full_series_dynamics_utm/loss_%d.tif", yr))
      loss_curr_zone <- mask(loss_curr, zone_mask)
      loss_px <- safe_sum(loss_curr_zone)
      
      pers_loss_curr <- rast(sprintf("data/raw/full_series_dynamics_utm/persistent_loss_%d.tif", yr))
      pers_loss_curr_zone <- mask(pers_loss_curr, zone_mask)
      pers_loss_px <- safe_sum(pers_loss_curr_zone)
      
      regen_loss_curr <- rast(sprintf("data/raw/full_series_dynamics_utm/regenerating_loss_%d.tif", yr))
      regen_loss_curr_zone <- mask(regen_loss_curr, zone_mask)
      regen_loss_px <- safe_sum(regen_loss_curr_zone)
      
      arboreal_px <- persistent_px + regenerating_px
    }
    
    df_dynamics <- rbind(df_dynamics, data.frame(
      year                     = yr,
      zone                     = zone_names[z],
      arboreal_ha              = arboreal_px * cell_area_ha,
      persistent_ha            = persistent_px * cell_area_ha,
      regenerating_ha          = regenerating_px * cell_area_ha,
      loss_ha                  = loss_px * cell_area_ha,
      pers_loss_ha             = pers_loss_px * cell_area_ha,
      regen_loss_ha            = regen_loss_px * cell_area_ha,
      arboreal_pland           = if (zone_total_cells > 0) round(arboreal_px / zone_total_cells * 100, 2) else NA_real_,
      persistent_pct_of_arboreal = if (arboreal_px > 0) round(persistent_px / arboreal_px * 100, 2) else NA_real_,
      loss_rate_pct            = if (prev_arboreal_px > 0) round(loss_px / prev_arboreal_px * 100, 2) else NA_real_
    ))
    
    prev_arboreal_px <- arboreal_px
  }
}

write.csv(df_dynamics, file.path(out_dir, "zone_dynamics_comparison_annual.csv"), row.names = FALSE)

# ─────────────────────────────────────────────────────────────────────────────
# 5. TRAJECTORY VISUALISATIONS
# ─────────────────────────────────────────────────────────────────────────────
cat("── Step 5: Generating trajectory plots ──────────────────────\n")

zone_order <- c("Ocupada", "CAR_nao_ocupada", "Buffer_0_2km", "Buffer_2_5km", "Matriz_externa")
zone_labels <- c(
  "Ocupada"         = "Occupied Area\n(Quilombo)",
  "CAR_nao_ocupada" = "CAR\n(Non-Occupied)",
  "Buffer_0_2km"    = "Buffer\n0–2 km",
  "Buffer_2_5km"    = "Buffer\n2–5 km",
  "Matriz_externa"  = "External\nMatrix"
)
zone_colors <- c(
  "Ocupada"         = "#e41a1c",
  "CAR_nao_ocupada" = "#ff7f00",
  "Buffer_0_2km"    = "#377eb8",
  "Buffer_2_5km"    = "#4daf4a",
  "Matriz_externa"  = "#984ea3"
)

x_breaks <- seq(1985, 2025, by = 5)

p_forest <- df_summary |>
  mutate(zone = factor(zone, levels = zone_order)) |>
  ggplot(aes(x = year, y = forest_pland, color = zone, shape = zone)) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 1.5) +
  scale_color_manual(values = zone_colors, labels = zone_labels, drop = FALSE) +
  scale_shape_manual(values = c(16, 17, 15, 18, 3), labels = zone_labels, drop = FALSE) +
  scale_x_continuous(breaks = x_breaks) +
  labs(title = "(a) Forest cover by zone", x = "Year", y = "Forest PLAND (%)", color = "Zone", shape = "Zone") +
  theme_classic(base_size = 11) +
  theme(legend.position = "bottom", legend.text = element_text(size = 8))

p_arboreal <- df_summary |>
  mutate(zone = factor(zone, levels = zone_order)) |>
  ggplot(aes(x = year, y = arboreal_pland, color = zone, shape = zone)) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 1.5) +
  scale_color_manual(values = zone_colors, labels = zone_labels, drop = FALSE) +
  scale_shape_manual(values = c(16, 17, 15, 18, 3), labels = zone_labels, drop = FALSE) +
  scale_x_continuous(breaks = x_breaks) +
  labs(title = "(b) Native arboreal vegetation (Forest + Savanna)", x = "Year", y = "Arboreal PLAND (%)", color = "Zone", shape = "Zone") +
  theme_classic(base_size = 11) +
  theme(legend.position = "bottom", legend.text = element_text(size = 8))

p_persistence <- df_dynamics |>
  mutate(zone = factor(zone, levels = zone_order)) |>
  ggplot(aes(x = year, y = persistent_pct_of_arboreal, color = zone, shape = zone)) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 1.5) +
  scale_color_manual(values = zone_colors, labels = zone_labels, drop = FALSE) +
  scale_shape_manual(values = c(16, 17, 15, 18, 3), labels = zone_labels, drop = FALSE) +
  scale_x_continuous(breaks = x_breaks) +
  labs(title = "(c) Persistent arboreal (% of total arboreal)", x = "Year", y = "Persistent Arboreal (%)", color = "Zone", shape = "Zone") +
  theme_classic(base_size = 11) +
  theme(legend.position = "bottom", legend.text = element_text(size = 8))

p_loss <- df_dynamics |>
  mutate(zone = factor(zone, levels = zone_order)) |>
  ggplot(aes(x = year, y = loss_rate_pct, color = zone, shape = zone)) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 1.5) +
  scale_color_manual(values = zone_colors, labels = zone_labels, drop = FALSE) +
  scale_shape_manual(values = c(16, 17, 15, 18, 3), labels = zone_labels, drop = FALSE) +
  scale_x_continuous(breaks = x_breaks) +
  labs(title = "(d) Annual arboreal loss rate", x = "Year", y = "Loss / Arboreal at start (%)", color = "Zone", shape = "Zone") +
  theme_classic(base_size = 11) +
  theme(legend.position = "bottom", legend.text = element_text(size = 8))

combined_trajectories <- (p_forest + p_arboreal) / (p_persistence + p_loss) +
  plot_layout(guides = "collect") &
  theme(legend.position = "bottom", legend.title = element_text(face = "bold"))

ggsave(file.path(out_dir, "zone_trajectories_annual.png"), plot = combined_trajectories, width = 14, height = 10, dpi = 300, scale = 0.8)

# ─────────────────────────────────────────────────────────────────────────────
# 6. PROPENSITY SCORE MATCHING
# ─────────────────────────────────────────────────────────────────────────────
cat("── Step 6: Covariate matching analysis ──────────────────────\n")

set.seed(42)
sample_pts <- st_sample(zones_sf |> st_union(), size = 50000, type = "regular") |>
  st_as_sf() |> st_set_crs(target_crs)

pts_zone <- st_join(sample_pts, zones_sf |> select(zone))
pts_zone <- pts_zone |> filter(!is.na(zone))
pts_vect <- vect(pts_zone)

cov_values <- terra::extract(covariates, pts_vect)
pts_zone$elevation <- cov_values$elevation
pts_zone$slope     <- cov_values$slope

# Extract LULC outcomes at sample points
r2025 <- rast("data/raw/full_series_reclassify_utm/reclass_mapbiomas_2025.tif")
lulc_2025 <- terra::extract(r2025, pts_vect)[, 2]
pts_zone$forest_2025   <- as.integer(lulc_2025 %in% forest_classes)
pts_zone$arboreal_2025 <- as.integer(lulc_2025 %in% arboreal_classes)

r1985 <- rast("data/raw/full_series_reclassify_utm/reclass_mapbiomas_1985.tif")
lulc_1985 <- terra::extract(r1985, pts_vect)[, 2]
pts_zone$forest_1985   <- as.integer(lulc_1985 %in% forest_classes)
pts_zone$arboreal_1985 <- as.integer(lulc_1985 %in% arboreal_classes)

# Persistent arboreal directly from dynamics folder!
persistent <- rast("data/raw/full_series_dynamics_utm/persistent_2025.tif")
pts_zone$persistent_forest <- terra::extract(persistent, pts_vect)[, 2]
pts_zone$persistent_forest[is.na(pts_zone$persistent_forest)] <- 0

r2020 <- rast("data/raw/full_series_reclassify_utm/reclass_mapbiomas_2020.tif")
lulc_2020 <- terra::extract(r2020, pts_vect)[, 2]
pts_zone$forest_2020 <- as.integer(lulc_2020 %in% forest_classes)
pts_zone$deforested_2020_2025 <- as.integer(pts_zone$forest_2020 == 1 & pts_zone$forest_2025 == 0)
pts_zone$forest_lost_1985_2025 <- as.integer(pts_zone$forest_1985 == 1 & pts_zone$forest_2025 == 0)

pts_zone$treated <- as.integer(pts_zone$zone %in% c("Ocupada", "CAR_nao_ocupada"))

match_df <- pts_zone |>
  st_drop_geometry() |>
  filter(!is.na(elevation), !is.na(slope))

m_out <- matchit(
  treated ~ elevation + slope,
  data = match_df,
  method = "nearest",
  distance = "mahalanobis",
  replace = FALSE,
  ratio = 1,
  caliper = c(elevation = 0.5, slope = 0.5)
)

matched_df <- match.data(m_out)

p_balance <- love.plot(m_out,
                       binary = "std",
                       thresholds = c(m = 0.1),
                       colors = c("#e41a1c", "#377eb8"),
                       var.order = "unadjusted",
                       title = "Covariate balance\n(Pre and Post-Matching)") +
  theme_classic(base_size = 11)

ggsave(file.path(out_dir, "matching_balance_plot_annual.png"), plot = p_balance, width = 8, height = 5, dpi = 300, scale = 0.8)

# ─────────────────────────────────────────────────────────────────────────────
# 7. ESTIMATE TREATMENT EFFECTS
# ─────────────────────────────────────────────────────────────────────────────
outcomes <- c("forest_2025", "arboreal_2025", "persistent_forest", "deforested_2020_2025", "forest_lost_1985_2025")

outcome_labels <- c(
  "forest_2025"           = "Forest cover 2025",
  "arboreal_2025"         = "Arboreal vegetation 2025",
  "persistent_forest"     = "Persistent arboreal (1985–2025)",
  "deforested_2020_2025"  = "Deforestation 2020–2025",
  "forest_lost_1985_2025" = "Forest loss 1985–2025"
)

effects_list <- list()

for (outcome in outcomes) {
  treated_vals <- matched_df[[outcome]][matched_df$treated == 1]
  control_vals <- matched_df[[outcome]][matched_df$treated == 0]
  
  mean_t <- mean(treated_vals, na.rm = TRUE)
  mean_c <- mean(control_vals, na.rm = TRUE)
  att    <- mean_t - mean_c
  
  set.seed(123)
  n_perm <- 10000
  all_vals <- c(treated_vals, control_vals)
  n_t <- length(treated_vals)
  perm_diffs <- replicate(n_perm, {
    idx <- sample(length(all_vals), n_t)
    mean(all_vals[idx]) - mean(all_vals[-idx])
  })
  p_val <- mean(abs(perm_diffs) >= abs(att))
  
  effects_list[[outcome]] <- data.frame(
    outcome         = outcome,
    label           = outcome_labels[outcome],
    mean_treated    = round(mean_t * 100, 2),
    mean_control    = round(mean_c * 100, 2),
    ATT_pp          = round(att * 100, 2),
    p_value_perm    = round(p_val, 4),
    n_treated       = length(treated_vals),
    n_control       = length(control_vals)
  )
}

effects_df <- bind_rows(effects_list)
write.csv(effects_df, file.path(out_dir, "matching_effects_annual.csv"), row.names = FALSE)

p_effects <- effects_df |>
  mutate(label = factor(label, levels = rev(outcome_labels))) |>
  ggplot(aes(y = label)) +
  geom_segment(aes(x = mean_control, xend = mean_treated, yend = label), linewidth = 1.5, color = "grey60") +
  geom_point(aes(x = mean_control, color = "Control\n(Matched)"), size = 4) +
  geom_point(aes(x = mean_treated, color = "Quilombo\nTerritory"), size = 4) +
  geom_text(aes(x = (mean_treated + mean_control) / 2, label = sprintf("%+.1f pp", ATT_pp)), vjust = -1, size = 3.5, fontface = "bold") +
  scale_color_manual(values = c("Control\n(Matched)" = "#377eb8", "Quilombo\nTerritory" = "#e41a1c")) +
  labs(title = "Effect of Quilombo Territory on arboreal cover", subtitle = "Matching by elevation and slope (nearest neighbor, Mahalanobis)", x = "Proportion of pixels (%)", y = NULL, color = "Group") +
  theme_classic(base_size = 11) +
  theme(legend.position = "bottom", plot.title = element_text(face = "bold"))

ggsave(file.path(out_dir, "matching_effect_plot_annual.png"), plot = p_effects, width = 10, height = 6, dpi = 300, scale = 0.8)

# ─────────────────────────────────────────────────────────────────────────────
# 8. SUPPLEMENTARY: Fine-grained comparison
# ─────────────────────────────────────────────────────────────────────────────
match_df$treat3 <- case_when(
  match_df$zone == "Ocupada" ~ "Ocupada",
  match_df$zone == "CAR_nao_ocupada" ~ "CAR",
  TRUE ~ "External"
)

zone3_summary <- match_df |>
  group_by(treat3) |>
  summarise(
    n                 = n(),
    elev_mean         = round(mean(elevation), 1),
    slope_mean        = round(mean(slope), 2),
    forest_2025_pct   = round(mean(forest_2025) * 100, 2),
    arboreal_2025_pct = round(mean(arboreal_2025) * 100, 2),
    persistent_pct    = round(mean(persistent_forest) * 100, 2),
    deforest_2020_25  = round(mean(deforested_2020_2025) * 100, 2),
    forest_lost_total = round(mean(forest_lost_1985_2025) * 100, 2),
    .groups = "drop"
  )

write.csv(zone3_summary, file.path(out_dir, "zone3_descriptive_summary_annual.csv"), row.names = FALSE)

cat("\n╔══════════════════════════════════════════════════════════╗\n")
cat("║  Annual Analysis complete! Outputs in /spatial_contrast_annual ║\n")
cat("╚══════════════════════════════════════════════════════════╝\n")