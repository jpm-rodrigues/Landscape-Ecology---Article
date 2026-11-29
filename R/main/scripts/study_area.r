library(terra)
library(geobr)

while (dev.cur() > 1) dev.off()

# Safe plotting & cartographic helpers
safe_add <- function(v, ...) {
  if (!is.null(v) && inherits(v, "SpatVector") && nrow(v) > 0) {
    terra::plot(v, ..., add = TRUE)
  }
}

draw_scalebar <- function(x, y, total_w, h, labels, unit = "km", cex = 0.92) {
  seg_w <- total_w / 4
  cols  <- c("#111111", "#ffffff", "#111111", "#ffffff")
  for (k in 0:3) {
    graphics::rect(x + k * seg_w, y, x + (k + 1) * seg_w, y + h,
                   col = cols[k + 1], border = "#111111", lwd = 0.9)
  }
  graphics::text(c(x, x + total_w / 2, x + total_w), rep(y + h, 3),
                 labels = labels, pos = 3, offset = 0.3, cex = cex)
  graphics::text(x + total_w / 2, y, labels = unit, pos = 1, offset = 0.35, cex = cex)
}

draw_north <- function(x, y, w, h, cex = 1.15) {
  graphics::polygon(c(x, x - w / 2, x), c(y, y - h, y - 0.76 * h),
                    col = "#111111", border = "#111111", lwd = 0.9)
  graphics::polygon(c(x, x + w / 2, x), c(y, y - h, y - 0.76 * h),
                    col = "#ffffff", border = "#111111", lwd = 0.9)
  graphics::text(x, y, labels = "N", pos = 3, offset = 0.3, font = 2, cex = cex)
}

draw_halo_text <- function(x, y, labels, cex = 1.05, col = "#1a1a1a") {
  dx <- graphics::strwidth("M", cex = cex) * 0.12
  dy <- graphics::strheight("M", cex = cex) * 0.12
  for (ox in c(-dx, 0, dx)) {
    for (oy in c(-dy, 0, dy)) {
      if (ox != 0 || oy != 0) {
        graphics::text(x + ox, y + oy, labels = labels, cex = cex, font = 2, col = "white")
      }
    }
  }
  graphics::text(x, y, labels = labels, cex = cex, font = 2, col = col)
}

# 1. Load local study shapefiles
recorte_ext  <- vect("data/map/caixa_municipo.shp")
municipios   <- vect("data/map/municipios_int.shp")
territorio   <- vect("data/map/Pontinha_CAR.shp")
area_ocupada <- vect("data/map/Pontinha.shp")
hidrografia  <- vect("data/map/Hidrografia.shp")

# 2. Load & cache Minas Gerais + Biomes
dir.create("data/map/cache", recursive = TRUE, showWarnings = FALSE)
st_file <- "data/map/cache/br_states.gpkg"
bm_file <- "data/map/cache/br_biomes.gpkg"

states_v <- if (file.exists(st_file)) vect(st_file) else {
  v <- vect(read_state(year = 2020, showProgress = FALSE))
  writeVector(v, st_file, overwrite = TRUE)
  v
}
biomes_v <- if (file.exists(bm_file)) vect(bm_file) else {
  v <- vect(read_biomes(year = 2019, showProgress = FALSE))
  writeVector(v, bm_file, overwrite = TRUE)
  v
}

biome_col <- names(biomes_v)[sapply(as.data.frame(biomes_v), function(col) {
  any(grepl("Cerrado", as.character(col), ignore.case = TRUE))
})][1]

if (is.na(biome_col)) {
  biomes_v <- vect(read_biomes(year = 2019, showProgress = FALSE))
  writeVector(biomes_v, bm_file, overwrite = TRUE)
  biome_col <- names(biomes_v)[sapply(as.data.frame(biomes_v), function(col) {
    any(grepl("Cerrado", as.character(col), ignore.case = TRUE))
  })][1]
}

mg_state  <- makeValid(states_v[which(states_v$abbrev_state == "MG"), ])
b_names   <- as.character(biomes_v[[biome_col]][, 1])
cerrado_v <- makeValid(biomes_v[which(grepl("Cerrado", b_names, ignore.case = TRUE)), ])
mata_v    <- makeValid(biomes_v[which(grepl("Mata", b_names, ignore.case = TRUE)), ])

cerrado_mg  <- terra::intersect(project(cerrado_v, crs(mg_state)), mg_state)
mata_mg     <- terra::intersect(project(mata_v, crs(mg_state)), mg_state)
recorte_geo <- project(recorte_ext, crs(mg_state))

# 3. Project study layers & biomes to SIRGAS 2000 / UTM 23S (EPSG:31983)
crs_utm      <- "EPSG:31983"
recorte_ext  <- project(recorte_ext, crs_utm)
municipios   <- project(municipios, crs_utm)
territorio   <- project(territorio, crs_utm)
area_ocupada <- project(area_ocupada, crs_utm)
hidrografia  <- project(hidrografia, crs_utm)
cerrado_utm  <- project(cerrado_v, crs_utm)
mata_utm     <- project(mata_v, crs_utm)

e <- ext(recorte_ext)
map_ext    <- ext(xmin(e) - 5000, xmax(e) + 22500, ymin(e) - 11500, ymax(e) + 4500)
bg_poly    <- as.polygons(map_ext, crs = crs_utm)
mun_crop   <- crop(municipios, map_ext)
hidro_crop <- crop(hidrografia, map_ext)
mun_in_box <- crop(municipios, recorte_ext)

cerrado_bg <- crop(cerrado_utm, map_ext)
mata_bg    <- crop(mata_utm, map_ext)

# 4. Render Two-Panel Figure (300 DPI) with Dedicated Shared North-Arrow Column
dir.create("output", showWarnings = FALSE)
png("output/Figure1_Study_Area.png", width = 4650, height = 2250, res = 300)
layout(matrix(c(1, 2, 3), nrow = 1), widths = c(1, 1.25, 0.13))

# --- PANEL (a): Biome & Regional Context ---
e_mg   <- ext(mg_state)
mg_ext <- ext(xmin(e_mg) - 0.8, xmax(e_mg) + 0.8, ymin(e_mg) - 1.6, ymax(e_mg) + 0.8)
x0_a <- xmin(mg_ext); x1_a <- xmax(mg_ext); dx_a <- x1_a - x0_a
y0_a <- ymin(mg_ext); y1_a <- ymax(mg_ext); dy_a <- y1_a - y0_a

terra::plot(states_v, ext = mg_ext, col = "#f2f2f2", border = "#c4c4c4", lwd = 0.7,
            axes = TRUE, pax = list(side = 1:2, las = 1, cex.axis = 0.9),
            mar = c(3.2, 3.8, 1.2, 1.0), main = "")

safe_add(cerrado_mg,  col = "#e8d399", border = NA)
safe_add(mata_mg,     col = "#99c993", border = NA)
safe_add(mg_state,    col = NA, border = "#3d3d3d", lwd = 1.25)
safe_add(recorte_geo, col = "#ffea00", border = "#111111", lwd = 1.5)
graphics::rect(x0_a, y0_a, x1_a, y1_a, border = "#222222", lwd = 1.0)

graphics::text(x1_a - 0.06 * dx_a, y1_a - 0.065 * dy_a, "(a)", font = 2, cex = 1.5)

bar_deg <- 200 / (111.32 * cos(((y0_a + y1_a) / 2) * pi / 180))
draw_scalebar(x = x0_a + 0.05 * dx_a, y = y1_a - 0.105 * dy_a,
              total_w = bar_deg, h = 0.014 * dy_a,
              labels = c(0, 100, 200), unit = "km", cex = 0.92)

graphics::legend(x = x1_a - 0.025 * dx_a, y = y0_a + 0.025 * dy_a,
                 xjust = 1, yjust = 0,
                 legend = c("Study landscape (148,092 ha)", "Cerrado", "Atlantic Forest"),
                 fill = c("#ffea00", "#e8d399", "#99c993"),
                 border = c("#111111", "#8c8265", "#5c8557"),
                 bg = rgb(1, 1, 1, 0.95), box.col = "#888888",
                 cex = 0.98, y.intersp = 1.25, x.intersp = 1.0)

# --- PANEL (b): Study Landscape & Biome Detail ---
x0_b <- xmin(map_ext); x1_b <- xmax(map_ext); dx_b <- x1_b - x0_b
y0_b <- ymin(map_ext); y1_b <- ymax(map_ext); dy_b <- y1_b - y0_b

terra::plot(bg_poly, ext = map_ext, col = "#f5f5f5", border = NA,
            axes = TRUE, pax = list(side = 1:2, las = 1, cex.axis = 0.9),
            mar = c(3.2, 5.2, 1.2, 0.8), main = "")

safe_add(cerrado_bg, col = "#e8d399", border = NA)
safe_add(mata_bg,    col = "#99c993", border = NA)
safe_add(crop(as.lines(cerrado_utm), map_ext), col = "#5e7356", lty = 3, lwd = 1.2)

safe_add(mun_crop,     col = NA, border = "#9e9e9e", lwd = 0.7)
safe_add(mun_in_box,   col = NA, border = "#555555", lty = 2, lwd = 0.95)
safe_add(hidro_crop,   col = "#3b7ec4", lwd = 0.95)
safe_add(territorio,   col = rgb(0.90, 0.49, 0.13, 0.35), border = "#d35400", lwd = 1.7)
safe_add(area_ocupada, col = rgb(0.75, 0.16, 0.16, 0.85), border = "#641111", lwd = 1.9)
safe_add(recorte_ext,  col = NA, border = "#111111", lwd = 2.4)
graphics::rect(x0_b, y0_b, x1_b, y1_b, border = "#222222", lwd = 1.0)

col_mun <- names(municipios)[sapply(as.data.frame(municipios), function(col) {
  any(grepl("PARAOPEBA", as.character(col), ignore.case = TRUE))
})][1]

if (!is.na(col_mun) && nrow(mun_crop) > 0) {
  mun_foco <- mun_crop[which(grepl("Paraopeba|Caetan", mun_crop[[col_mun]][, 1], ignore.case = TRUE)), ]
  if (nrow(mun_foco) > 0) {
    coords_lbl <- crds(centroids(mun_foco, inside = TRUE))
    lbl_names  <- mun_foco[[col_mun]][, 1]
    for (i in seq_along(lbl_names)) {
      dx <- if (grepl("Caetan", lbl_names[i], ignore.case = TRUE)) 3500 else -1500
      dy <- if (grepl("Caetan", lbl_names[i], ignore.case = TRUE)) 1500 else  4500
      draw_halo_text(coords_lbl[i, 1] + dx, coords_lbl[i, 2] + dy, lbl_names[i], cex = 1.05)
    }
  }
}

graphics::text(x1_b - 0.05 * dx_b, y1_b - 0.065 * dy_b, "(b)", font = 2, cex = 1.5)

draw_scalebar(x = x0_b + 0.045 * dx_b, y = y0_b + 0.055 * dy_b,
              total_w = 10000, h = 0.014 * dy_b,
              labels = c(0, 5, 10), unit = "km", cex = 0.92)

graphics::legend(x = x1_b - 0.02 * dx_b, y = y0_b + 0.02 * dy_b,
                 xjust = 1, yjust = 0,
                 legend = c("Study landscape (148,092 ha)",
                            "Pontinha Territory (CAR: 12,400 ha)",
                            "Occupied area (1,182 ha)",
                            "Cerrado",
                            "Atlantic Forest",
                            "Municipal boundary",
                            "Hydrography"),
                 fill = c(NA,
                          rgb(0.90, 0.49, 0.13, 0.35),
                          rgb(0.75, 0.16, 0.16, 0.85),
                          "#e8d399",
                          "#99c993",
                          NA,
                          NA),
                 border = c("#111111", "#d35400", "#641111", "#8c8265", "#5c8557", NA, NA),
                 lty = c(NA, NA, NA, NA, NA, 2, 1),
                 lwd = c(2.0, NA, NA, NA, NA, 1.2, 1.3),
                 col = c(NA, NA, NA, NA, NA, "#555555", "#3b7ec4"),
                 bg = rgb(1, 1, 1, 0.95), box.col = "#888888",
                 cex = 0.94, y.intersp = 1.2, x.intersp = 1.0)

# --- PANEL 3: Shared North Arrow Outside Both Map Frames ---
graphics::par(mar = c(3.2, 0.0, 1.2, 0.4))
graphics::plot.new()
graphics::plot.window(xlim = c(0, 1), ylim = c(0, 1), asp = NA)
draw_north(x = 0.42, y = 0.91, w = 0.34, h = 0.065, cex = 1.15)

dev.off()