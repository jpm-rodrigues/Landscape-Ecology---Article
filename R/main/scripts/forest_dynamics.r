library(terra)

# The binary rasters (produce_binaries.r) come from the reclassified maps already
# projected to EPSG:31983 at 30 m, so each cell is 900 m². Areas are still computed
# with terra::cellSize (not count * 0.0009) so the script stays correct if the grid
# or CRS ever changes (in lon/lat a "30 m" cell is ~845 m², not 900 m²).

# Ensure the output directory exists before running the loop
output_dir <- "data/raw/forest_dynamics_utm"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Create data frame to store all metrics (including Persistent_km2 for Plot 3)
df_fig4 <- data.frame(
  Year = integer(),
  Forest_km2 = numeric(),
  Stable_km2 = numeric(),
  Gain_km2 = numeric(),
  Loss_km2 = numeric(),
  Persistent_km2 = numeric(),
  Regenerating_km2 = numeric(),
  Persistent_Loss_perc = numeric(),
  Regenerating_Loss_perc = numeric()
)

# 1. Chronological list of binary forest rasters (1985-2025)
file_paths <- sprintf("data/raw/binary_forest_cover_utm/binary_forest_%d.tif", seq(1985, 2025, by = 5))

# 2. Load rasters
rasters <- lapply(file_paths, rast)
stopifnot(!is.lonlat(rasters[[1]]))

# True cell area (km²) and helper to sum an indicator raster into km²
# transform = FALSE: planar grid area (900 m2), the same convention used by landscapemetrics.
# (The default ellipsoidal area is ~0.07% larger in UTM and would not match the metrics.)
cell_km2 <- cellSize(rasters[[1]], unit = "km", transform = FALSE)
area_km2 <- function(r) global(r * cell_km2, "sum", na.rm = TRUE)[1, 1]

# 3. Initialize baseline states (1985)
# Persistent forest = forest present in 1985 that has remained forest ever since
# (Morales & Valente 2026). Regenerating forest = any other forest, i.e. forest
# that originated from a gain event after 1985 (= total forest - persistent).
forest_prev <- rasters[[1]]
persistent_prev <- forest_prev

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
  # Every lost pixel was forest in t(n-1), so it was either persistent or
  # regenerating. NOTE: the original Eq. 5 (Loss * Gain_(n-1)) only counts
  # regenerating forest gained in the immediately preceding interval, leaving
  # older regenerating forest unassigned; here the partition is complete.
  persistent_loss <- loss_current * persistent_prev
  regenerating_loss <- loss_current * (1 - persistent_prev)
  
  # --- EXPORT RASTERS ---
  writeRaster(epoch_stable, file.path(output_dir, paste0("epoch_stable_", year, ".tif")), overwrite=TRUE)
  writeRaster(persistent_current, file.path(output_dir, paste0("persistent_forest_", year, ".tif")), overwrite=TRUE)
  writeRaster(gain_current, file.path(output_dir, paste0("gain_", year, ".tif")), overwrite=TRUE)
  writeRaster(loss_current, file.path(output_dir, paste0("loss_", year, ".tif")), overwrite=TRUE)
  writeRaster(persistent_loss, file.path(output_dir, paste0("persistent_loss_", year, ".tif")), overwrite=TRUE)
  writeRaster(regenerating_loss, file.path(output_dir, paste0("regenerating_loss_", year, ".tif")), overwrite=TRUE)
  
  # --- DATA EXTRACTION ---
  forest_km2 <- area_km2(forest_current)
  stable_km2 <- area_km2(epoch_stable)
  gain_km2 <- area_km2(gain_current)
  loss_km2 <- area_km2(loss_current)
  persistent_km2 <- area_km2(persistent_current)
  regenerating_km2 <- forest_km2 - persistent_km2
  
  pers_loss_km2 <- area_km2(persistent_loss)
  regen_loss_km2 <- area_km2(regenerating_loss)
  
  # Sanity checks: the event balances must close exactly
  stopifnot(
    abs(stable_km2 + gain_km2 - forest_km2) < 1e-6,
    abs(pers_loss_km2 + regen_loss_km2 - loss_km2) < 1e-6
  )
  
  perc_persistent_loss <- (pers_loss_km2 / loss_km2) * 100
  perc_regenerating_loss <- (regen_loss_km2 / loss_km2) * 100
  
  # Append metrics to df_fig4
  df_fig4 <- rbind(df_fig4, data.frame(
    Year = year,
    Forest_km2 = forest_km2,
    Stable_km2 = stable_km2,
    Gain_km2 = gain_km2,
    Loss_km2 = loss_km2,
    Persistent_km2 = persistent_km2,
    Regenerating_km2 = regenerating_km2,
    Persistent_Loss_perc = perc_persistent_loss,
    Regenerating_Loss_perc = perc_regenerating_loss
  ))
  
  # Update states for next iteration
  forest_prev <- forest_current
  persistent_prev <- persistent_current
}

dir.create("output/utm", recursive = TRUE, showWarnings = FALSE)
write.csv(df_fig4, "output/utm/forest_dynamics_metrics.csv", row.names = FALSE)
