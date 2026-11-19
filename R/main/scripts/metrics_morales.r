library(terra)
library(landscapemetrics)
library(tidyverse)

# 1. Listar e carregar a série histórica do MapBiomas (1985-2025)
arquivos <- list.files("data/raw/5y_reclassify/", pattern = "\\.tif$", full.names = TRUE)
rasters_serie <- rast(arquivos)

# ATENÇÃO: O MapBiomas nativo usa WGS84 (graus). O landscapemetrics exige
# sistema projetado (metros) para calcular área e distância corretamente.
# Altere o EPSG para o fuso UTM da sua área de estudo (ex: 31983 = UTM 23S).
rasters_proj <- project(rasters_serie, "EPSG:31983", method = "near")

# 2. Verificar o raster projetado (garante que está pronto para o pacote)
check_landscape(rasters_proj)

# 3. Definir as métricas de classe para os critérios do InVEST HRA
# ed = Edge Density, area_mn = Mean Patch Area, cai_mn = Core Area Index, enn_mn = Euclidean Nearest-Neighbor
metricas_selecionadas <- c(
  "lsm_c_np", # number of patches (class level)
  "lsm_l_np", # number of patches (landscape level)
  "lsm_p_area", # area (patch level)
  "lsm_c_area", # area (class level)
  "lsm_c_pland", # landscape proportion (class level)
  "lsm_c_cpland", # Core area percentage (class level)
  "lsm_c_ca", # Área total da classe. É uma medida de composição, representando a soma da área de todos as mancahs
  "lsm_c_area_mn", # Área média da mancha
  "lsm_p_shape", #shape index (patch level)
  # métricas de agregação
    # mancha
  'lsm_p_enn', # euclidean nearest neighbor (m)
    # classe
  "lsm_c_ai",
  "lsm_c_clumpy",
  "lsm_c_contig_mn",
  # paisagem
  "lsm_l_ai")

layer_dates <- tibble(
  layer = 1:nlyr(rasters_proj),
  date = str_extract(names(rasters_proj), "\\d{4}")
)


# 4. Calcular as métricas para todos os anos da série
# calculate_lsm processa automaticamente todas as camadas do SpatRaster
resultados <- calculate_lsm(
                rasters_proj,  what = metricas_selecionadas, directions = 8) |>
              left_join(layer_dates, by = "layer") |>
  relocate(date)

resultados <- resultados |>
  left_join(layer_dates, by = "layer") |>
  relocate(date)

resultados <- resultados |>
  relocate(date)
  
write_csv(resultados, "data/raw/resultado_brutos.csv")


# 5. Organizar os dados para facilitar a definição dos tercis/cortes
resultados_limpos <- resultados |>
  # O SpatRaster numera as camadas (1, 2, 3...). Ajuste o ano inicial conforme sua série.
  left_join(layer_dates, by = "layer") |>
  select(date, class, id, metric, value) |>
  pivot_wider(names_from = metric, values_from = value) |>
  arrange(date, class)

write_csv(resultados_limpos, "output/resultados_limpos.csv", col_names = FALSE, append = FALSE)
