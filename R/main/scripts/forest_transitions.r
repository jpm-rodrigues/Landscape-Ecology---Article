# =============================================================================
# Pipeline Script: Forest Transitions by Land Cover Class
# =============================================================================
# Analyzes:
# 1. Which land cover classes lost forest turned into (Deforestation Destination)
# 2. Which land cover classes were reforested/regenerated (Reforestation Origin)
# 3. Disaggregates persistent forest loss vs regenerating forest loss
#
# Inputs:
# - data/raw/5y_reclassify_utm/reclass_mapbiomas_<year>.tif
# - data/raw/forest_dynamics_utm/loss_<year>.tif, gain_<year>.tif
#   (and persistent_loss_<year>.tif, regenerating_loss_<year>.tif)
#
# Outputs:
# - data/raw/forest_dynamics/transitions/loss_dest_class_<year>.tif
# - data/raw/forest_dynamics/transitions/gain_orig_class_<year>.tif
# - output/forest_transitions_all.csv
# - output/forest_loss_destinations.csv
# - output/forest_gain_origins.csv
# - output/forest_transitions_analysis.png
# =============================================================================

library(terra)
library(dplyr)
library(tidyr)
library(ggplot2)
library(patchwork)
library(shadowtext)

# -----------------------------------------------------------------------------
# 1. Configuration and Class Dictionary
# -----------------------------------------------------------------------------
# The rasters are reclassified and projected (EPSG:31983, 30 m) by class_reclassify.r.
# Areas per class use terra::expanse (true cell area) instead of count * 0.0009, so the
# script stays correct if the grid changes (in lon/lat a "30 m" cell is ~845 m²).
class_area_km2 <- function(r) {
  # transform = FALSE: planar grid area, consistent with landscapemetrics and forest_dynamics.r
  e <- expanse(r, unit = "km", byValue = TRUE, transform = FALSE)
  stats::setNames(e$area, e$value)
}


# # Load standard class names and palette if available, or define fallback
# if (file.exists("scripts/conf/useful_objects.r")) {
#   source("scripts/conf/useful_objects.r")
# } else {
#   id_names <- c(
#     "1"  = "Formação florestal",
#     "2"  = "Formação savânica",
#     "3"  = "Formação campestre",
#     "4"  = "Silvicultura",
#     "5"  = "Pastagem",
# #    "6"  = "Lavoura (perene)",
#     "7"  = "Agricultura",
#     "8"  = "Área urbanizada",
#     "9"  = "Mineração",
#     "10" = "Água"
#   )
# 
#   id_colors <- c(
#     "1"  = "#1f8d49",
#     "2"  = "#7dc975",
#     "3"  = "#d6bc74",
#     "4"  = "#7a5900",
#     "5"  = "#edde8e",
#     #"6"  = "#d082de",
#     "7"  = "#C27BA0",
#     "8"  = "#d4271e",
#     "9"  = "#9c0027",
#     "10" = "#2532e4"
#   )
# }

# Directories
dir_dynamics <- "data/raw/forest_dynamics_utm"
dir_reclass  <- "data/raw/5y_reclassify_utm"
dir_output   <- "output/utm"
dir_rasters  <- file.path(dir_dynamics, "transitions")

dir.create(dir_output, recursive = TRUE, showWarnings = FALSE)
dir.create(dir_rasters, recursive = TRUE, showWarnings = FALSE)

# -----------------------------------------------------------------------------
# 2. Transition Extraction Loop Across 5-Year Epochs (1985-2025)
# -----------------------------------------------------------------------------
years <- seq(1985, 2025, by = 5)

df_loss_dest            <- data.frame()
df_gain_orig            <- data.frame()
df_persistent_loss_dest <- data.frame()
df_regen_loss_dest      <- data.frame()

for (i in 2:length(years)) {
  y_prev <- years[i - 1]
  y_curr <- years[i]
  period_label <- paste0(y_prev, "-", y_curr)

  message(sprintf("Processing transitions for epoch: %s ...", period_label))

  # --- 2.1 Load LULC reclassified rasters ---
  reclass_prev_file <- file.path(dir_reclass, paste0("reclass_mapbiomas_", y_prev, ".tif"))
  reclass_curr_file <- file.path(dir_reclass, paste0("reclass_mapbiomas_", y_curr, ".tif"))

  if (!file.exists(reclass_prev_file) || !file.exists(reclass_curr_file)) {
    warning(sprintf("Reclassified LULC rasters missing for %s. Skipping.", period_label))
    next
  }

  rec_prev <- rast(reclass_prev_file)
  rec_curr <- rast(reclass_curr_file)

  # --- 2.2 Load Forest Dynamics rasters ---
  loss_file  <- file.path(dir_dynamics, paste0("loss_", y_curr, ".tif"))
  gain_file  <- file.path(dir_dynamics, paste0("gain_", y_curr, ".tif"))

  if (!file.exists(loss_file) || !file.exists(gain_file)) {
    warning(sprintf("Forest dynamics rasters missing for %d. Skipping.", y_curr))
    next
  }

  loss_r <- rast(loss_file)
  gain_r <- rast(gain_file)

  # --- 2.3 Deforestation Destination: What class did lost forest turn into? ---
  # Pixels deforested between y_prev and y_curr are queried against the LULC map at y_curr
  loss_dest_raster <- mask(rec_curr, loss_r, maskvalues = 0)

  # Export transition raster
  loss_raster_out <- file.path(dir_rasters, paste0("loss_dest_class_", y_curr, ".tif"))
  writeRaster(
    loss_dest_raster,
    loss_raster_out,
    gdal = c("COMPRESS=LZW"),
    datatype = "INT1U",
    overwrite = TRUE
  )

  # Tabular extraction
  freq_loss <- freq(loss_dest_raster)
  if (nrow(freq_loss) > 0) {
    total_loss_px <- sum(freq_loss$count)
    df_loss_period <- data.frame(
      Period          = period_label,
      Start_Year      = y_prev,
      End_Year        = y_curr,
      Transition_Type = "Lost_Forest_Destination",
      Class_ID        = as.integer(freq_loss$value),
      Class_Name      = id_names[as.character(freq_loss$value)],
      Pixel_Count     = freq_loss$count,
      Area_km2        = round(class_area_km2(loss_dest_raster)[as.character(freq_loss$value)], 4),
      Percentage      = round((freq_loss$count / total_loss_px) * 100, 2)
    )
    df_loss_dest <- rbind(df_loss_dest, df_loss_period)
  }

  # --- 2.4 Breakdown: Persistent Loss vs Regenerating Loss Destination ---
  pers_loss_file  <- file.path(dir_dynamics, paste0("persistent_loss_", y_curr, ".tif"))
  regen_loss_file <- file.path(dir_dynamics, paste0("regenerating_loss_", y_curr, ".tif"))

  if (file.exists(pers_loss_file)) {
    pers_r <- rast(pers_loss_file)
    pers_dest_raster <- mask(rec_curr, pers_r, maskvalues = 0)
    freq_pers <- freq(pers_dest_raster)
    if (nrow(freq_pers) > 0) {
      tot_pers_px <- sum(freq_pers$count)
      df_pers_period <- data.frame(
        Period          = period_label,
        Start_Year      = y_prev,
        End_Year        = y_curr,
        Transition_Type = "Persistent_Loss_Destination",
        Class_ID        = as.integer(freq_pers$value),
        Class_Name      = id_names[as.character(freq_pers$value)],
        Pixel_Count     = freq_pers$count,
        Area_km2        = round(class_area_km2(pers_dest_raster)[as.character(freq_pers$value)], 4),
        Percentage      = round((freq_pers$count / tot_pers_px) * 100, 2)
      )
      df_persistent_loss_dest <- rbind(df_persistent_loss_dest, df_pers_period)
    }
  }

  if (file.exists(regen_loss_file)) {
    regen_r <- rast(regen_loss_file)
    regen_dest_raster <- mask(rec_curr, regen_r, maskvalues = 0)
    freq_regen <- freq(regen_dest_raster)
    if (nrow(freq_regen) > 0) {
      tot_regen_px <- sum(freq_regen$count)
      df_regen_period <- data.frame(
        Period          = period_label,
        Start_Year      = y_prev,
        End_Year        = y_curr,
        Transition_Type = "Regenerating_Loss_Destination",
        Class_ID        = as.integer(freq_regen$value),
        Class_Name      = id_names[as.character(freq_regen$value)],
        Pixel_Count     = freq_regen$count,
        Area_km2        = round(class_area_km2(regen_dest_raster)[as.character(freq_regen$value)], 4),
        Percentage      = round((freq_regen$count / tot_regen_px) * 100, 2)
      )
      df_regen_loss_dest <- rbind(df_regen_loss_dest, df_regen_period)
    }
  }

  # --- 2.5 Reforestation Origin: Which classes were converted to forest? ---
  # Pixels that gained forest between y_prev and y_curr are queried against LULC at y_prev
  gain_orig_raster <- mask(rec_prev, gain_r, maskvalues = 0)

  # Export transition raster
  gain_raster_out <- file.path(dir_rasters, paste0("gain_orig_class_", y_curr, ".tif"))
  writeRaster(
    gain_orig_raster,
    gain_raster_out,
    gdal = c("COMPRESS=LZW"),
    datatype = "INT1U",
    overwrite = TRUE
  )

  # Tabular extraction
  freq_gain <- freq(gain_orig_raster)
  if (nrow(freq_gain) > 0) {
    total_gain_px <- sum(freq_gain$count)
    df_gain_period <- data.frame(
      Period          = period_label,
      Start_Year      = y_prev,
      End_Year        = y_curr,
      Transition_Type = "Reforestation_Origin",
      Class_ID        = as.integer(freq_gain$value),
      Class_Name      = id_names[as.character(freq_gain$value)],
      Pixel_Count     = freq_gain$count,
      Area_km2        = round(class_area_km2(gain_orig_raster)[as.character(freq_gain$value)], 4),
      Percentage      = round((freq_gain$count / total_gain_px) * 100, 2)
    )
    df_gain_orig <- rbind(df_gain_orig, df_gain_period)
  }
}

# -----------------------------------------------------------------------------
# 3. Export Tabular Data
# -----------------------------------------------------------------------------
df_transitions_all <- bind_rows(
  df_loss_dest,
  df_gain_orig,
  df_persistent_loss_dest,
  df_regen_loss_dest
)

write.csv(df_transitions_all, file.path(dir_output, "forest_transitions_all.csv"), row.names = FALSE)
write.csv(df_loss_dest, file.path(dir_output, "forest_loss_destinations.csv"), row.names = FALSE)
write.csv(df_gain_orig, file.path(dir_output, "forest_gain_origins.csv"), row.names = FALSE)

message("CSV tables exported to 'output/' successfully.")

# -----------------------------------------------------------------------------
# 4. Generate Visualizations (ggplot2 + patchwork)
# -----------------------------------------------------------------------------
# 4.1 Lost Forest Destination Plot
p_loss <- ggplot(df_loss_dest, aes(x = factor(End_Year), y = Area_km2, fill = factor(Class_ID, levels = names(id_names)))) +
  geom_col(position = "stack") +
  geom_shadowtext(
    aes(label = ifelse(Percentage >= 4, paste0(round(Percentage, 0), "%"), "")),
    position = position_stack(vjust = 0.5),
    color = "white",
    bg.color = "black",
    bg.r = 0.1,
    size = 2.8
  ) +
  scale_fill_manual(values = id_colors, labels = id_names, drop = FALSE) +
  labs(
    title = "Destino da Floresta Desmatada (Perda)",
    subtitle = "Classes para as quais a floresta foi convertida (Valores internos em % da perda do período)",
    x = "Ano",
    y = expression("Área desmatada (km"^2*")"),
    fill = "Classe de Cobertura"
  ) +
  theme_classic() +
  theme(legend.position = "bottom")

# 4.2 Reforestation Origin Plot
p_gain <- ggplot(df_gain_orig, aes(x = factor(End_Year), y = Area_km2, fill = factor(Class_ID, levels = names(id_names)))) +
  geom_col(position = "stack") +
  geom_shadowtext(
    aes(label = ifelse(Percentage >= 4, paste0(round(Percentage, 0), "%"), "")),
    position = position_stack(vjust = 0.5),
    color = "white",
    bg.color = "black",
    bg.r = 0.1,
    size = 2.8
  ) +
  scale_fill_manual(values = id_colors, labels = id_names, drop = FALSE) +
  labs(
    title = "Origem das Áreas Reforestadas / Regeneradas (Ganho)",
    subtitle = "Classes de uso da terra anteriores que deram origem à floresta (Valores internos em % do ganho)",
    x = "Ano final do período",
    y = expression("Área regenerada (km"^2*")"),
    fill = "Classe de Cobertura"
  ) +
  theme_classic() +
  theme(legend.position = "bottom")

# 4.3 Combine into single publication-ready figure
transitions_plot <- (p_loss / p_gain) +
  plot_layout(guides = "collect") &
  theme(
    legend.position = "bottom",
    legend.title = element_text(face = "bold", size = 10),
    legend.text = element_text(size = 9)
  )

print(transitions_plot)
ggsave(
  filename = file.path(dir_output, "forest_transitions_analysis.png"),
  plot = transitions_plot,
  width = 12,
  height = 10,
  dpi = 300
)

message("Transition analysis complete. Figure saved to 'output/forest_transitions_analysis.png'.")
