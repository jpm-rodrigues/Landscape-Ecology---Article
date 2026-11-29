library(terra)
library(readxl)

# =============================================================================
# Reclassify MapBiomas rasters AND project them once to a metric CRS.
#
# Why: the MapBiomas rasters are in lon/lat (EPSG:4326), where a "30 m" pixel
# covers ~845 m2 at this latitude (not 900 m2), and different scripts used to
# project them independently (terra picked a ~28.83 m resolution by default).
# Doing the projection here, once and on an explicit grid, makes every
# downstream script (metrics, forest dynamics, transitions, connectivity) work
# on exactly the same cells, with exact areas and distances in metres.
#
# Output: data/raw/5y_reclassify_utm/reclass_mapbiomas_<year>.tif
# (the old geographic rasters in data/raw/5y_reclassify/ are NOT overwritten)
# =============================================================================

target_crs <- "EPSG:31983"  # SIRGAS 2000 / UTM zone 23S
target_res <- 30            # metres (nominal MapBiomas/Landsat resolution)

# 1. Load the reclassification table from the xlsx file
reclass_df <- read_xlsx("data/raw/Mapbiomas classes reclassification_v3.xlsx")
reclass_matrix <- as.matrix(reclass_df[, c("Mapbiomas 11 ID", "Novo ID")])

# 2. Path to MapBiomas TIF files
tif_files <- sort(list.files(
  path = "data/raw/mapbiomas_5y/",
  pattern = "\\.tif$",
  full.names = TRUE
))

# 3. Build ONE template grid shared by every year.
# The extent is the bounding box of the projected study area, snapped outwards
# to multiples of the resolution so that the grid is reproducible.
r_first <- rast(tif_files[1])
e <- ext(project(r_first, target_crs))
template <- rast(
  xmin = floor(e$xmin / target_res) * target_res,
  xmax = ceiling(e$xmax / target_res) * target_res,
  ymin = floor(e$ymin / target_res) * target_res,
  ymax = ceiling(e$ymax / target_res) * target_res,
  resolution = target_res,
  crs = target_crs
)

# 4. Loop through, reclassify, project (nearest neighbour: categorical data)
output_dir <- "data/raw/5y_reclassify_utm"
dir.create(output_dir, showWarnings = FALSE)

for (file in tif_files) {
  r <- rast(file)
  stopifnot(same.crs(r, r_first), isTRUE(all.equal(as.vector(ext(r)), as.vector(ext(r_first)))))

  # Reclassify in the original grid, then resample once onto the template
  r_reclass <- classify(r, reclass_matrix)
  r_utm <- project(r_reclass, template, method = "near")

  out_path <- file.path(output_dir, paste0("reclass_", basename(file)))
  writeRaster(
    r_utm,
    filename = out_path,
    gdal = c("COMPRESS=LZW"),
    datatype = "INT2U", # Adjust datatype according to your max class value
    overwrite = TRUE
  )
  message("Processed: ", basename(out_path))
}

# 5. Sanity checks: every layer must share CRS, resolution and extent
check <- rast(list.files(output_dir, pattern = "\\.tif$", full.names = TRUE))
message(sprintf(
  "OK: %d layers, CRS %s, resolution %s m, cell area %.1f m2",
  nlyr(check), crs(check, describe = TRUE)$code,
  paste(res(check), collapse = " x "), prod(res(check))
))
