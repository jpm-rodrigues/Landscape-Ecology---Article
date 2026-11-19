library(terra)
#useful_objects
#class ID - name
id_names <- c("1" = "Formação florestal",
              "2" = "Formação savânica",
              "3" = "Formação campestre",
              "4" = "Silvicultura",
              "5" = "Pastagem",
              "6" = "Lavoura (perene)",
              "7" = "Lavoura (temporária)",
              "8" = "Área urbanizada",
              "9" = "Mineração",
              "10" = "Água")

#class colors
id_colors <- c("1" = "#1f8d49",
               "2" = "#7dc975",
               "3" = "#d6bc74",
               "4" = "#7a5900",
               "5" = "#edde8e",
               "6" = "#d082de",
               "7" = "#C27BA0",
               "8" = "#d4271e",
               "9" = "#9c0027",
               "10" = "#2532e4")

# Pegando datas do spatraster
layer_dates <- tibble(
  layer = 1:nlyr(rasters_proj),
  date = str_extract(names(rasters_proj), "\\d{4}")
)

