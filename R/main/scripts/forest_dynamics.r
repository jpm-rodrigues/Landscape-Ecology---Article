library(terra)

# Factor to convert the sum of 30m MapBiomas pixels directly into km²
pixel_area_km2 <- 0.0009

# Ensure the output directory exists before running the loop
output_dir <- "data/raw/forest_dynamics"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Create data frame to store all metrics (including Persistent_km2 for Plot 3)
df_fig4 <- data.frame(
  Year = integer(),
  Stable_km2 = numeric(),
  Gain_km2 = numeric(),
  Loss_km2 = numeric(),
  Persistent_km2 = numeric(),
  Persistent_Loss_perc = numeric(),
  Regenerating_Loss_perc = numeric()
)

# 1. Chronological list of binary forest rasters (1985-2025)
file_paths <- c(
  "data/raw/binary_forest_cover/binary_forestmapbiomas_1985.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_1990.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_1995.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_2000.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_2005.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_2010.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_2015.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_2020.tif",
  "data/raw/binary_forest_cover/binary_forestmapbiomas_2025.tif"
)

# 2. Load rasters
rasters <- lapply(file_paths, rast)

# 3. Initialize baseline states (1985)
forest_prev <- rasters[[1]]
persistent_prev <- forest_prev
gain_prev <- forest_prev * 0

# 4. Loop through subsequent 5-year periods
for (i in 2:length(rasters)) {
  
  year <- 1985 + (i - 1) * 5
  forest_current <- rasters[[i]]
  
  # --- CALCULATIONS ---
  # Epoch-to-epoch Stable Forest (For Plot 1)
  epoch_stable <- forest_prev * forest_current
  
  # Cumulative Persistent Forest (For Plot 3)
  persistent_current <- persistent_prev * forest_current
  
  # Forest Gain & Loss
  gain_raw <- forest_current - forest_prev
  gain_current <- ifel(gain_raw < 0, 0, gain_raw)
  
  loss_raw <- forest_prev - forest_current
  loss_current <- ifel(loss_raw < 0, 0, loss_raw)
  
  # Deforestation Dynamics
  persistent_loss <- loss_current * persistent_prev
  regenerating_loss <- loss_current * gain_prev
  
  # --- EXPORT RASTERS ---
  writeRaster(epoch_stable, file.path(output_dir, paste0("epoch_stable_", year, ".tif")), overwrite=TRUE)
  writeRaster(persistent_current, file.path(output_dir, paste0("persistent_forest_", year, ".tif")), overwrite=TRUE)
  writeRaster(gain_current, file.path(output_dir, paste0("gain_", year, ".tif")), overwrite=TRUE)
  writeRaster(loss_current, file.path(output_dir, paste0("loss_", year, ".tif")), overwrite=TRUE)
  writeRaster(persistent_loss, file.path(output_dir, paste0("persistent_loss_", year, ".tif")), overwrite=TRUE)
  writeRaster(regenerating_loss, file.path(output_dir, paste0("regenerating_loss_", year, ".tif")), overwrite=TRUE)
  
  # --- DATA EXTRACTION ---
  count_stable <- global(epoch_stable, "sum", na.rm=TRUE)[1,1]
  count_gain <- global(gain_current, "sum", na.rm=TRUE)[1,1]
  count_loss <- global(loss_current, "sum", na.rm=TRUE)[1,1]
  count_persistent <- global(persistent_current, "sum", na.rm=TRUE)[1,1]
  count_pers_loss <- global(persistent_loss, "sum", na.rm=TRUE)[1,1]
  count_regen_loss <- global(regenerating_loss, "sum", na.rm=TRUE)[1,1]
  
  stable_km2 <- count_stable * pixel_area_km2
  gain_km2 <- count_gain * pixel_area_km2
  loss_km2 <- count_loss * pixel_area_km2
  persistent_km2 <- count_persistent * pixel_area_km2
  
  pers_loss_km2 <- count_pers_loss * pixel_area_km2
  regen_loss_km2 <- count_regen_loss * pixel_area_km2
  total_loss_km2 <- pers_loss_km2 + regen_loss_km2
  
  perc_persistent_loss <- (pers_loss_km2 / total_loss_km2) * 100
  perc_regenerating_loss <- (regen_loss_km2 / total_loss_km2) * 100
  
  # Append metrics to df_fig4
  df_fig4 <- rbind(df_fig4, data.frame(
    Year = year,
    Stable_km2 = stable_km2,
    Gain_km2 = gain_km2,
    Loss_km2 = loss_km2,
    Persistent_km2 = persistent_km2,
    Persistent_Loss_perc = perc_persistent_loss,
    Regenerating_Loss_perc = perc_regenerating_loss
  ))
  
  # Update states for next iteration
  forest_prev <- forest_current
  persistent_prev <- persistent_current
  gain_prev <- gain_current
}
