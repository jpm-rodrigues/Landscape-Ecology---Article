library(tidyverse)
library(ggplot2)
library(ggridges) # Required for the ridgeline density plots

# 1. Extract and Pivot Patch Metrics (Area and Shape)
df_shape <- resultados |>
  # Filter only patch-level area and shape metrics for the forest class
  filter(metric %in% c("area", "shape"), class == 1) |> 
  select(date, id, metric, value) |>
  # Pivot wider so each patch (id) has its area and shape on the same row
  pivot_wider(names_from = metric, values_from = value) |>
  mutate(
    # Convert date to factor so geom_density_ridges groups curves by year
    date = factor(date),
    # Classify based on the study's area thresholds
    Area_Class = case_when(
      area < 10 ~ "< 10 ha",
      area >= 10 & area < 60 ~ "10–60 ha",
      area >= 60 & area < 180 ~ "60–180 ha",
      area >= 180 & area < 400 ~ "180–400 ha",
      area >= 400 ~ "> 400 ha"
    ),
    # Set factor levels sequentially for the facet wrap order (left to right)
    Area_Class = factor(Area_Class, levels = c("< 10 ha", "10–60 ha", "60–180 ha", "180–400 ha", "> 400 ha"))
  )

# 2. Calculate Summary Statistics for the Annotations
# Extracts Mean (μ), Median (Md), Standard Deviation (SD), and patch count (n)
df_stats <- df_shape |>
  group_by(date, Area_Class) |>
  summarise(
    mean_val = mean(shape, na.rm = TRUE),
    md_val = median(shape, na.rm = TRUE),
    sd_val = sd(shape, na.rm = TRUE),
    n_val = n(),
    .groups = "drop"
  ) |>
  mutate(
    # Format the text block using \u03bc for the greek mu symbol
    label = sprintf("\u03bc=%.1f\nMd=%.1f\nSD=%.1f\nn=%d", mean_val, md_val, sd_val, n_val)
  )

# 3. Build the Ridgeline Plot
p_shape_dist <- ggplot(df_shape, aes(x = shape, y = date)) +
  # Create the overlapping density curves
  geom_density_ridges(fill = "#9eb786", color = "white", scale = 1.8, alpha = 0.9) +
  # Add the statistical annotations to the right side (x = Inf) of each facet
  geom_text(data = df_stats, 
            aes(x = Inf, y = date, label = label), 
            hjust = 1.1, vjust = -0.2, size = 2.5, lineheight = 0.8) +
  # Create columns for each area class with independent x-axes
  facet_wrap(~Area_Class, nrow = 1, scales = "free_x") +
  labs(title = "Temporal Distribution of Shape Index Values",
       subtitle = "for patches across different size classes",
       x = "Shape Index (dimensionless)", y = "Year") +
  theme_classic() +
  theme(
    strip.background = element_blank(),
    strip.text = element_text(face = "bold", size = 11),
    axis.text.y = element_text(vjust = 0), # Aligns year labels to the baseline of the ridges
    panel.spacing = unit(1, "lines")
  )

# Display the plot
p_shape_dist
ggsave("output/shape_ridges.png", width = 16, height = 10, dpi = 300, scale = 0.7)