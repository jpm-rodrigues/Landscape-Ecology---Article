# =============================================================================
# Pipeline Script: Annual Arboreal Vegetation Dynamics & Age Tracking (1985-2025)
# =============================================================================
# Reconciled with original 'forest_dynamics.r':
# - Preserves exact raster filenames (epoch_stable_, persistent_forest_, etc.)
# - Preserves exact df_fig4 columns (Forest_km2, Persistent_Loss_perc, etc.)
# - Retains mass-balance stopifnot() sanity checks
# - Adds continuous stand age (veg_age_<year>.tif), ephemeral clearing (<= 5 yr),
#   stock-relative loss rates, and 5-year vs. annual sensitivity comparison
# =============================================================================
library(terra)
library(dplyr)
library(stringr)
library(readr)

# -----------------------------------------------------------------------------
# 1. Configuration & Helper Functions
# -----------------------------------------------------------------------------
arboreal_class_id <- 1L  # Class 1 = Arboreal vegetation (Forest + Savanna)

dir_reclass  <- "data/raw/full_series_reclassify_utm"
dir_dynamics <- "data/raw/full_series_dynamics_utm"
dir_output   <- "output/utm"

dir.create(dir_dynamics, recursive = TRUE, showWarnings = FALSE)
dir.create(dir_output, recursive = TRUE, showWarnings = FALSE)

# -----------------------------------------------------------------------------
# 2. Index Annual Reclassified Rasters (1985-2025)
# -----------------------------------------------------------------------------
reclass_files <- sort(list.files(
  path = dir_reclass,
  pattern = "\\.tif$",
  full.names = TRUE
))
stopifnot("No reclassified TIFs found in dir_reclass." = length(reclass_files) > 1)

reclass_years <- str_extract(basename(reclass_files), "\\d{4}")
valid_idx     <- !is.na(reclass_years)
reclass_map   <- stats::setNames(reclass_files[valid_idx], reclass_years[valid_idx])

years <- sort(as.integer(names(reclass_map)))
message(sprintf(
  "Found %d annual reclassified rasters (%d to %d).",
  length(years), min(years), max(years)
))

# -----------------------------------------------------------------------------
# 3. Initialize Baseline Year (t0 = 1985) & Planar Cell Area
# -----------------------------------------------------------------------------
y0 <- years[1]
rec_0 <- rast(reclass_map[as.character(y0)])
stopifnot(!is.lonlat(rec_0))

# Planar grid area in km² (matches forest_dynamics.r & landscapemetrics)
cell_km2 <- cellSize(rec_0, unit = "km", transform = FALSE)
area_km2 <- function(r) global(r * cell_km2, "sum", na.rm = TRUE)[1, 1]

forest_prev     <- as.int(rec_0 == arboreal_class_id)
persistent_prev <- forest_prev
age_prev        <- forest_prev  # Age = 1 in 1985 for arboreal pixels, 0 otherwise

writeRaster(
  persistent_prev,
  file.path(dir_dynamics, paste0("persistent_forest_", y0, ".tif")),
  gdal = c("COMPRESS=LZW"), datatype = "INT1U", overwrite = TRUE
)
writeRaster(
  age_prev,
  file.path(dir_dynamics, paste0("veg_age_", y0, ".tif")),
  gdal = c("COMPRESS=LZW"), datatype = "INT1U", overwrite = TRUE
)

df_fig4_annual <- data.frame()

# -----------------------------------------------------------------------------
# 4. Loop Through All Consecutive Annual Steps (1985-2025)
# -----------------------------------------------------------------------------
for (i in 2:length(years)) {
  y_prev <- years[i - 1]
  year   <- years[i]
  message(sprintf("Computing annual dynamics for %d-%d ...", y_prev, year))
  
  rec_curr <- rast(reclass_map[as.character(year)])
  forest_current <- as.int(rec_curr == arboreal_class_id)
  
  # --- CALCULATIONS (matching forest_dynamics.r) ---
  epoch_stable       <- forest_prev * forest_current
  persistent_current <- persistent_prev * forest_current
  
  gain_raw     <- forest_current - forest_prev
  gain_current <- ifel(gain_raw < 0, 0L, gain_raw)
  
  loss_raw     <- forest_prev - forest_current
  loss_current <- ifel(loss_raw < 0, 0L, loss_raw)
  
  persistent_loss   <- loss_current * persistent_prev
  regenerating_loss <- loss_current * (1L - persistent_prev)
  
  # --- NEW: Continuous Vegetation Age & Ephemeral Loss (<= 5 years) ---
  age_current      <- as.int((age_prev + 1L) * forest_current)
  clearing_age     <- as.int(age_prev * loss_current)
  ephemeral_loss   <- as.int((clearing_age >= 1L) & (clearing_age <= 5L))
  regenerating_cur <- as.int(forest_current * (1L - persistent_current))
  
  # --- EXPORT RASTERS (original filenames + age) ---
  writeRaster(epoch_stable,       file.path(dir_dynamics, paste0("epoch_stable_", year, ".tif")),       gdal = c("COMPRESS=LZW"), datatype = "INT1U", overwrite = TRUE)
  writeRaster(persistent_current, file.path(dir_dynamics, paste0("persistent_forest_", year, ".tif")),  gdal = c("COMPRESS=LZW"), datatype = "INT1U", overwrite = TRUE)
  writeRaster(gain_current,       file.path(dir_dynamics, paste0("gain_", year, ".tif")),               gdal = c("COMPRESS=LZW"), datatype = "INT1U", overwrite = TRUE)
  writeRaster(loss_current,       file.path(dir_dynamics, paste0("loss_", year, ".tif")),               gdal = c("COMPRESS=LZW"), datatype = "INT1U", overwrite = TRUE)
  writeRaster(persistent_loss,    file.path(dir_dynamics, paste0("persistent_loss_", year, ".tif")),    gdal = c("COMPRESS=LZW"), datatype = "INT1U", overwrite = TRUE)
  writeRaster(regenerating_loss,  file.path(dir_dynamics, paste0("regenerating_loss_", year, ".tif")),  gdal = c("COMPRESS=LZW"), datatype = "INT1U", overwrite = TRUE)
  writeRaster(age_current,        file.path(dir_dynamics, paste0("veg_age_", year, ".tif")),            gdal = c("COMPRESS=LZW"), datatype = "INT1U", overwrite = TRUE)
  
  # --- DATA EXTRACTION ---
  forest_km2       <- area_km2(forest_current)
  stable_km2       <- area_km2(epoch_stable)
  gain_km2         <- area_km2(gain_current)
  loss_km2         <- area_km2(loss_current)
  persistent_km2   <- area_km2(persistent_current)
  regenerating_km2 <- forest_km2 - persistent_km2
  
  pers_loss_km2    <- area_km2(persistent_loss)
  regen_loss_km2   <- area_km2(regenerating_loss)
  ephem_loss_km2   <- area_km2(ephemeral_loss)
  
  # Sanity checks from original forest_dynamics.r
  stopifnot(
    abs(stable_km2 + gain_km2 - forest_km2) < 1e-6,
    abs(pers_loss_km2 + regen_loss_km2 - loss_km2) < 1e-6
  )
  
  # Original df_fig4 percentages (share of total period loss, summing to 100%)
  perc_persistent_loss   <- ifelse(loss_km2 > 0, (pers_loss_km2 / loss_km2) * 100, NA_real_)
  perc_regenerating_loss <- ifelse(loss_km2 > 0, (regen_loss_km2 / loss_km2) * 100, NA_real_)
  
  # Stock-relative turnover rates (loss relative to standing stock at t_n-1)
  pers_prev_km2  <- area_km2(persistent_prev)
  regen_prev_km2 <- area_km2(forest_prev) - pers_prev_km2
  rel_loss_pers  <- ifelse(pers_prev_km2 > 0, (pers_loss_km2 / pers_prev_km2) * 100, NA_real_)
  rel_loss_regen <- ifelse(regen_prev_km2 > 0, (regen_loss_km2 / regen_prev_km2) * 100, NA_real_)
  
  # Mean age of regenerating vegetation in current year
  regen_age_r  <- mask(age_current, regenerating_cur, maskvalues = 0)
  mean_age_val <- global(regen_age_r, fun = "mean", na.rm = TRUE)[1, 1]
  
  df_fig4_annual <- rbind(df_fig4_annual, data.frame(
    Year                   = year,
    Forest_km2             = forest_km2,
    Stable_km2             = stable_km2,
    Gain_km2               = gain_km2,
    Loss_km2               = loss_km2,
    Persistent_km2         = persistent_km2,
    Regenerating_km2       = regenerating_km2,
    Persistent_Loss_perc   = perc_persistent_loss,
    Regenerating_Loss_perc = perc_regenerating_loss,
    Rel_Loss_Pers_stock_pc = rel_loss_pers,
    Rel_Loss_Regen_stock_pc= rel_loss_regen,
    Ephemeral_Loss_le5y_km2= ephem_loss_km2,
    Mean_Regen_Age_yr      = as.numeric(mean_age_val)
  ))
  
  # Update states for next iteration
  forest_prev     <- forest_current
  persistent_prev <- persistent_current
  age_prev        <- age_current
}

write.csv(df_fig4_annual, file.path(dir_output, "forest_dynamics_metrics_annual.csv"), row.names = FALSE)

# -----------------------------------------------------------------------------
# 5. Sensitivity Comparison: 5-Year vs. Annual & 1985 vs. 1990 Baseline
# -----------------------------------------------------------------------------
compute_persistence_summary <- function(year_vec, label) {
  r0 <- as.int(rast(reclass_map[as.character(year_vec[1])]) == arboreal_class_id)
  p_run <- r0
  cum_gain <- 0
  cum_loss <- 0
  
  for (k in 2:length(year_vec)) {
    rk     <- as.int(rast(reclass_map[as.character(year_vec[k])]) == arboreal_class_id)
    prev_k <- as.int(rast(reclass_map[as.character(year_vec[k - 1])]) == arboreal_class_id)
    
    p_run    <- as.int(p_run * rk)
    cum_gain <- cum_gain + area_km2(ifel((rk - prev_k) < 0, 0L, rk - prev_k))
    cum_loss <- cum_loss + area_km2(ifel((prev_k - rk) < 0, 0L, prev_k - rk))
  }
  
  end_tot  <- area_km2(rk)
  end_pers <- area_km2(p_run)
  end_reg  <- end_tot - end_pers
  
  tibble(
    Scenario               = label,
    Start_Year             = year_vec[1],
    End_Year               = year_vec[length(year_vec)],
    Steps                  = length(year_vec) - 1,
    Final_Forest_km2       = round(end_tot, 2),
    Final_Persistent_km2   = round(end_pers, 2),
    Final_Regenerating_km2 = round(end_reg, 2),
    Persistent_Share_pct   = round((end_pers / end_tot) * 100, 2),
    Regenerating_Share_pct = round((end_reg / end_tot) * 100, 2),
    Cumulative_Gain_km2    = round(cum_gain, 2),
    Cumulative_Loss_km2    = round(cum_loss, 2)
  )
}

years_5y_1985 <- years[years %% 5 == 0]
years_an_1985 <- years
years_5y_1990 <- years_5y_1985[years_5y_1985 >= 1990]
years_an_1990 <- years_an_1985[years_an_1985 >= 1990]

df_sensitivity <- bind_rows(
  compute_persistence_summary(years_5y_1985, "Quinquennial (1985-2025)"),
  compute_persistence_summary(years_an_1985, "Annual (1985-2025)"),
  compute_persistence_summary(years_5y_1990, "Quinquennial Sensitivity (1990-2025)"),
  compute_persistence_summary(years_an_1990, "Annual Sensitivity (1990-2025)")
)

write_csv(df_sensitivity, file.path(dir_output, "sensitivity_5y_vs_annual.csv"))
print(df_sensitivity)