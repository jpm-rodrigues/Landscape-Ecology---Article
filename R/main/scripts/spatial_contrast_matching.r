# =============================================================================
# Spatial Contrast & Matching Analysis
# =============================================================================
# Purpose:
#   Address Reviewer Point 1 ("Problemas essenciais"): Compare land-cover
#   dynamics INSIDE the Quilombo territory vs. OUTSIDE, using (a) zonal
#   descriptive statistics and (b) covariate matching on topography to
#   estimate the attributable effect of territory governance on forest
#   persistence and deforestation rates.
#
# Spatial Zones:
#   Zone 1 — Ocupada:  Effectively occupied quilombo area (~1,183 ha)
#   Zone 2 — CAR:      CAR territory minus Ocupada (~11,237 ha)
#   Zone 3 — Buffer 0–2 km:  Immediate surrounding (outside CAR)
#   Zone 4 — Buffer 2–5 km:  Intermediate surroundings
#   Zone 5 — Matrix:   Remaining landscape within the raster extent
#
# Matching:
#   Treated = inside Quilombo (Ocupada ∪ CAR)  vs.  Control = outside
#   Covariates: Elevation, Slope
#   Algorithm: Nearest-neighbor matching (MatchIt)
#   Outcomes: Forest cover %, Arboreal cover %, Persistent forest %,
#             Deforestation rate (2020–2025)
#
# Outputs:
#   output/spatial_contrast/zone_composition_summary.csv
#   output/spatial_contrast/zone_trajectories.png
#   output/spatial_contrast/zone_dynamics_comparison.csv
#   output/spatial_contrast/matching_balance.csv
#   output/spatial_contrast/matching_effects.csv
#   output/spatial_contrast/matching_balance_plot.png
#   output/spatial_contrast/matching_effect_plot.png
#
# Dependencies (install via renv if needed):
#   terra, sf, dplyr, tidyr, ggplot2, patchwork, MatchIt, cobalt
#
# Usage:
#   Open in RStudio → Set working directory to R/main → Source the script
#   or run section-by-section.
# =============================================================================

# ─────────────────────────────────────────────────────────────────────────────
# 0. SETUP
# ─────────────────────────────────────────────────────────────────────────────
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
out_dir <- "output/spatial_contrast"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

# Configuration
target_crs <- "EPSG:31983"
years      <- seq(1985, 2025, by = 5)

# Class codes (from reclassified rasters)
forest_classes   <- c(1L)       # Formação florestal
savanna_classes  <- c(2L)       # Formação savânica
arboreal_classes <- c(1L, 2L)   # Combined native arboreal vegetation

cat("╔══════════════════════════════════════════════════════════╗\n")
cat("║  Spatial Contrast & Matching – Território Quilombola    ║\n")
cat("╚══════════════════════════════════════════════════════════╝\n\n")


# ─────────────────────────────────────────────────────────────────────────────
# 1. LOAD & BUILD SPATIAL ZONES
# ─────────────────────────────────────────────────────────────────────────────
cat("── Step 1: Building spatial zones ──────────────────────────\n")


# 1.1 Load shapefiles
ocupada_raw <- st_read("data/raw/shapes/Ocupada_Pontinha.shp", quiet = TRUE) |>
  st_zm(drop = TRUE, what = "ZM") |>
  st_make_valid() |>
  st_collection_extract("POLYGON")
ocupada_geom <- st_union(st_transform(ocupada_raw, target_crs))
ocupada_sf <- st_sf(zone = "Ocupada", geometry = ocupada_geom)

car_raw <- st_read("data/raw/shapes/Pontinha_CAR.shp", quiet = TRUE) |>
  st_zm(drop = TRUE, what = "ZM") |>
  st_make_valid() |>
  st_collection_extract("POLYGON")
car_geom <- st_union(st_transform(car_raw, target_crs))
car_sf <- st_sf(zone = "CAR_total", geometry = car_geom)

# 1.2 Derive zone polygons
# CAR não-ocupada = CAR minus Ocupada
car_no_ocupada_geom <- st_difference(car_geom, ocupada_geom)
car_nao_ocupada <- st_sf(zone = "CAR_nao_ocupada", geometry = car_no_ocupada_geom)

# Buffers around the total CAR (not around Ocupada alone)
buf_2km_raw <- st_buffer(car_geom, dist = 2000)
buf_5km_raw <- st_buffer(car_geom, dist = 5000)

# Buffer 0–2 km (immediate) = 2 km buffer minus CAR
buf_0_2km_geom <- st_difference(buf_2km_raw, car_geom)
buf_0_2km <- st_sf(zone = "Buffer_0_2km", geometry = buf_0_2km_geom)

# Buffer 2–5 km (intermediate) = 5 km buffer minus 2 km buffer
buf_2_5km_geom <- st_difference(buf_5km_raw, buf_2km_raw)
buf_2_5km <- st_sf(zone = "Buffer_2_5km", geometry = buf_2_5km_geom)

# 1.3 Load a reference raster to define the landscape extent
ref_raster <- rast("data/raw/5y_reclassify_utm/reclass_mapbiomas_2025.tif")
landscape_poly <- as.polygons(ext(ref_raster), crs = crs(ref_raster))
landscape_extent <- st_as_sf(landscape_poly)

# Matrix = landscape extent minus 5 km buffer
matrix_geom <- st_difference(st_geometry(landscape_extent), buf_5km_raw)
matrix_sf <- st_sf(zone = "Matriz_externa", geometry = matrix_geom)

# 1.4 Combine all zones into a single sf
# 1.4 Combine all zones into a single sf (forcing clean MULTIPOLYGON per row)
clean_poly <- function(sf_obj) {
  sf_obj |>
    st_zm(drop = TRUE, what = "ZM") |>
    st_make_valid() |>
    st_collection_extract("POLYGON") |>
    st_union() |>
    st_cast("MULTIPOLYGON")
}

zones_sf <- rbind(
  st_sf(zone = "Ocupada",         geometry = clean_poly(ocupada_sf)),
  st_sf(zone = "CAR_nao_ocupada", geometry = clean_poly(car_nao_ocupada)),
  st_sf(zone = "Buffer_0_2km",    geometry = clean_poly(buf_0_2km)),
  st_sf(zone = "Buffer_2_5km",    geometry = clean_poly(buf_2_5km)),
  st_sf(zone = "Matriz_externa",  geometry = clean_poly(matrix_sf))
)

# Report zone areas
zones_sf$area_ha <- as.numeric(st_area(zones_sf)) / 1e4
cat("Zone areas (ha):\n")
print(zones_sf |> st_drop_geometry() |> select(zone, area_ha))
cat("\n")


# ─────────────────────────────────────────────────────────────────────────────
# 2. PREPARE TOPOGRAPHIC COVARIATES (DEM & SLOPE)
# ─────────────────────────────────────────────────────────────────────────────
cat("── Step 2: Preparing DEM & Slope covariates ────────────────\n")

study_extent_utm <- ext(ref_raster)
study_extent_poly <- as.polygons(study_extent_utm, crs = target_crs) |>
  st_as_sf() |>
  st_buffer(1000)

study_extent_wgs84 <- st_transform(study_extent_poly, "EPSG:4326")
crop_extent <- ext(vect(study_extent_wgs84))

cat("  Loading and cropping DEM...\n")
dem_full <- rast("data/clean/SDM/contEV/dem.tif")
dem_crop <- crop(dem_full, crop_extent)
rm(dem_full); gc()

cat("  Projecting DEM to UTM 23S (30 m grid)...\n")
dem_utm <- project(dem_crop, ref_raster, method = "bilinear")
rm(dem_crop); gc()

cat("  Computing slope...\n")
slope_utm <- terrain(dem_utm, v = "slope", unit = "degrees")

covariates <- c(dem_utm, slope_utm)
names(covariates) <- c("elevation", "slope")

cat("  DEM range:", round(global(dem_utm, "range", na.rm = TRUE)[1,1]),
    "to", round(global(dem_utm, "range", na.rm = TRUE)[1,2]), "m\n")
cat("  Slope range:", round(global(slope_utm, "range", na.rm = TRUE)[1,1], 1),
    "to", round(global(slope_utm, "range", na.rm = TRUE)[1,2], 1), "°\n\n")


# ─────────────────────────────────────────────────────────────────────────────
# 3. ZONAL LULC COMPOSITION & TRAJECTORY
# ─────────────────────────────────────────────────────────────────────────────
cat("── Step 3: Extracting LULC composition per zone ────────────\n")

# Rasterize zones onto the reference grid (5 -> 1 so Ocupada keeps boundary pixels)
zone_names <- zones_sf$zone
zone_raster <- rast(ref_raster)
values(zone_raster) <- NA_integer_

for (z in rev(seq_along(zone_names))) {
  zv <- vect(st_buffer(zones_sf[z, ], 0))
  zr <- rasterize(zv, ref_raster, field = 1, touches = TRUE)
  zone_raster[!is.na(zr)] <- z
}

zone_cell_counts <- freq(zone_raster) |>
  filter(!is.na(value)) |>
  select(zone_id = value, total_cells = count)
print(zone_cell_counts)

# Cell area in km² (planar)
cell_area_km2 <- prod(res(ref_raster)) / 1e6  # 30*30 = 900 m² = 0.0009 km²
cell_area_ha  <- prod(res(ref_raster)) / 1e4   # 0.09 ha

# Extract LULC composition for each year × zone
df_composition <- data.frame()

for (yr in years) {
  cat("  Processing", yr, "...\n")
  r <- rast(sprintf("data/raw/5y_reclassify_utm/reclass_mapbiomas_%d.tif", yr))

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

# Save full composition table
write.csv(df_composition, file.path(out_dir, "zone_composition_full.csv"),
          row.names = FALSE)

# Summary: forest + arboreal cover per zone × year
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

write.csv(df_summary, file.path(out_dir, "zone_composition_summary.csv"),
          row.names = FALSE)

cat("  Composition tables saved.\n\n")


# ─────────────────────────────────────────────────────────────────────────────
# 4. ZONAL FOREST DYNAMICS (Persistent vs. Regenerating)
# ─────────────────────────────────────────────────────────────────────────────
cat("── Step 4: Forest dynamics per zone ─────────────────────────\n")

safe_sum <- function(r) {
  v <- global(r, "sum", na.rm = TRUE)[1, 1]
  if (length(v) == 0 || is.na(v) || is.nan(v)) 0 else as.numeric(v)
}

df_dynamics <- data.frame()

for (z in seq_along(zone_names)) {
  zone_mask <- ifel(zone_raster == z, 1, NA)
  zone_total_cells <- safe_sum(!is.na(zone_mask))
  
  # Baseline: 1985 forest
  forest_1985 <- rast("data/raw/binary_forest_cover_utm/binary_forest_1985.tif")
  forest_1985_zone <- mask(forest_1985, zone_mask)
  persistent_prev <- forest_1985_zone
  forest_prev_zone <- forest_1985_zone
  
  for (i in 2:length(years)) {
    yr <- years[i]
    forest_curr <- rast(sprintf(
      "data/raw/binary_forest_cover_utm/binary_forest_%d.tif", yr
    ))
    forest_curr_zone <- mask(forest_curr, zone_mask)
    
    # Cumulative persistent forest
    persistent_curr <- persistent_prev * forest_curr_zone
    
    # Regenerating = current forest that is NOT persistent
    regenerating_curr <- ifel((forest_curr_zone - persistent_curr) < 0, 0,
                              forest_curr_zone - persistent_curr)
    
    # Count pixels safely
    forest_px      <- safe_sum(forest_curr_zone)
    persistent_px  <- safe_sum(persistent_curr)
    regen_px       <- safe_sum(regenerating_curr)
    prev_forest_px <- safe_sum(forest_prev_zone)
    
    # Epoch loss (from previous year's forest)
    loss_zone <- ifel((forest_prev_zone - forest_curr_zone) < 0, 0,
                      forest_prev_zone - forest_curr_zone)
    loss_px <- safe_sum(loss_zone)
    
    # Loss on persistent vs. regenerating
    if (i > 2) {
      pers_loss <- loss_zone * persistent_prev
      regen_loss <- ifel((loss_zone * (1 - persistent_prev)) < 0, 0,
                         loss_zone * (1 - persistent_prev))
      pers_loss_px  <- safe_sum(pers_loss)
      regen_loss_px <- safe_sum(regen_loss)
    } else {
      pers_loss_px  <- loss_px
      regen_loss_px <- 0
    }
    
    df_dynamics <- rbind(df_dynamics, data.frame(
      year                     = yr,
      zone                     = zone_names[z],
      forest_ha                = forest_px * cell_area_ha,
      persistent_ha            = persistent_px * cell_area_ha,
      regenerating_ha          = regen_px * cell_area_ha,
      loss_ha                  = loss_px * cell_area_ha,
      pers_loss_ha             = pers_loss_px * cell_area_ha,
      regen_loss_ha            = regen_loss_px * cell_area_ha,
      forest_pland             = if (zone_total_cells > 0) round(forest_px / zone_total_cells * 100, 2) else NA_real_,
      persistent_pct_of_forest = if (forest_px > 0) round(persistent_px / forest_px * 100, 2) else NA_real_,
      loss_rate_pct            = if (prev_forest_px > 0) round(loss_px / prev_forest_px * 100, 2) else NA_real_
    ))
    
    # Update for next epoch
    forest_prev_zone <- forest_curr_zone
    persistent_prev  <- persistent_curr
  }
}

write.csv(df_dynamics, file.path(out_dir, "zone_dynamics_comparison.csv"),
          row.names = FALSE)
cat("  Dynamics table saved.\n\n")

# ─────────────────────────────────────────────────────────────────────────────
# 5. TRAJECTORY VISUALISATIONS
# ─────────────────────────────────────────────────────────────────────────────
cat("── Step 5: Generating trajectory plots ──────────────────────\n")

# Zone display names and ordering
zone_order <- c("Ocupada", "CAR_nao_ocupada", "Buffer_0_2km",
                "Buffer_2_5km", "Matriz_externa")
zone_labels <- c(
  "Ocupada"         = "Área Ocupada\n(Quilombo)",
  "CAR_nao_ocupada" = "CAR\n(Não-Ocupada)",
  "Buffer_0_2km"    = "Entorno\n0–2 km",
  "Buffer_2_5km"    = "Entorno\n2–5 km",
  "Matriz_externa"  = "Matriz\nExterna"
)
zone_colors <- c(
  "Ocupada"         = "#e41a1c",
  "CAR_nao_ocupada" = "#ff7f00",
  "Buffer_0_2km"    = "#377eb8",
  "Buffer_2_5km"    = "#4daf4a",
  "Matriz_externa"  = "#984ea3"
)

# 5.1 Forest cover trajectory
p_forest <- df_summary |>
  mutate(zone = factor(zone, levels = zone_order)) |>
  ggplot(aes(x = year, y = forest_pland, color = zone, shape = zone)) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 2.5) +
  scale_color_manual(values = zone_colors, labels = zone_labels, drop = FALSE) +
  scale_shape_manual(values = c(16, 17, 15, 18, 3), labels = zone_labels, drop = FALSE) +
  scale_x_continuous(breaks = years) +
  labs(
    title = "(a) Cobertura florestal por zona",
    x = "Ano", y = "PLAND Florestal (%)",
    color = "Zona", shape = "Zona"
  ) +
  theme_classic(base_size = 11) +
  theme(legend.position = "bottom",
        legend.text = element_text(size = 8))

# 5.2 Arboreal vegetation trajectory (Forest + Savanna)
p_arboreal <- df_summary |>
  mutate(zone = factor(zone, levels = zone_order)) |>
  ggplot(aes(x = year, y = arboreal_pland, color = zone, shape = zone)) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 2.5) +
  scale_color_manual(values = zone_colors, labels = zone_labels, drop = FALSE) +
  scale_shape_manual(values = c(16, 17, 15, 18, 3), labels = zone_labels, drop = FALSE) +
  scale_x_continuous(breaks = years) +
  labs(
    title = "(b) Vegetação arbórea nativa (Florestal + Savânica)",
    x = "Ano", y = "PLAND Arbórea (%)",
    color = "Zona", shape = "Zona"
  ) +
  theme_classic(base_size = 11) +
  theme(legend.position = "bottom",
        legend.text = element_text(size = 8))

# 5.3 Persistent forest % of total forest
p_persistence <- df_dynamics |>
  mutate(zone = factor(zone, levels = zone_order)) |>
  ggplot(aes(x = year, y = persistent_pct_of_forest, color = zone, shape = zone)) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 2.5) +
  scale_color_manual(values = zone_colors, labels = zone_labels, drop = FALSE) +
  scale_shape_manual(values = c(16, 17, 15, 18, 3), labels = zone_labels, drop = FALSE) +
  scale_x_continuous(breaks = years[-1]) +
  labs(
    title = "(c) Floresta persistente (% da floresta total)",
    x = "Ano", y = "Floresta Persistente (%)",
    color = "Zona", shape = "Zona"
  ) +
  theme_classic(base_size = 11) +
  theme(legend.position = "bottom",
        legend.text = element_text(size = 8))

# 5.4 Epoch loss rate
p_loss <- df_dynamics |>
  mutate(zone = factor(zone, levels = zone_order)) |>
  ggplot(aes(x = year, y = loss_rate_pct, color = zone, shape = zone)) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 2.5) +
  scale_color_manual(values = zone_colors, labels = zone_labels, drop = FALSE) +
  scale_shape_manual(values = c(16, 17, 15, 18, 3), labels = zone_labels, drop = FALSE) +
  scale_x_continuous(breaks = years[-1]) +
  labs(
    title = "(d) Taxa de perda florestal por intervalo",
    x = "Ano", y = "Perda / Floresta no início (%)",
    color = "Zona", shape = "Zona"
  ) +
  theme_classic(base_size = 11) +
  theme(legend.position = "bottom",
        legend.text = element_text(size = 8))

# Combined figure
combined_trajectories <- (p_forest + p_arboreal) / (p_persistence + p_loss) +
  plot_layout(guides = "collect") &
  theme(legend.position = "bottom",
        legend.title = element_text(face = "bold"))

ggsave(file.path(out_dir, "zone_trajectories.png"),
       plot = combined_trajectories,
       width = 14, height = 10, dpi = 300)

cat("  Trajectory plot saved.\n\n")


# ─────────────────────────────────────────────────────────────────────────────
# 6. PROPENSITY SCORE MATCHING
# ─────────────────────────────────────────────────────────────────────────────
cat("── Step 6: Covariate matching analysis ──────────────────────\n")

# 6.1 Build a systematic sample grid (150 m spacing to reduce autocorrelation)
#     across the entire raster extent, then extract covariates and outcomes.

sample_spacing <- 150  # metres (5 × 30 m cells)
cat("  Sampling spacing:", sample_spacing, "m\n")

# Create regular grid of points inside each zone
set.seed(42)
sample_pts <- st_sample(zones_sf |> st_union(), size = 50000,
                        type = "regular") |>
  st_as_sf() |>
  st_set_crs(target_crs)

# Determine which zone each point falls into
pts_zone <- st_join(sample_pts, zones_sf |> select(zone))
pts_zone <- pts_zone |> filter(!is.na(zone))

cat("  Total sample points:", nrow(pts_zone), "\n")
cat("  Points per zone:\n")
print(table(pts_zone$zone))

# 6.2 Extract covariates at sample points
cat("\n  Extracting covariates (elevation, slope)...\n")
pts_vect <- vect(pts_zone)

cov_values <- terra::extract(covariates, pts_vect)
pts_zone$elevation <- cov_values$elevation
pts_zone$slope     <- cov_values$slope

# 6.3 Extract LULC outcomes at sample points
cat("  Extracting LULC outcomes...\n")

# Forest cover 2025
r2025 <- rast("data/raw/5y_reclassify_utm/reclass_mapbiomas_2025.tif")
lulc_2025 <- terra::extract(r2025, pts_vect)[, 2]
pts_zone$forest_2025   <- as.integer(lulc_2025 %in% forest_classes)
pts_zone$arboreal_2025 <- as.integer(lulc_2025 %in% arboreal_classes)

# Forest cover 1985
r1985 <- rast("data/raw/5y_reclassify_utm/reclass_mapbiomas_1985.tif")
lulc_1985 <- terra::extract(r1985, pts_vect)[, 2]
pts_zone$forest_1985   <- as.integer(lulc_1985 %in% forest_classes)
pts_zone$arboreal_1985 <- as.integer(lulc_1985 %in% arboreal_classes)

# Persistent forest (present in every period from 1985 to 2025)
persistent <- rast("data/raw/binary_forest_cover_utm/binary_forest_1985.tif")
for (yr in years[-1]) {
  bf <- rast(sprintf("data/raw/binary_forest_cover_utm/binary_forest_%d.tif", yr))
  persistent <- persistent * bf
}
pts_zone$persistent_forest <- terra::extract(persistent, pts_vect)[, 2]
pts_zone$persistent_forest[is.na(pts_zone$persistent_forest)] <- 0

# Deforestation 2020–2025 (lost forest: was forest in 2020, not in 2025)
r2020 <- rast("data/raw/5y_reclassify_utm/reclass_mapbiomas_2020.tif")
lulc_2020 <- terra::extract(r2020, pts_vect)[, 2]
pts_zone$forest_2020 <- as.integer(lulc_2020 %in% forest_classes)
pts_zone$deforested_2020_2025 <- as.integer(
  pts_zone$forest_2020 == 1 & pts_zone$forest_2025 == 0
)

# Net forest change 1985–2025
pts_zone$forest_lost_1985_2025 <- as.integer(
  pts_zone$forest_1985 == 1 & pts_zone$forest_2025 == 0
)

# 6.4 Define treatment: inside Quilombo territory (Ocupada + CAR) vs. external
pts_zone$treated <- as.integer(pts_zone$zone %in% c("Ocupada", "CAR_nao_ocupada"))

# Drop rows with missing covariates
match_df <- pts_zone |>
  st_drop_geometry() |>
  filter(!is.na(elevation), !is.na(slope))

cat("  Complete cases for matching:", nrow(match_df), "\n")
cat("  Treated (inside territory):", sum(match_df$treated == 1), "\n")
cat("  Control (outside territory):", sum(match_df$treated == 0), "\n\n")

# 6.5 Run matching: nearest-neighbor on elevation + slope, without replacement
cat("  Running MatchIt (nearest neighbor, Mahalanobis)...\n")
m_out <- matchit(
  treated ~ elevation + slope,
  data = match_df,
  method = "nearest",
  distance = "mahalanobis",
  replace = FALSE,
  ratio = 1,
  caliper = c(elevation = 0.5, slope = 0.5)  # 0.5 SD caliper on each
)

cat("  Matching summary:\n")
print(summary(m_out))

# 6.6 Extract matched data
matched_df <- match.data(m_out)

cat("\n  Matched sample size:", nrow(matched_df), "\n")
cat("    Treated:", sum(matched_df$treated == 1), "\n")
cat("    Control:", sum(matched_df$treated == 0), "\n\n")

# 6.7 Balance diagnostics
balance_tbl <- bal.tab(m_out, un = TRUE, thresholds = c(m = 0.1))
cat("  Balance table:\n")
print(balance_tbl)

# Save balance statistics
balance_df <- data.frame(
  variable  = rownames(balance_tbl$Balance),
  balance_tbl$Balance
)
write.csv(balance_df, file.path(out_dir, "matching_balance.csv"),
          row.names = FALSE)

# 6.8 Balance plot (Love plot)
p_balance <- love.plot(m_out,
                       binary = "std",
                       thresholds = c(m = 0.1),
                       colors = c("#e41a1c", "#377eb8"),
                       var.order = "unadjusted",
                       title = "Balanço de covariáveis\n(Pré e Pós-Matching)") +
  theme_classic(base_size = 11)

ggsave(file.path(out_dir, "matching_balance_plot.png"),
       plot = p_balance, width = 8, height = 5, dpi = 300)

cat("  Balance plot saved.\n\n")

# 6.9 Estimate treatment effects on matched sample
cat("── Step 7: Estimating treatment effects ─────────────────────\n")

outcomes <- c("forest_2025", "arboreal_2025", "persistent_forest",
              "deforested_2020_2025", "forest_lost_1985_2025")

outcome_labels <- c(
  "forest_2025"           = "Cobertura florestal 2025",
  "arboreal_2025"         = "Vegetação arbórea 2025",
  "persistent_forest"     = "Floresta persistente (1985–2025)",
  "deforested_2020_2025"  = "Desmatamento 2020–2025",
  "forest_lost_1985_2025" = "Perda florestal 1985–2025"
)

effects_list <- list()

for (outcome in outcomes) {
  treated_vals <- matched_df[[outcome]][matched_df$treated == 1]
  control_vals <- matched_df[[outcome]][matched_df$treated == 0]

  mean_t <- mean(treated_vals, na.rm = TRUE)
  mean_c <- mean(control_vals, na.rm = TRUE)
  att    <- mean_t - mean_c

  # Permutation-based p-value (10 000 shuffles)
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
    ATT_pp          = round(att * 100, 2),   # percentage points
    p_value_perm    = round(p_val, 4),
    n_treated       = length(treated_vals),
    n_control       = length(control_vals)
  )

  cat(sprintf("  %s:\n    Treated = %.1f%%  |  Control = %.1f%%  |  ATT = %+.1f pp  |  p = %.4f\n",
              outcome_labels[outcome],
              mean_t * 100, mean_c * 100, att * 100, p_val))
}

effects_df <- bind_rows(effects_list)
write.csv(effects_df, file.path(out_dir, "matching_effects.csv"),
          row.names = FALSE)

# 6.10 Effect comparison plot
p_effects <- effects_df |>
  mutate(label = factor(label, levels = rev(outcome_labels))) |>
  ggplot(aes(y = label)) +
  geom_segment(aes(x = mean_control, xend = mean_treated, yend = label),
               linewidth = 1.5, color = "grey60") +
  geom_point(aes(x = mean_control, color = "Controle\n(Matching)"), size = 4) +
  geom_point(aes(x = mean_treated, color = "Território\nQuilombola"), size = 4) +
  geom_text(aes(x = (mean_treated + mean_control) / 2,
                label = sprintf("%+.1f pp", ATT_pp)),
            vjust = -1, size = 3.5, fontface = "bold") +
  scale_color_manual(values = c("Controle\n(Matching)" = "#377eb8",
                                "Território\nQuilombola" = "#e41a1c")) +
  labs(
    title = "Efeito do Território Quilombola sobre a cobertura florestal",
    subtitle = "Matching por elevação e declividade (vizinho mais próximo, Mahalanobis)",
    x = "Proporção de pixels (%)",
    y = NULL,
    color = "Grupo"
  ) +
  theme_classic(base_size = 11) +
  theme(legend.position = "bottom",
        plot.title = element_text(face = "bold"))

ggsave(file.path(out_dir, "matching_effect_plot.png"),
       plot = p_effects, width = 10, height = 6, dpi = 300)

cat("\n  Effect plot saved.\n")

# 6.11 Save matched dataset for reproducibility
write.csv(matched_df, file.path(out_dir, "matched_dataset.csv"),
          row.names = FALSE)


# ─────────────────────────────────────────────────────────────────────────────
# 7. SUPPLEMENTARY: Fine-grained comparison (Ocupada vs. CAR vs. External)
# ─────────────────────────────────────────────────────────────────────────────
cat("\n── Step 8: Fine-grained 3-zone comparison ────────────────\n")

# Treat: Ocupada = 2, CAR_nao_ocupada = 1, External = 0
match_df$treat3 <- case_when(
  match_df$zone == "Ocupada" ~ "Ocupada",
  match_df$zone == "CAR_nao_ocupada" ~ "CAR",
  TRUE ~ "Externo"
)

# Simple summary by zone (descriptive, no matching)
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

write.csv(zone3_summary, file.path(out_dir, "zone3_descriptive_summary.csv"),
          row.names = FALSE)

cat("  3-zone descriptive summary:\n")
print(zone3_summary)

# ─────────────────────────────────────────────────────────────────────────────
# 8. DONE
# ─────────────────────────────────────────────────────────────────────────────
cat("\n╔══════════════════════════════════════════════════════════╗\n")
cat("║  Analysis complete!                                     ║\n")
cat("║                                                         ║\n")
cat("║  Outputs saved to: output/spatial_contrast/             ║\n")
cat("║    • zone_composition_full.csv                          ║\n")
cat("║    • zone_composition_summary.csv                       ║\n")
cat("║    • zone_dynamics_comparison.csv                       ║\n")
cat("║    • zone_trajectories.png                              ║\n")
cat("║    • matching_balance.csv                               ║\n")
cat("║    • matching_effects.csv                               ║\n")
cat("║    • matching_balance_plot.png                          ║\n")
cat("║    • matching_effect_plot.png                           ║\n")
cat("║    • matched_dataset.csv                                ║\n")
cat("║    • zone3_descriptive_summary.csv                      ║\n")
cat("╚══════════════════════════════════════════════════════════╝\n")
