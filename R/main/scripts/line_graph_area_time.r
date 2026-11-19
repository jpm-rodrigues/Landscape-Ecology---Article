library(dplyr)
library(purrr)
library(ggplot2)
library(ggrepel)

area_summary <- pland_analysis %>%
  mutate(total_area = map_dbl(area, sum, na.rm = TRUE)/100) %>%
  group_by(date, class, class_name) %>%
  summarise(total_area = sum(total_area, na.rm = TRUE), .groups = "drop") %>%
  group_by(date) %>%
  mutate(pct = (total_area / sum(total_area)) * 100) %>%
  ungroup()

p <- ggplot(area_summary, aes(x = date, y = total_area, color = factor(class), group = class)) +
  geom_line(linewidth = 1) +
  geom_point(size = 2.5) +
  geom_text_repel(
    data = ~ .x %>%
      mutate(label = sprintf("%.1f%%", pct)) %>%
      group_by(class) %>%
      filter(
        date %in% c(min(.x$date), max(.x$date)) |
          row_number() == which.min(total_area) |
          row_number() == which.max(total_area)
      ) %>%
      filter(
        date %in% c(min(.x$date), max(.x$date)) |
          !label %in% label[date %in% c(min(.x$date), max(.x$date))]
      ) %>%
      distinct(class, label, .keep_all = TRUE) %>%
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
  scale_x_discrete(expand = expansion(mult = c(0.08, 0.08))) +
  coord_cartesian(clip = "off") +
  scale_color_manual(
    values = id_colors,
    labels = id_names
  ) +
  labs(
    title = "Evolução da Área por Classe de Uso e Cobertura da Terra",
    subtitle = "Área total (km²) e proporção relativa (%) da paisagem ao longo dos anos",
    x = "Ano",
    y = "Área Total (km²)",
    color = "Classe"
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

ggsave("area_classes_evolucao.png", plot = p, width = 16, height = 9, units = "in", dpi = 300, scale = 0.6)
