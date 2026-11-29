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
library(shadowtext)
library(terra)
library(dplyr)
library(tidyr)
library(ggplot2)
library(patchwork)
library(ggrepel)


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


# Load standard class names and palette if available, or define fallback
if (file.exists("scripts/conf/useful_objects.r")) {
  source("scripts/conf/useful_objects.r")
} else {
  id_names <- c(
    "1"  = "Arboreal vegetation",
    # "2"  = "Savanna formation",
    "3"  = "Herbaceous vegetation",
    "4"  = "Silviculture",
    "5"  = "Pasture",
    #    "6"  = "Perennial crop",
    "7"  = "Agriculture",
    "8"  = "Urbanized area",
    "9"  = "Mining",
    "10" = "Water"
  )
  
  id_colors <- c(
    "1"  = "#1f8d49",
    # "2"  = "#7dc975",
    "3"  = "#7dc975",
    "4"  = "#7a5900",
    "5"  = "#edde8e",
    #"6"  = "#d082de",
    "7"  = "#C27BA0",
    "8"  = "#d4271e",
    "9"  = "#9c0027",
    "10" = "#2532e4"
  )
}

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
# 4. Visualization
# -----------------------------------------------------------------------------
legend_ids <- setdiff(names(id_names), "1")

# Precompute stacked bar midpoints and split inside vs. callout labels
prep_plot_labels <- function(df, id_levels, inside_frac = 0.055, min_pct = 1) {
  max_y <- max(tapply(df$Area_km2, df$End_Year, sum))
  df %>%
    arrange(End_Year, desc(factor(Class_ID, levels = id_levels))) %>%
    group_by(End_Year) %>%
    mutate(
      ymax = cumsum(Area_km2),
      ymin = ymax - Area_km2,
      ymid = (ymin + ymax) / 2,
      pct_txt = as.character(round(Percentage, 2)),
      label_inside = ifelse(
        Area_km2 >= inside_frac * max_y & Percentage >= min_pct,
        pct_txt,
        NA_character_
      ),
      label_outside = ifelse(
        Area_km2 < inside_frac * max_y & Percentage >= min_pct,
        pct_txt,
        NA_character_
      )
    ) %>%
    ungroup()
}

df_loss_plot <- prep_plot_labels(df_loss_dest, names(id_names))
df_gain_plot <- prep_plot_labels(df_gain_orig, names(id_names))

# 4.1 Lost Forest Destination Plot
p_loss <- ggplot(
  df_loss_plot,
  aes(x = factor(End_Year), y = Area_km2, fill = factor(Class_ID, levels = names(id_names)))
) +
  geom_col(position = "stack", width = 0.6) +
  geom_shadowtext(
    aes(y = ymid, label = label_inside),
    color = "white",
    bg.color = "black",
    bg.r = 0.1,
    size = 3,
    show.legend = FALSE,
    na.rm = TRUE
  ) +
  geom_text_repel(
    aes(
      y = ymid,
      label = label_outside,
      color = factor(Class_ID, levels = names(id_names))
    ),
    nudge_x = 0.35,
    direction = "y",
    hjust = 0,
    min.segment.length = 0,
    segment.color = "grey50",
    segment.size = 0.3,
    box.padding = 0.15,
    point.padding = 0.02,
    force = 2,
    max.overlaps = Inf,
    fontface = "bold",
    bg.color = "white",
    bg.r = 0.15,
    size = 3,
    seed = 42,
    show.legend = FALSE,
    na.rm = TRUE
  ) +
  scale_x_discrete(expand = expansion(add = c(0.5, 0.95))) +
  scale_y_continuous(expand = expansion(mult = c(0.02, 0.1))) +
  scale_fill_manual(
    values = id_colors,
    breaks = legend_ids,
    labels = id_names[legend_ids],
    drop = FALSE
  ) +
  scale_color_manual(
    values = id_colors,
    guide = "none"
  ) +
  labs(
    title = "Destination of Lost Forest (Loss)",
    subtitle = "Land cover classes into which forest was converted (Values in % of period loss)",
    x = "Year",
    y = expression("Deforested area (km"^2*")"),
    fill = "Land Cover Class"
  ) +
  theme_classic() +
  theme(legend.position = "bottom")

# 4.2 Reforestation Origin Plot
p_gain <- ggplot(
  df_gain_plot,
  aes(x = factor(End_Year), y = Area_km2, fill = factor(Class_ID, levels = names(id_names)))
) +
  geom_col(position = "stack", width = 0.6) +
  geom_shadowtext(
    aes(y = ymid, label = label_inside),
    color = "white",
    bg.color = "black",
    bg.r = 0.1,
    size = 3,
    show.legend = FALSE,
    na.rm = TRUE
  ) +
  geom_text_repel(
    aes(
      y = ymid,
      label = label_outside,
      color = factor(Class_ID, levels = names(id_names))
    ),
    nudge_x = 0.35,
    direction = "y",
    hjust = 0,
    min.segment.length = 0,
    segment.color = "grey50",
    segment.size = 0.3,
    box.padding = 0.15,
    point.padding = 0.02,
    force = 2,
    max.overlaps = Inf,
    fontface = "bold",
    bg.color = "white",
    bg.r = 0.15,
    size = 3,
    seed = 42,
    show.legend = FALSE,
    na.rm = TRUE
  ) +
  scale_x_discrete(expand = expansion(add = c(0.5, 0.95))) +
  scale_y_continuous(expand = expansion(mult = c(0.02, 0.1))) +
  scale_fill_manual(
    values = id_colors,
    breaks = legend_ids,
    labels = id_names[legend_ids],
    drop = FALSE
  ) +
  scale_color_manual(
    values = id_colors,
    guide = "none"
  ) +
  labs(
    title = "Origin of Reforested / Regenerated Areas (Gain)",
    subtitle = "Previous land use classes that transitioned into forest (Values in % of period gain)",
    x = "Period End Year",
    y = expression("Regenerated area (km"^2*")"),
    fill = "Land Cover Class"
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