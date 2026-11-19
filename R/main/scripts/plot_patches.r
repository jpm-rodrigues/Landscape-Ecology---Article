library(tidyverse)
library(ggplot2)
library(patchwork)

# 1. Extract and Classify Patch-Level Area (lsm_p_area)
df_patch_area <- resultados |>
  filter(metric == "area", class == 1) |> 
  left_join(layer_dates, by = "layer") |>
  select(date, id, area = value) |>
  mutate(
    Area_Class = case_when(
      area < 10 ~ "< 10 ha",
      area >= 10 & area < 50 ~ "10–50 ha",
      area >= 50 & area < 100 ~ "50–100 ha",
      area >= 100 & area < 400 ~ "100–400 ha",
      area >= 400 ~ "> 400 ha"
    ),
    # REVERSED ORDER: "< 10 ha" is now first so it sits at the bottom of the plot 
    # and last in the legend.
    Area_Class = factor(Area_Class, levels = c("< 10 ha", "10–50 ha", "50–100 ha", "100–400 ha", "> 400 ha"))
  )

# 2. Summarize Metrics for the Plots
df_np <- df_patch_area |>
  group_by(date, Area_Class) |>
  summarise(np = n(), .groups = "drop")

df_prop <- df_patch_area |>
  group_by(date, Area_Class) |>
  summarise(class_area = sum(area), .groups = "drop_last") |>
  mutate(proportion = (class_area / sum(class_area)) * 100) |>
  ungroup()

# 3. Define the Color Palette (Matched to the new factor levels order)
cores_classes <- c(
  "< 10 ha" = "#b5d3a5",
  "10–50 ha" = "#9eb786",
  "50–100 ha" = "#7da067",
  "100–400 ha" = "#567f4a",
  "> 400 ha" = "#2e5c31"
)

# 4. Build the Individual Plots
# Plot A: Total Patches
# 4. Build the Individual Plots
# Plot A: Total Patches
p_a <- ggplot(df_np, aes(x = date, y = np, fill = Area_Class)) +
  geom_col() +
  # Conditionally display labels only for the two largest classes
  geom_text(aes(label = ifelse(Area_Class %in% c("10–50 ha", "< 10 ha"), np, "")), 
            position = position_stack(vjust = 0.5), color = "white", size = 3) +
  scale_fill_manual(values = cores_classes) +
  labs(title = "a", x = "Ano", y = "Total de manchas (np)\n por Classe de Área") +
  theme_classic() +
  theme(legend.position = "none")

# Plot B: Zoomed-in Patches
p_b <- ggplot(df_np, aes(x = date, y = np, fill = Area_Class)) +
  geom_col() +
  geom_text(aes(label = np), position = position_stack(vjust = 0.5), color = "white", size = 3) +
  scale_fill_manual(values = cores_classes) +
  coord_cartesian(ylim = c(0, 100)) + 
  labs(title = "b", x = "Ano", y = "Total de manchas \n por Classe de Área (%)") +
  theme_classic() +
  theme(legend.position = "none")

# Plot C: Forest Area Proportion
p_c <- ggplot(df_prop, aes(x = date, y = proportion, fill = Area_Class)) +
  geom_col() +
  geom_text(aes(label = paste0(round(proportion, 1), "%")), position = position_stack(vjust = 0.5), color = "white", size = 3) +
  scale_fill_manual(values = cores_classes) +
  labs(title = "c", x = "Ano", y = "Proporção da área de floresta (%)", fill = "Classe de Área") +
  theme_classic() +
  theme(legend.position = "bottom") + 
  # Use guides() to reverse the legend display without changing the plot stacking order
  guides(fill = guide_legend(reverse = TRUE))

# 5. Assemble the Layout using Patchwork
design <- "
AABB
CCCC
CCCC
"
final_plot <- p_a + p_b + p_c + plot_layout(design = design)

# Display the combined plot
final_plot
ggsave("patches.png", width = 16, height = 10, dpi = 300, scale = 0.8)

