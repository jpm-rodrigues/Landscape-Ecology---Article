library(terra)

# Binary forest rasters derived from the RECLASSIFIED + PROJECTED maps
# (see class_reclassify.r). In the reclassified maps, forest formation is class 1.
# (The previous version applied the raw MapBiomas codes c(3, 6) to the reclassified
# maps, where 3 = grassland and 6 = perennial crop; those outputs
# 'binary_forestreclass_*' were wrong and should not be used.)
input_dir <- "data/raw/5y_reclassify_utm"
output_dir <- "data/raw/binary_forest_cover_utm"

dir.create(output_dir, showWarnings = FALSE)

# Reclassified class ID(s) that become 1 (forest)
forest_ids <- 1

tif_files <- sort(list.files(input_dir, pattern = "\\.tif$", full.names = TRUE))

for (file in tif_files) {
  r <- rast(file)
  year <- gsub(".*_(\\d{4})\\.tif$", "\\1", basename(file))

  binary_forest <- classify(r, cbind(forest_ids, 1), others = 0)

  out_path <- file.path(output_dir, paste0("binary_forest_", year, ".tif"))
  writeRaster(binary_forest, out_path, datatype = "INT1U", overwrite = TRUE)

  message("Processed: ", basename(file))
}
