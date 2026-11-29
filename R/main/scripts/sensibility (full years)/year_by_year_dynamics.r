# =============================================================================
# Pipeline Script: Annual Arboreal Vegetation Dynamics & Age Tracking (1985-2025)
# =============================================================================
# Implements Equations 1-7 (Section 2.4) year-by-year and tracks stand age:
# 1. Generates binary dynamics rasters in 'data/raw/full_series_dynamics_utm/'
#    required by 'year_by_year_forest_transitions.r'
# 2. Tracks continuous vegetation age (veg_age_<year>.tif) and age at clearing
# 3. Computes annual areas, relative loss rates, and ephemerality metrics
# 4. Generates a sensitivity comparison: 5-year apparent vs. annual true persistence
#    (including 1985 vs. 1990 baseline check)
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

# Helper to compute planar area (km²) of pixels equal to 1 in a binary SpatRaster
binary_area_km2 <- function(r) {
  e <- expanse(r, unit = "km", byValue = TRUE, transform = FALSE)
  val1 <- e$area[e$value == 1]
  if (length(val1) == 0) return(0)
  as.numeric(val1)
}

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
# 3. Initialize Baseline Year (t0 = 1985)
# -----------------------------------------------------------------------------
y0 <- years[1]
message(sprintf("Initializing baseline year t0 = %d ...", y0))

rec_0 <- rast(reclass_map[as.character(y0)])
arb_prev  <- as.int(rec_0 == arboreal_class_id)
pers_prev <- arb_prev          # Eq. baseline: 100% of initial cover is persistent
age_prev  <- arb_prev          # Age = 1 in 1985 for arboreal pixels, 0 otherwise

writeRaster(
  pers_prev,
  file.path(dir_dynamics, paste0("persistent_", y0, ".tif")),
  gdal = c("COMPRESS=LZW"), datatype = "INT1U", overwrite = TRUE
)
writeRaster(
  age_prev,
  file.path(dir_dynamics, paste0("veg_age_", y0, ".tif")),
  gdal = c("COMPRESS=LZW"), datatype = "INT1U", overwrite = TRUE
)

area_t0 <- binary_area_km2(arb_prev)

df_dynamics <- tibble(
  Period                  = paste0(y0, " (Baseline)"),
  Start_Year              = y0,
  End_Year                = y0,
  Total_Arboreal_km2      = round(area_t0, 4),
  Persistent_km2          = round(area_t0, 4),
  Regenerating_km2        = 0,
  Persistent_Share_pct    = 100,
  Regenerating_Share_pct  = 0,
  Stable_km2              = round(area_t0, 4),
  Gain_km2                = 0,
  Loss_km2                = 0,
  Persistent_Loss_km2     = 0,
  Regenerating_Loss_km2   = 0,
  Rel_Loss_Persistent_pct = 0,
  Rel_Loss_Regen_pct      = NA_real_,
  Ephemeral_Loss_le5y_km2 = 0,
  Mean_Regen_Age_yr       = NA_real_
)

# -----------------------------------------------------------------------------
# 4. Annual Dynamics Loop (Equations 1-7 & Vegetation Age)
# -----------------------------------------------------------------------------
for (i in 2:length(years)) {
  y_prev <- years[i - 1]
  y_curr <- years[i]
  period_label <- paste0(y_prev, "-", y_curr)
  
  message(sprintf("Computing annual dynamics for %s ...", period_label))
  
  rec_curr <- rast(reclass_map[as.character(y_curr)])
  arb_curr <- as.int(rec_curr == arboreal_class_id)
  
  # Pairwise transitions (Equations 1-3)
  stable_r <- as.int(arb_prev * arb_curr)
  gain_r   <- as.int((1L - arb_prev) * arb_curr)
  loss_r   <- as.int(arb_prev * (1L - arb_curr))
  
  # Cumulative persistence & regeneration (Equations 4-5)
  pers_curr  <- as.int(pers_prev * arb_curr)
  regen_curr <- as.int(arb_curr * (1L - pers_curr))
  
  # Stratified loss by pixel history at tn-1 (Equations 6-7)
  pers_loss_r  <- as.int(loss_r * pers_prev)
  regen_loss_r <- as.int(loss_r * (1L - pers_prev))
  
  # Continuous stand age (increments +1 for consecutive arboreal years, resets to 0 on loss)
  age_curr <- as.int((age_prev + 1L) * arb_curr)
  
  # Age at clearing for lost pixels (used to quantify ephemeral regeneration <= 5 yrs)
  clearing_age_r <- as.int(age_prev * loss_r)
  ephemeral_loss_r <- as.int((clearing_age_r >= 1L) & (clearing_age_r <= 5L))
  
  # Export rasters required by forest_transitions.r & downstream analyses
  out_list <- list(
    stable            = stable_r,
    gain              = gain_r,
    loss              = loss_r,
    persistent        = pers_curr,
    regenerating      = regen_curr,
    persistent_loss   = pers_loss_r,
    regenerating_loss = regen_loss_r,
    veg_age           = age_curr
  )
  
  for (nm in names(out_list)) {
    writeRaster(
      out_list[[nm]],
      file.path(dir_dynamics, sprintf("%s_%d.tif", nm, y_curr)),
      gdal = c("COMPRESS=LZW"),
      datatype = "INT1U",
      overwrite = TRUE
    )
  }
  
  # Compute areas (km²)
  tot_arb_km2    <- binary_area_km2(arb_curr)
  pers_km2       <- binary_area_km2(pers_curr)
  regen_km2      <- binary_area_km2(regen_curr)
  stable_km2     <- binary_area_km2(stable_r)
  gain_km2       <- binary_area_km2(gain_r)
  loss_km2       <- binary_area_km2(loss_r)
  pers_loss_km2  <- binary_area_km2(pers_loss_r)
  regen_loss_km2 <- binary_area_km2(regen_loss_r)
  ephem_loss_km2 <- binary_area_km2(ephemeral_loss_r)
  
  # Available stock at tn-1 for relative loss rates
  pers_prev_km2  <- binary_area_km2(pers_prev)
  regen_prev_km2 <- binary_area_km2(as.int(arb_prev * (1L - pers_prev)))
  
  rel_loss_pers  <- if (pers_prev_km2 > 0) (pers_loss_km2 / pers_prev_km2) * 100 else NA_real_
  rel_loss_regen <- if (regen_prev_km2 > 0) (regen_loss_km2 / regen_prev_km2) * 100 else NA_real_
  
  # Mean age of regenerating stands in y_curr
  regen_age_r <- mask(age_curr, regen_curr, maskvalues = 0)
  mean_age_val <- global(regen_age_r, fun = "mean", na.rm = TRUE)[1, 1]
  
  df_dynamics <- bind_rows(
    df_dynamics,
    tibble(
      Period                  = period_label,
      Start_Year              = y_prev,
      End_Year                = y_curr,
      Total_Arboreal_km2      = round(tot_arb_km2, 4),
      Persistent_km2          = round(pers_km2, 4),
      Regenerating_km2        = round(regen_km2, 4),
      Persistent_Share_pct    = round((pers_km2 / tot_arb_km2) * 100, 2),
      Regenerating_Share_pct  = round((regen_km2 / tot_arb_km2) * 100, 2),
      Stable_km2              = round(stable_km2, 4),
      Gain_km2                = round(gain_km2, 4),
      Loss_km2                = round(loss_km2, 4),
      Persistent_Loss_km2     = round(pers_loss_km2, 4),
      Regenerating_Loss_km2   = round(regen_loss_km2, 4),
      Rel_Loss_Persistent_pct = round(rel_loss_pers, 2),
      Rel_Loss_Regen_pct      = round(rel_loss_regen, 2),
      Ephemeral_Loss_le5y_km2 = round(ephem_loss_km2, 4),
      Mean_Regen_Age_yr       = round(as.numeric(mean_age_val), 2)
    )
  )
  
  # Advance state to tn
  arb_prev  <- arb_curr
  pers_prev <- pers_curr
  age_prev  <- age_curr
}

write_csv(df_dynamics, file.path(dir_output, "forest_dynamics_annual.csv"))
message("Annual dynamics table saved to 'output/utm/forest_dynamics_annual.csv'.")

# -----------------------------------------------------------------------------
# 5. Sensitivity Comparison: 5-Year vs. Annual & 1985 vs. 1990 Baseline
# -----------------------------------------------------------------------------
compute_persistence_summary <- function(year_vec, label) {
  r0 <- as.int(rast(reclass_map[as.character(year_vec[1])]) == arboreal_class_id)
  p_run <- r0
  cum_gain <- 0
  cum_loss <- 0
  
  for (k in 2:length(year_vec)) {
    rk <- as.int(rast(reclass_map[as.character(year_vec[k])]) == arboreal_class_id)
    prev_k <- as.int(rast(reclass_map[as.character(year_vec[k - 1])]) == arboreal_class_id)
    
    p_run <- as.int(p_run * rk)
    cum_gain <- cum_gain + binary_area_km2(as.int((1L - prev_k) * rk))
    cum_loss <- cum_loss + binary_area_km2(as.int(prev_k * (1L - rk)))
  }
  
  end_tot  <- binary_area_km2(rk)
  end_pers <- binary_area_km2(p_run)
  end_reg  <- end_tot - end_pers
  
  tibble(
    Scenario               = label,
    Start_Year             = year_vec[1],
    End_Year               = year_vec[length(year_vec)],
    Steps                  = length(year_vec) - 1,
    Final_Arboreal_km2     = round(end_tot, 2),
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
message("Sensitivity table saved to 'output/utm/sensitivity_5y_vs_annual.csv'.")