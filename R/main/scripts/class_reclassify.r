library(terra)
library(readxl)

# 1. Load the reclassification table from the xlsx file
# Adjust column names ('original_code', 'new_code') to match your file headers
reclass_df <- read_xlsx("data/raw/Mapbiomas classes reclassification.xlsx")
reclass_matrix <- as.matrix(reclass_df[, c("Mapbiomas 11 ID", "Novo ID")])

# 2. Path to MapBiomas TIF files
tif_files <- list.files(
  path = "data/raw/mapbiomas_5y/",
  pattern = "\\.tif$",
  full.names = TRUE
)

# 3. Loop through and reclassify each raster
output_dir <- "data/raw/5y_reclassify"
dir.create(output_dir, showWarnings = FALSE)

for (file in tif_files) {
  r <- rast(file)
  
  # Reclassify raster
  r_reclass <- classify(r, reclass_matrix)
  
  # Save reclassified raster with LZW compression
  out_path <- file.path(output_dir, paste0("reclass_", basename(file)))
  writeRaster(
    r_reclass,
    filename = out_path,
    gdal = c("COMPRESS=LZW"),
    datatype = "INT2U", # Adjust datatype according to your max class value
    overwrite = TRUE
  )
}
