library(terra)
library(geobr)

# -------------------------------------------------------------------------
# 1. Load local study shapefiles
# -------------------------------------------------------------------------
recorte_ext  <- vect("data/map/caixa_municipo.shp")   # Study landscape bounding box (148,092 ha)
municipios   <- vect("data/map/municipios_int.shp")   # Municipalities
territorio   <- vect("data/map/Pontinha_CAR.shp")     # Pontinha Territory (CAR: 12,400 ha)
area_ocupada <- vect("data/map/Pontinha.shp")         # Pontinha Occupied Area (1,182 ha)
hidrografia  <- vect("data/map/Hidrografia.shp")      # Rivers / drainage

# -------------------------------------------------------------------------
# 2. Load Minas Gerais & Biome boundaries (cached locally after first run)
# -------------------------------------------------------------------------
dir.create("data/map/cache", recursive = TRUE, showWarnings = FALSE)
states_cache <- "data/map/cache/br_states.gpkg"
biomes_cache <- "data/map/cache/br_biomes.gpkg"

if (!file.exists(states_cache)) {
  states_v <- vect(read_state(year = 2020, showProgress = FALSE))
  writeVector(states_v, states_cache, overwrite = TRUE)
} else {
  states_v <- vect(states_cache)
}

if (!file.exists(biomes_cache)) {
  biomes_v <- vect(read_biomes(year = 2019, showProgress = FALSE))
  writeVector(biomes_v, biomes_cache, overwrite = TRUE)
} else {
  biomes_v <- vect(biomes_cache)
}

# Isolate Minas Gerais and clip biomes to Cerrado and Atlantic Forest
mg_state <- states_v[states_v$abbrev_state == "MG", ]
biomes_geo <- project(biomes_v, crs(mg_state))
biomes_mg  <- intersect(biomes_geo, mg_state)

biome_norm <- toupper(iconv(biomes_mg$name_biome, to = "ASCII//TRANSLIT"))
cerrado_mg <- aggregate(biomes_mg[biome_norm == "CERRADO", ])
mata_mg    <- aggregate(biomes_mg[biome_norm == "MATA ATLANTICA", ])

# Project study bounding box to geographic coordinates (SIRGAS 2000) for Panel (a)
recorte_geo <- project(recorte_ext, crs(mg_state))

# -------------------------------------------------------------------------
# 3. Project study layers to SIRGAS 2000 / UTM Zone 23S (EPSG:31983) for Panel (b)
# -------------------------------------------------------------------------
target_crs   <- "EPSG:31983"
recorte_ext  <- project(recorte_ext, target_crs)
municipios   <- project(municipios, target_crs)
territorio   <- project(territorio, target_crs)
area_ocupada <- project(area_ocupada, target_crs)
hidrografia  <- project(hidrografia, target_crs)

# Asymmetric extent for Panel (b): generous bottom & right margin for readable legend
e <- ext(recorte_ext)
map_extent <- ext(
  e$xmin - 5500,
  e$xmax + 17500,
  e$ymin - 10500,
  e$ymax + 5000
)

bg_poly    <- as.polygons(map_extent, crs = target_crs)
mun_crop   <- crop(municipios, map_extent)
hidro_crop <- crop(hidrografia, map_extent)

# -------------------------------------------------------------------------
# 4. Render Two-Panel Figure (300 DPI)
# -------------------------------------------------------------------------
dir.create("output", showWarnings = FALSE)
png("output/Figure1_Study_Area.png", width = 4500, height = 2250, res = 300)

layout(matrix(c(1, 2), nrow = 1), widths = c(1, 1.25))

# =========================================================================
# PANEL (a): Biome & Regional Context (Minas Gerais)
# =========================================================================
mg_ext <- ext(mg_state) * 1.12

plot(
  states_v,
  ext = mg_ext,
  col = "#f2f2f2",
  border = "#c4c4c4",
  lwd = 0.7,
  axes = TRUE,
  pax = list(side = 1:2, las = 1, cex.axis = 0.9),
  mar = c(3.2, 3.8, 1.5, 1.0),
  main = ""
)
axis(3, labels = FALSE, tcl = -0.3)
axis(4, labels = FALSE, tcl = -0.3)

# Plot Cerrado and Atlantic Forest inside Minas Gerais
plot(cerrado_mg, col = "#efe4c4", border = NA, add = TRUE)
plot(mata_mg,    col = "#c7dfc2", border = NA, add = TRUE)
plot(mg_state,   col = NA, border = "#4d4d4d", lwd = 1.2, add = TRUE)

# Highlight 148,092 ha study landscape in bright yellow
plot(recorte_geo, col = "#ffea00", border = "#111111", lwd = 1.5, add = TRUE)

# Panel label (a), scale bar (top-left), and biome legend (bottom-right)
text(mg_ext$xmax - 0.55, mg_ext$ymax - 0.55, "(a)", font = 2, cex = 1.5)

sbar(
  d = 200,
  xy = "topleft",
  type = "bar",
  divs = 4,
  lonlat = TRUE,
  below = "km",
  label = c(0, 100, 200),
  cex = 0.9
)

legend(
  "bottomright",
  inset = c(0.02, 0.02),
  legend = c(
    "Study landscape (148,092 ha)",
    "Cerrado",
    "Atlantic Forest"
  ),
  fill = c("#ffea00", "#efe4c4", "#c7dfc2"),
  border = c("#111111", "#8c8265", "#6d8a67"),
  bg = rgb(1, 1, 1, alpha = 0.94),
  box.col = "#999999",
  cex = 0.98,
  y.intersp = 1.3,
  x.intersp = 1.1
)

# =========================================================================
# PANEL (b): Study Landscape & Pontinha Territory Detail
# =========================================================================
plot(
  bg_poly,
  ext = map_extent,
  col = "#ebebeb",
  border = NA,
  axes = TRUE,
  pax = list(side = 1:2, las = 1, cex.axis = 0.9),
  mar = c(3.2, 5.2, 1.5, 1.5),
  main = ""
)
axis(3, labels = FALSE, tcl = -0.3)
axis(4, labels = FALSE, tcl = -0.3)

# Surrounding municipal borders + highlighted 148,092 ha bounding box interior
plot(mun_crop, col = NA, border = "#bdbdbd", lwd = 0.7, add = TRUE)
plot(recorte_ext, col = "#fcfaf2", border = NA, add = TRUE)
plot(crop(municipios, recorte_ext), col = NA, border = "#666666", lty = 2, lwd = 0.95, add = TRUE)

# Hydrography
plot(hidro_crop, col = "#4a90d9", lwd = 0.9, add = TRUE)

# Pontinha Territory (CAR: 12,400 ha) and Occupied Area (1,182 ha)
plot(
  territorio,
  col = rgb(0.90, 0.49, 0.13, alpha = 0.32),
  border = "#d35400",
  lwd = 1.7,
  add = TRUE
)

plot(
  area_ocupada,
  col = rgb(0.75, 0.16, 0.16, alpha = 0.85),
  border = "#641111",
  lwd = 1.9,
  add = TRUE
)

# Thick outer border of the 148,092 ha study landscape bounding box
plot(recorte_ext, col = NA, border = "#111111", lwd = 2.4, add = TRUE)

# Municipality labels offset cleanly away from borders
col_mun <- names(municipios)[sapply(as.data.frame(municipios), function(col) {
  any(grepl("PARAOPEBA", toupper(iconv(as.character(col), to = "ASCII//TRANSLIT")), fixed = TRUE))
})][1]

nomes_norm <- toupper(iconv(mun_crop[[col_mun]][, 1], to = "ASCII//TRANSLIT"))
mun_foco   <- mun_crop[nomes_norm %in% c("PARAOPEBA", "CAETANOPOLIS"), ]
pts_lbl    <- centroids(mun_foco, inside = TRUE)
coords_lbl <- crds(pts_lbl)
lbl_names  <- mun_foco[[col_mun]][, 1]

for (i in seq_along(lbl_names)) {
  nome_clean <- toupper(iconv(lbl_names[i], to = "ASCII//TRANSLIT"))
  dx <- if (grepl("CAETANOPOLIS", nome_clean)) 3500 else -1500
  dy <- if (grepl("CAETANOPOLIS", nome_clean)) 1500 else  4500
  text(
    coords_lbl[i, 1] + dx,
    coords_lbl[i, 2] + dy,
    labels = lbl_names[i],
    cex = 1.05,
    font = 2,
    col = "#1a1a1a",
    halo = TRUE
  )
}

# Panel label (b), North arrow (top-left), and 10 km scale bar (bottom-left)
text(map_extent$xmax - 2200, map_extent$ymax - 2200, "(b)", font = 2, cex = 1.5)

north(xy = "topleft", type = 2, cex = 1.0)
sbar(
  d = 10000,
  xy = "bottomleft",
  type = "bar",
  divs = 4,
  below = "km",
  label = c(0, 5, 10),
  cex = 0.9
)

# Large, readable legend in bottom-right corner
legend(
  "bottomright",
  inset = c(0.015, 0.015),
  legend = c(
    "Study landscape (148,092 ha)",
    "Pontinha Territory (CAR: 12,400 ha)",
    "Occupied area (1,182 ha)",
    "Municipal boundary",
    "Hydrography"
  ),
  fill = c(
    "#fcfaf2",
    rgb(0.90, 0.49, 0.13, alpha = 0.32),
    rgb(0.75, 0.16, 0.16, alpha = 0.85),
    NA,
    NA
  ),
  border = c("#111111", "#d35400", "#641111", NA, NA),
  lty = c(NA, NA, NA, 2, 1),
  lwd = c(NA, NA, NA, 1.2, 1.3),
  col = c(NA, NA, NA, "#666666", "#4a90d9"),
  bg = rgb(1, 1, 1, alpha = 0.95),
  box.col = "#999999",
  cex = 1.02,
  y.intersp = 1.35,
  x.intersp = 1.1
)

dev.off()