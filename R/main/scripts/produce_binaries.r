library(terra)

# Define directories (adjust these paths to your system)
input_dir <- "data/raw/5y_reclassify"
output_dir <- "data/raw/binary_forest_cover"

# Create output folder if it doesn't exist
dir.create(output_dir, showWarnings = FALSE)

# Get all .tif files in the directory
tif_files <- list.files(input_dir, pattern = "\\.tif$", full.names = TRUE)

# Define MapBiomas forest classes to become 1
forest_codes <- c(3, 6) 

# Loop through each file, classify, and save
for (file in tif_files) {
  r <- rast(file)
  
  binary_forest <- classify(r, cbind(forest_codes, 1), others = 0)
  
  # Create a new filename prefixing "binary_" to the original name
  out_name <- paste0("binary_forest", basename(file))
  out_path <- file.path(output_dir, out_name)
  
  # Save as an unsigned 8-bit integer
  writeRaster(binary_forest, out_path, datatype = "INT1U", overwrite = TRUE)
  
  message("Processed: ", basename(file))
}
