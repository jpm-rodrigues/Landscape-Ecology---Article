library(terra)
library(readxl)
library(landscapemetrics)
library(tidyverse)
library(ggrepel)

# This script reclassify and reprojects the LULC for all years, computates
# class metrics and generates a line plot equiv of fig1.



# =============================================================================
# 1. Reclassify annual MapBiomas rasters & project onto a shared 30 m UTM grid
# =============================================================================
target_crs <- "EPSG:31983"  # SIRGAS 2000 / UTM zone 23S
target_res <- 30            # metres (nominal MapBiomas/Landsat resolution)

# Load the reclassification lookup table
reclass_df <- read_xlsx("data/raw/Mapbiomas classes reclassification_v3.xlsx")
reclass_matrix <- as.matrix(reclass_df[, c("Mapbiomas 11 ID", "Novo ID")])

# List raw annual geographic TIF files
tif_files <- sort(list.files(
  path = "data/raw/full_series/",
  pattern = "\\.tif$",
  full.names = TRUE
))
stopifnot(length(tif_files) > 0)

# Build ONE template grid shared by every year, snapped outward to 30 m multiples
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

# Output directory for reclassified & projected annual rasters
reclass_utm_dir <- "data/raw/full_series_reclassify_utm"
dir.create(reclass_utm_dir, recursive = TRUE, showWarnings = FALSE)

for (file in tif_files) {
  r <- rast(file)
  stopifnot(
    same.crs(r, r_first),
    isTRUE(all.equal(as.vector(ext(r)), as.vector(ext(r_first))))
  )
  
  # Reclassify in native grid, then project once onto the metric template (nearest neighbour)
  r_reclass <- classify(r, reclass_matrix)
  r_utm <- project(r_reclass, template, method = "near")
  
  out_path <- file.path(reclass_utm_dir, paste0("reclass_", basename(file)))
  writeRaster(
    r_utm,
    filename = out_path,
    gdal = c("COMPRESS=LZW"),
    datatype = "INT2U",
    overwrite = TRUE
  )
  message("Processed: ", basename(out_path))
}

# =============================================================================
# 2. Load projected stack & run landscape sanity checks
# =============================================================================
utm_files <- sort(list.files(reclass_utm_dir, pattern = "\\.tif$", full.names = TRUE))
rasters_proj <- rast(utm_files)

stopifnot(!is.lonlat(rasters_proj))
message(sprintf(
  "OK: %d layers, CRS %s, resolution %s m, cell area %.1f m2",
  nlyr(rasters_proj), crs(rasters_proj, describe = TRUE)$code,
  paste(res(rasters_proj), collapse = " x "), prod(res(rasters_proj))
))
check_landscape(rasters_proj)

# =============================================================================
# 3. Compute class-level area & landscape proportion (no patch metrics)
# =============================================================================
metricas_selecionadas <- c(
  "lsm_c_ca",    # Total class area (ha)
  "lsm_c_pland"  # Percentage of landscape (%)
)

layer_dates <- tibble(
  layer = 1:nlyr(rasters_proj),
  date  = coalesce(
    str_extract(names(rasters_proj), "\\d{4}"),
    str_extract(basename(utm_files), "\\d{4}")
  )
)

resultados <- calculate_lsm(
  rasters_proj,
  what = metricas_selecionadas,
  directions = 8
) |>
  left_join(layer_dates, by = "layer") |>
  relocate(date)

# Save raw and tidy tabular outputs
dir.create("output", recursive = TRUE, showWarnings = FALSE)
write_csv(resultados, "data/raw/resultado_brutos_full_series_utm30.csv")

resultados_limpos <- resultados |>
  select(date, class, metric, value) |>
  pivot_wider(names_from = metric, values_from = value) |>
  arrange(date, class)

write_csv(resultados_limpos, "output/resultados_limpos_full_series_utm30.csv")

# =============================================================================
# 4. Prepare class labels/colors and summarize area (km²) & proportion (%)
# =============================================================================
source("~/Mestrado/9. Trabalho final/R/main/scripts/conf/useful_objects.r")

area_summary <- resultados_limpos |>
  mutate(
    class_fct  = factor(as.character(class), levels = names(id_names)),
    class_name = recode(as.character(class), !!!id_names),
    total_area = ca / 100,  # Convert hectares (ha) to km²
    pct        = pland      # Relative landscape proportion (%)
  ) |>
  select(date, class, class_fct, class_name, total_area, pct)

# =============================================================================
# 5. Plot annual area evolution by LULC class
# =============================================================================
p <- ggplot(area_summary, aes(x = date, y = total_area, color = class_fct, group = class_fct)) +
  geom_line(linewidth = 1) +
  geom_point(size = 2) +
  geom_text_repel(
    data = ~ .x |>
      mutate(label = sprintf("%.1f%%", pct)) |>
      group_by(class_fct) |>
      filter(
        date %in% c(min(.x$date), max(.x$date)) |
          row_number() == which.min(total_area) |
          row_number() == which.max(total_area)
      ) |>
      filter(
        date %in% c(min(.x$date), max(.x$date)) |
          !label %in% label[date %in% c(min(.x$date), max(.x$date))]
      ) |>
      distinct(class_fct, label, .keep_all = TRUE) |>
      ungroup(),
    aes(label = label),
    size = 3.2,
    fontface = "bold",
    bg.color = "white",
    bg.r = 0.15,
    box.padding = 0.45,
    point.padding = 0.4,
    force = 2,
    min.segment.length = 0.2,
    segment.color = "grey50",
    segment.size = 0.3,
    max.overlaps = Inf,
    show.legend = FALSE
  ) +
  scale_x_discrete(
    breaks = function(x) x[seq(1, length(x), by = 2)],
    expand = expansion(mult = c(0.08, 0.08))
  ) +
  coord_cartesian(clip = "off") +
  scale_color_manual(
    values = id_colors,
    labels = id_names
  ) +
  labs(
    title = "Area Evolution by Land Use and Land Cover Class",
    subtitle = "Total area (km²) and relative proportion (%) of the landscape over the years",
    x = "Year",
    y = "Total Area (km²)",
    color = "Class"
  ) +
  theme_classic(base_size = 12) +  
  theme(
    legend.position = "bottom",
    legend.title = element_text(face = "bold"),
    plot.title = element_text(face = "bold", size = 14),
    plot.subtitle = element_text(size = 11, color = "grey30"),
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid.major.y = element_line(color = "grey90", linetype = "dashed")
  )

print(p)

ggsave("output/area_classes_evolution_annual.png", plot = p, width = 16, height = 9, units = "in", dpi = 300, scale = 0.6)
