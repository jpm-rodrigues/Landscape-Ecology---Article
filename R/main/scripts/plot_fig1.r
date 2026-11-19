# Simple LULC analysis
library(ggplot2)
library(tidyverse)
library(shadowtext)

# Pegando so o que eu preciso e pivotando
pland_analysis <- resultados |>
  left_join(layer_dates, by = "layer") |>  
  select(date, class, metric, value) |>
  pivot_wider(names_from = metric, values_from = value) |>
  unnest(cols = c(pland)) |>
  mutate(class_name = id_names[as.character(class)]) |>
  arrange(date, class) |>
  relocate(class_name, .after = class)
  

# 2. Criar o gráfico de barras
# install.packages("shadowtext")
library(shadowtext)

ggplot(pland_analysis, aes(x = date, y = pland, fill = factor(class, levels = names(id_names)))) +
  geom_col() +
  geom_shadowtext(
    aes(label = ifelse(pland >= 1, round(pland, 2), "")), 
    position = position_stack(vjust = 0.5), 
    color = "white", 
    bg.color = "black", # Contour color
    bg.r = 0.1,        # Contour thickness
    size = 3
  ) +
  scale_fill_manual(
    values = id_colors, 
    labels = id_names
  ) +
  labs(
    title = "Evolução das Classes ao longo dos Anos",
    subtitle = "Valores internos expressos em %",
    x = "Ano",
    y = "Proporção da Paisagem (%)",
    fill = "Classe"
  ) +
  theme_classic() +
  theme(
    legend.position = "bottom"
  )


# install.packages("ggrepel")
library(ggrepel)

ggplot(pland_analysis, aes(x = date, y = pland, fill = factor(class, levels = names(id_names)))) +
  geom_col() +
  geom_text_repel(
    aes(label = ifelse(pland >= 1, round(pland, 2), "")),
    position = position_stack(vjust = 0.5),
    direction = "y",         # Forces labels to only move up/down, staying in their column
    box.padding = 0.2,       # Minimum spacing between labels
    min.segment.length = 0,  # Draws a small line if the label moves outside its bar
    color = "white",
    bg.color = "black",      # Native contour color
    bg.r = 0.1,             # Native contour thickness
    size = 3,
    show.legend = FALSE      # Prevents 'a' from appearing inside the color legend boxes
  ) +
  scale_fill_manual(
    values = id_colors, 
    labels = id_names
  ) +
  labs(
    title = "Evolução das Classes ao longo dos Anos",
    subtitle = "Valores internos expressos em %",
    x = "Ano",
    y = "Proporção da Paisagem (%)",
    fill = "Classe"
  ) +
  theme_classic() +
  theme(
    legend.position = "bottom"
  )

ggsave("LULC_analysis.png", width = 8, height = 4.5, units = "in", dpi = 300)
# 
