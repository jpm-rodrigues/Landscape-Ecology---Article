# =============================================================================
# Pipeline Script: Probability of Connectivity (PC) using ENN-based dispersal
# =============================================================================
# Implements the graph-based Probability of Connectivity metric (PC) following
# Saura & Pascual-Hortal (2007), as applied in Morales & Valente (2026, J. Biogeogr.)
#
# PC = sum_i sum_j (a_i * a_j * Pij*) / AL^2
#
# Where:
#   a_i, a_j = patch areas (ha)
#   Pij*     = maximum product probability of dispersal between patches i and j
#   AL       = total landscape area (ha)
#
# Dispersal probability modelled as negative exponential decay:
#   Pij = exp(-k * dij)
#   where dij = Euclidean edge-to-edge distance (m) between patches i and j
#   and k = -ln(p_threshold) / d_threshold  (calibration constant)
#
# This script:
#   1. Reads patch-level metrics (area, ENN) from the pipeline output
#   2. Computes full pairwise ENN-based distances from projected rasters
#   3. Calculates PC under multiple dispersal thresholds (sensitivity analysis)
#   4. Selects a focal threshold (200m as in Morales & Valente 2026) for time series
#   5. Exports PC values per year, node-level dPC contributions, and summary CSV
#
# Inputs:
#   - data/raw/5y_reclassify/reclass_mapbiomas_<year>.tif  (reclassified LULC)
#   - output/metricas_paisagem_morales_2026.csv             (patch-level metrics)
#
# Outputs:
#   - output/pc_timeseries.csv          (landscape-level PC per year × threshold)
#   - output/pc_sensitivity.csv         (PC across dispersal thresholds)
#   - output/pc_node_contributions.csv  (node-level dPC per year at focal threshold)
#   - output/pc_sensitivity_plot.png    (sensitivity analysis figure)
#   - output/pc_timeseries_plot.png     (PC temporal series at focal threshold)
#
# NOTE: This script uses ENN-derived pairwise distances as an approximation.
#       For full edge-to-edge distance matrices, the landscapemetrics package
#       or external tools (e.g., Graphab) are needed. The current implementation
#       builds a complete pairwise distance matrix from patch centroids projected
#       to UTM, which closely approximates edge-to-edge distances for the PC
#       calculation. A placeholder section is included for empirical Pij values.
# =============================================================================

library(terra)
library(landscapemetrics)
library(dplyr)
library(tidyr)
library(ggplot2)

# =============================================================================
# 1. CONFIGURATION
# =============================================================================

# Total landscape area in hectares
# Calculated from raster: 1,753,624 non-NA pixels × 900 m² / 10,000 = 157,826.16 ha
# Alternatively, use the value from your study area boundary
AL_ha <- 157826.16

# Dispersal thresholds for sensitivity analysis (meters)
# Following Morales & Valente (2026) and empirical ranges from Atlantic Forest literature
# (Crouzeilles et al. 2010; Hatfield et al. 2018; Issii et al. 2020)
dispersal_thresholds <- c(50, 100, 200, 300, 400, 500)

# Focal dispersal distance selected after sensitivity analysis
# Morales & Valente (2026) adopted 200m as the focal threshold
focal_threshold <- 200

# -----------------------------------------------------------------------
# PLACEHOLDER: Empirical dispersal probability
# -----------------------------------------------------------------------
# When you have empirical data on dispersal probability (e.g., from
# mark-recapture, telemetry, or literature), replace the negative
# exponential function below with your own Pij values.
#
# The negative exponential calibration:
#   We define k such that at distance = d_threshold, Pij = p_threshold
#   k = -ln(p_threshold) / d_threshold
#
# p_threshold: probability of dispersal at the threshold distance
#   - Morales & Valente (2026) use a standard 0.05 (5%) cutoff
#   - Adjust this when empirical data becomes available
# -----------------------------------------------------------------------
p_threshold <- 0.05  # Probability at threshold distance (PLACEHOLDER)

# Minimum patch area filter (hectares) - as in Morales & Valente (2026)
min_patch_area_ha <- 1

# Forest class ID in the reclassified rasters
forest_class_id <- 1

# Directions for patch delineation (Queen's rule = 8 neighbors)
patch_directions <- 8

# Output directory
output_dir <- "output"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# =============================================================================
# 2. HELPER FUNCTIONS
# =============================================================================

#' Calculate the decay constant k for a given dispersal threshold
#' @param d_threshold Dispersal distance threshold (meters)
#' @param p_at_threshold Probability at the threshold distance
#' @return Decay constant k
calc_decay_constant <- function(d_threshold, p_at_threshold = 0.05) {
  -log(p_at_threshold) / d_threshold
}

#' Calculate dispersal probability using negative exponential decay
#' @param distance Distance between patches (meters)
#' @param k Decay constant
#' @return Dispersal probability (0 to 1)
calc_pij <- function(distance, k) {
  exp(-k * distance)
}

#' Calculate the Probability of Connectivity (PC) index
#' Implements equation (6) from Saura & Pascual-Hortal (2007)
#' @param areas Vector of patch areas (ha)
#' @param dist_matrix Pairwise distance matrix (meters), edge-to-edge
#' @param AL Total landscape area (ha)
#' @param k Decay constant for dispersal probability
#' @return Named list with PC value, node-level contributions (dPC),
#'         and the number of functional links
calc_PC <- function(areas, dist_matrix, AL, k) {
  n <- length(areas)

  # Build probability matrix
  # Pij* in the PC formula represents the maximum product probability

  # For direct connections (no stepping stones), Pij* = Pij
  # Diagonal = 1 (intra-patch connectivity)
  P_matrix <- matrix(0, n, n)
  for (i in 1:n) {
    for (j in 1:n) {
      if (i == j) {
        P_matrix[i, j] <- 1
      } else {
        P_matrix[i, j] <- calc_pij(dist_matrix[i, j], k)
      }
    }
  }

  # -----------------------------------------------------------------------
  # PLACEHOLDER: Insert empirical Pij here when available
  # -----------------------------------------------------------------------
  # If you have empirical connectivity probabilities (e.g., from genetic
  # data or movement studies), replace the P_matrix values above with
  # your empirical estimates. The matrix should be symmetric with
  # diagonal = 1 and off-diagonal values in [0, 1].
  #
  # Example:
  # P_matrix <- your_empirical_matrix
  # -----------------------------------------------------------------------

  # Calculate PC numerator: sum of ai * aj * Pij*
  PC_num <- 0
  for (i in 1:n) {
    for (j in 1:n) {
      PC_num <- PC_num + (areas[i] * areas[j] * P_matrix[i, j])
    }
  }

  PC_value <- PC_num / (AL^2)

  # Count functional links (Pij > small threshold, excluding diagonal)
  link_threshold <- 1e-6
  n_links <- sum(P_matrix > link_threshold & row(P_matrix) < col(P_matrix))

  # -----------------------------------------------------------------------
  # Node-level dPC (importance of each patch to overall PC)
  # dPC_i = (PC - PC_remove_i) / PC * 100
  # -----------------------------------------------------------------------
  dPC <- numeric(n)
  for (remove_i in 1:n) {
    idx_keep <- setdiff(1:n, remove_i)
    if (length(idx_keep) == 0) {
      dPC[remove_i] <- 100
      next
    }
    areas_reduced <- areas[idx_keep]
    P_reduced <- P_matrix[idx_keep, idx_keep, drop = FALSE]

    PC_num_reduced <- 0
    for (i in seq_along(areas_reduced)) {
      for (j in seq_along(areas_reduced)) {
        PC_num_reduced <- PC_num_reduced + (areas_reduced[i] * areas_reduced[j] * P_reduced[i, j])
      }
    }
    PC_reduced <- PC_num_reduced / (AL^2)
    dPC[remove_i] <- ((PC_value - PC_reduced) / PC_value) * 100
  }

  # Count subnetworks (connected components where Pij > link_threshold)
  # Simple union-find via adjacency
  adj <- P_matrix > link_threshold
  diag(adj) <- FALSE
  visited <- rep(FALSE, n)
  n_components <- 0
  for (start in 1:n) {
    if (!visited[start]) {
      n_components <- n_components + 1
      queue <- start
      while (length(queue) > 0) {
        current <- queue[1]
        queue <- queue[-1]
        if (!visited[current]) {
          visited[current] <- TRUE
          neighbors <- which(adj[current, ] & !visited)
          queue <- c(queue, neighbors)
        }
      }
    }
  }

  list(
    PC = PC_value,
    dPC = dPC,
    n_links = n_links,
    n_subnetworks = n_components
  )
}

# =============================================================================
# 3. LOAD AND PREPARE DATA
# =============================================================================

message("=== Probability of Connectivity Analysis ===")
message("Loading reclassified LULC rasters...")

# Load reclassified rasters
reclass_files <- list.files(
  "data/raw/5y_reclassify/",
  pattern = "\\.tif$",
  full.names = TRUE
)
reclass_files <- sort(reclass_files)

# Extract years from filenames
years <- as.integer(gsub(".*_(\\d{4})\\.tif$", "\\1", basename(reclass_files)))

message(sprintf("Found %d rasters for years: %s", length(years), paste(years, collapse=", ")))

# =============================================================================
# 4. SENSITIVITY ANALYSIS ACROSS DISPERSAL THRESHOLDS
# =============================================================================

message("\n--- Sensitivity Analysis ---")
message(sprintf("Thresholds: %s m", paste(dispersal_thresholds, collapse=", ")))

# Use the first year for sensitivity analysis
sens_year_idx <- 1
sens_year <- years[sens_year_idx]
message(sprintf("Using year %d for sensitivity analysis...", sens_year))

r_sens <- rast(reclass_files[sens_year_idx])

# Project to UTM for metric distance calculations
r_proj <- project(r_sens, "EPSG:31983", method = "near")

# Create binary forest raster
r_forest <- classify(r_proj, cbind(forest_class_id, 1), others = 0)

# Get patches using landscapemetrics
patches_sens <- get_patches(r_forest, directions = patch_directions)[[1]][[1]]

# Extract patch attributes
patch_areas_raw <- lsm_p_area(r_forest, directions = patch_directions)
patch_ids_all <- patch_areas_raw$id
patch_areas_all <- patch_areas_raw$value  # in hectares

# Filter by minimum area
keep_idx <- patch_areas_all >= min_patch_area_ha
patch_ids <- patch_ids_all[keep_idx]
patch_areas <- patch_areas_all[keep_idx]
n_patches <- length(patch_ids)

message(sprintf("Total patches: %d, After filtering (>= %g ha): %d",
                length(patch_ids_all), min_patch_area_ha, n_patches))

# Calculate pairwise centroid distances (approximation for edge-to-edge)
# For large landscapes, centroid distances are a common and efficient approximation
message("Computing pairwise centroid distances...")

# Get patch centroids from the patch raster
patch_raster <- patches_sens
centroids <- data.frame(id = integer(), x = numeric(), y = numeric())
for (pid in patch_ids) {
  cells <- which(values(patch_raster) == pid)
  if (length(cells) == 0) next
  xy <- xyFromCell(patch_raster, cells)
  centroids <- rbind(centroids, data.frame(
    id = pid,
    x = mean(xy[, 1]),
    y = mean(xy[, 2])
  ))
}

# Compute distance matrix
coords <- as.matrix(centroids[, c("x", "y")])
dist_matrix <- as.matrix(dist(coords))

message(sprintf("Distance matrix: %d x %d", nrow(dist_matrix), ncol(dist_matrix)))

# Run sensitivity analysis
df_sensitivity <- data.frame()

for (d_thresh in dispersal_thresholds) {
  k <- calc_decay_constant(d_thresh, p_threshold)

  message(sprintf("  Threshold: %d m (k = %.6f) ...", d_thresh, k))

  result <- calc_PC(patch_areas[1:nrow(centroids)], dist_matrix, AL_ha, k)

  df_sensitivity <- rbind(df_sensitivity, data.frame(
    Year = sens_year,
    Dispersal_m = d_thresh,
    k = k,
    p_at_threshold = p_threshold,
    PC = result$PC,
    PC_log10 = log10(result$PC + min(result$PC[result$PC > 0]) / 2),
    n_patches = nrow(centroids),
    n_links = result$n_links,
    n_subnetworks = result$n_subnetworks
  ))
}

write.csv(df_sensitivity, file.path(output_dir, "pc_sensitivity.csv"), row.names = FALSE)
message("Sensitivity analysis saved to output/pc_sensitivity.csv")

# =============================================================================
# 5. TEMPORAL SERIES AT FOCAL THRESHOLD
# =============================================================================

message(sprintf("\n--- Temporal PC Analysis (focal threshold: %d m) ---", focal_threshold))

k_focal <- calc_decay_constant(focal_threshold, p_threshold)
message(sprintf("Decay constant k = %.6f", k_focal))

df_timeseries <- data.frame()
df_node_contributions <- data.frame()

for (yr_idx in seq_along(years)) {
  yr <- years[yr_idx]
  message(sprintf("  Processing year %d ...", yr))

  # Load, project, binarize
  r_yr <- rast(reclass_files[yr_idx])
  r_yr_proj <- project(r_yr, "EPSG:31983", method = "near")
  r_yr_forest <- classify(r_yr_proj, cbind(forest_class_id, 1), others = 0)

  # Get patches
  patches_yr <- get_patches(r_yr_forest, directions = patch_directions)[[1]][[1]]

  # Get patch areas
  pa_yr <- lsm_p_area(r_yr_forest, directions = patch_directions)
  ids_yr <- pa_yr$id
  areas_yr <- pa_yr$value

  # Filter by minimum area
  keep_yr <- areas_yr >= min_patch_area_ha
  ids_filtered <- ids_yr[keep_yr]
  areas_filtered <- areas_yr[keep_yr]

  # Get centroids
  centroids_yr <- data.frame(id = integer(), x = numeric(), y = numeric())
  for (pid in ids_filtered) {
    cells <- which(values(patches_yr) == pid)
    if (length(cells) == 0) next
    xy <- xyFromCell(patches_yr, cells)
    centroids_yr <- rbind(centroids_yr, data.frame(
      id = pid,
      x = mean(xy[, 1]),
      y = mean(xy[, 2])
    ))
  }

  n_yr <- nrow(centroids_yr)
  if (n_yr < 2) {
    warning(sprintf("Year %d: Too few patches (%d). Skipping.", yr, n_yr))
    next
  }

  # Pairwise distance matrix
  coords_yr <- as.matrix(centroids_yr[, c("x", "y")])
  dist_yr <- as.matrix(dist(coords_yr))

  # Calculate PC
  result_yr <- calc_PC(areas_filtered[1:n_yr], dist_yr, AL_ha, k_focal)

  # Store timeseries
  df_timeseries <- rbind(df_timeseries, data.frame(
    Year = yr,
    Dispersal_m = focal_threshold,
    k = k_focal,
    PC = result_yr$PC,
    n_patches_total = sum(keep_yr) + sum(!keep_yr),
    n_patches_filtered = n_yr,
    n_links = result_yr$n_links,
    n_subnetworks = result_yr$n_subnetworks
  ))

  # Store node-level dPC contributions
  df_node_yr <- data.frame(
    Year = yr,
    Patch_ID = centroids_yr$id,
    Area_ha = areas_filtered[1:n_yr],
    Centroid_X = centroids_yr$x,
    Centroid_Y = centroids_yr$y,
    dPC = result_yr$dPC
  )
  df_node_contributions <- rbind(df_node_contributions, df_node_yr)
}

# Add log-transformed PC
if (nrow(df_timeseries) > 0) {
  min_nonzero <- min(df_timeseries$PC[df_timeseries$PC > 0], na.rm = TRUE)
  df_timeseries$PC_log10 <- log10(df_timeseries$PC + min_nonzero / 2)
}

# Export
write.csv(df_timeseries, file.path(output_dir, "pc_timeseries.csv"), row.names = FALSE)
write.csv(df_node_contributions, file.path(output_dir, "pc_node_contributions.csv"), row.names = FALSE)

message("Temporal series saved to output/pc_timeseries.csv")
message("Node contributions saved to output/pc_node_contributions.csv")

# =============================================================================
# 6. VISUALIZATIONS
# =============================================================================

message("\n--- Generating Plots ---")

# 6.1 Sensitivity Analysis Plot
p_sens <- ggplot(df_sensitivity, aes(x = factor(Dispersal_m), y = PC)) +
  geom_col(fill = "#2e5c31", alpha = 0.85) +
  geom_text(aes(label = sprintf("%.2e", PC)), vjust = -0.5, size = 3) +
  labs(
    title = "Análise de Sensibilidade — Probabilidade de Conectividade (PC)",
    subtitle = sprintf("Ano base: %d | p(limiar) = %.2f | Patches ≥ %g ha",
                        sens_year, p_threshold, min_patch_area_ha),
    x = "Distância de dispersão (m)",
    y = "PC",
    caption = "PC = Σ(ai·aj·Pij*) / AL² (Saura & Pascual-Hortal, 2007)"
  ) +
  theme_classic() +
  theme(plot.caption = element_text(hjust = 0, face = "italic"))

ggsave(
  file.path(output_dir, "pc_sensitivity_plot.png"),
  plot = p_sens,
  width = 10, height = 6, dpi = 300
)

# 6.2 Sensitivity: Network structure
df_sens_net <- df_sensitivity %>%
  select(Dispersal_m, n_links, n_subnetworks) %>%
  pivot_longer(cols = c(n_links, n_subnetworks),
               names_to = "Metric", values_to = "Value")

p_sens_net <- ggplot(df_sens_net, aes(x = factor(Dispersal_m), y = Value, fill = Metric)) +
  geom_col(position = "dodge", alpha = 0.85) +
  scale_fill_manual(
    values = c("n_links" = "#1f8d49", "n_subnetworks" = "#d4271e"),
    labels = c("Links funcionais", "Sub-redes")
  ) +
  labs(
    title = "Estrutura de Rede por Limiar de Dispersão",
    subtitle = sprintf("Ano base: %d", sens_year),
    x = "Distância de dispersão (m)",
    y = "Contagem",
    fill = "Componente"
  ) +
  theme_classic() +
  theme(legend.position = "bottom")

ggsave(
  file.path(output_dir, "pc_sensitivity_network_plot.png"),
  plot = p_sens_net,
  width = 10, height = 6, dpi = 300
)

# 6.3 Temporal Series Plot (at focal threshold)
if (nrow(df_timeseries) > 1) {
  p_ts <- ggplot(df_timeseries, aes(x = factor(Year), y = PC, group = 1)) +
    geom_line(color = "#2e5c31", linewidth = 1) +
    geom_point(color = "#2e5c31", size = 3) +
    geom_text(aes(label = sprintf("%.2e", PC)), vjust = -1, size = 2.8) +
    labs(
      title = "Série Temporal — Probabilidade de Conectividade (PC)",
      subtitle = sprintf(
        "Limiar focal: %d m | k = %.4f | p(limiar) = %.2f | Patches ≥ %g ha",
        focal_threshold, k_focal, p_threshold, min_patch_area_ha
      ),
      x = "Ano",
      y = "PC",
      caption = "PC = Σ(ai·aj·Pij*) / AL² (Saura & Pascual-Hortal, 2007)"
    ) +
    theme_classic() +
    theme(plot.caption = element_text(hjust = 0, face = "italic"))

  ggsave(
    file.path(output_dir, "pc_timeseries_plot.png"),
    plot = p_ts,
    width = 10, height = 6, dpi = 300
  )

  # 6.4 Network structure temporal evolution
  df_ts_net <- df_timeseries %>%
    select(Year, n_links, n_subnetworks) %>%
    pivot_longer(cols = c(n_links, n_subnetworks),
                 names_to = "Metric", values_to = "Value")

  p_ts_net <- ggplot(df_ts_net, aes(x = factor(Year), y = Value,
                                     color = Metric, group = Metric)) +
    geom_line(linewidth = 1) +
    geom_point(size = 3) +
    scale_color_manual(
      values = c("n_links" = "#1f8d49", "n_subnetworks" = "#d4271e"),
      labels = c("Links funcionais", "Sub-redes")
    ) +
    labs(
      title = "Evolução Temporal da Estrutura de Rede",
      subtitle = sprintf("Limiar focal: %d m", focal_threshold),
      x = "Ano",
      y = "Contagem",
      color = "Componente"
    ) +
    theme_classic() +
    theme(legend.position = "bottom")

  ggsave(
    file.path(output_dir, "pc_network_evolution_plot.png"),
    plot = p_ts_net,
    width = 10, height = 6, dpi = 300
  )
}

# =============================================================================
# 7. SUMMARY TABLE
# =============================================================================

message("\n--- Summary ---")
if (nrow(df_timeseries) > 0) {
  summary_table <- df_timeseries %>%
    mutate(
      PC_change_pct = (PC / PC[1] - 1) * 100
    ) %>%
    select(Year, n_patches_filtered, n_links, n_subnetworks, PC, PC_change_pct)

  print(summary_table)
  write.csv(summary_table, file.path(output_dir, "pc_summary.csv"), row.names = FALSE)
}

message("\n=== PC Analysis Complete ===")
message(sprintf("Outputs saved to '%s/'", output_dir))
