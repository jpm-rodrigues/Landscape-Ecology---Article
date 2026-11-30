# =============================================================================
# Annual Loss Destinations by Stand History (Cleaned Faceted Layout)
# =============================================================================
library(dplyr)
library(tidyr)
library(readr)
library(ggplot2)

if (file.exists("scripts/conf/useful_objects.r")) {
  source("scripts/conf/useful_objects.r")
} else {
  id_names <- c(
    "3"  = "Herbaceous vegetation",
    "4"  = "Silviculture",
    "5"  = "Pasture",
    "7"  = "Agriculture",
    "8"  = "Urbanized area",
    "9"  = "Mining",
    "10" = "Water"
  )
  id_colors <- c(
    "3"  = "#7dc975",
    "4"  = "#7a5900",
    "5"  = "#edde8e",
    "7"  = "#C27BA0",
    "8"  = "#d4271e",
    "9"  = "#9c0027",
    "10" = "#2532e4"
  )
}

df_all <- read_csv("output/utm/forest_transitions_all_annual.csv", show_col_types = FALSE)

transition_labels <- c(
  "Lost_Forest_Destination"       = "A. All Arboreal Loss Destinations (1986–2025)",
  "Persistent_Loss_Destination"   = "B. Persistent Arboreal Loss Destinations (since 1985)",
  "Regenerating_Loss_Destination" = "C. Regenerating Arboreal Loss Destinations (post-1985)"
)

# Group minor classes ("8" Urbanized, "9" Mining, "10" Water; move "7" here if desired)
minor_ids <- c("8", "9", "10")
major_ids <- c("5", "4", "3", "7")

group_levels <- c(unname(id_names[major_ids]), "Other")
group_colors <- c(
  setNames(unname(id_colors[major_ids]), unname(id_names[major_ids])),
  "Other" = "#8c8c8c"
)

df_clean <- df_all %>%
  filter(
    Transition_Type %in% names(transition_labels),
    as.character(Class_ID) %in% c(major_ids, minor_ids)
  ) %>%
  mutate(
    Class_ID_chr = as.character(Class_ID),
    Class_Group = if_else(
      Class_ID_chr %in% minor_ids,
      "Other",
      unname(id_names[Class_ID_chr])
    ),
    Transition_Label = factor(
      transition_labels[Transition_Type],
      levels = unname(transition_labels)
    )
  ) %>%
  group_by(Transition_Label, End_Year, Class_Group) %>%
  summarise(Area_km2 = sum(Area_km2, na.rm = TRUE), .groups = "drop") %>%
  complete(
    Transition_Label,
    End_Year = sort(unique(df_all$End_Year)),
    Class_Group = group_levels,
    fill = list(Area_km2 = 0)
  ) %>%
  mutate(Class_Group = factor(Class_Group, levels = group_levels)) %>%
  group_by(Transition_Label, End_Year) %>%
  mutate(
    total_area = sum(Area_km2),
    Percentage = if_else(total_area > 0, 100 * Area_km2 / total_area, 0)
  ) %>%
  select(-total_area) %>%
  ungroup()

# -----------------------------------------------------------------------------
# 1. Primary Plot: Faceted Stacked Bar Chart (No Text Labels, Free Y-Scale)
# -----------------------------------------------------------------------------
p_bar_clean <- ggplot(df_clean, aes(x = End_Year, y = Area_km2, fill = Class_Group)) +
  geom_col(width = 0.78) +
  facet_wrap(~ Transition_Label, ncol = 1, scales = "free_y") +
  scale_x_continuous(
    breaks = seq(1986, 2025, by = 2),
    expand = expansion(add = c(0.6, 0.6))
  ) +
  scale_y_continuous(expand = expansion(mult = c(0.02, 0.08))) +
  scale_fill_manual(values = group_colors, drop = FALSE) +
  labs(
    title = "Annual Arboreal Loss Destinations by Stand History (1986–2025)",
    subtitle = "Land cover classes into which cleared arboreal vegetation was converted (Urbanized, Mining, and Water grouped as Other)",
    x = "Year",
    y = expression("Converted area (km"^2*")"),
    fill = "Destination Class"
  ) +
  theme_classic(base_size = 11) +
  theme(
    strip.background = element_blank(),
    strip.text = element_text(face = "bold", hjust = 0, size = 11),
    panel.spacing = grid::unit(0.9, "lines"),
    legend.position = "bottom",
    legend.title = element_text(face = "bold", size = 10),
    legend.text = element_text(size = 9),
    axis.text.x = element_text(angle = 45, hjust = 1)
  )

print(p_bar_clean)
ggsave(
  filename = "output/utm/forest_loss_destinations_by_history_clean.png",
  plot = p_bar_clean,
  width = 14,
  height = 10,
  dpi = 300
)