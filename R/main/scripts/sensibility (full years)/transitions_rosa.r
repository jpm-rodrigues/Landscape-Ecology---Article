# =============================================================================
# Publication Figure: Hidden Destruction & Arboreal Rejuvenation (1985-2025)
# Styled after Rosa et al. (2021), Science Advances 7: eabc4547
# =============================================================================
library(terra)
library(dplyr)
library(tidyr)
library(readr)
library(ggplot2)
library(patchwork)

dir_dynamics <- "data/raw/full_series_dynamics_utm"
dir_output   <- "output/utm"
dir.create(dir_output, recursive = TRUE, showWarnings = FALSE)

years <- 1985:2025

# -----------------------------------------------------------------------------
# 1. Load Annual Dynamics Table (compatible with both CSV schemas in output/utm)
# -----------------------------------------------------------------------------
f_metrics <- file.path(dir_output, "forest_dynamics_metrics_annual.csv")
f_annual  <- file.path(dir_output, "forest_dynamics_annual.csv")

if (file.exists(f_metrics)) {
  df_raw <- read_csv(f_metrics, show_col_types = FALSE) %>%
    mutate(
      Persistent_Loss_km2   = Loss_km2 * (Persistent_Loss_perc / 100),
      Regenerating_Loss_km2 = Loss_km2 * (Regenerating_Loss_perc / 100)
    )
} else if (file.exists(f_annual)) {
  df_raw <- read_csv(f_annual, show_col_types = FALSE) %>%
    filter(End_Year > 1985) %>%
    rename(
      Year                    = End_Year,
      Forest_km2              = Total_Arboreal_km2,
      Rel_Loss_Pers_stock_pc  = Rel_Loss_Persistent_pct,
      Rel_Loss_Regen_stock_pc = Rel_Loss_Regen_pct
    )
} else {
  stop("Neither 'forest_dynamics_metrics_annual.csv' nor 'forest_dynamics_annual.csv' found in output/utm/.")
}

# -----------------------------------------------------------------------------
# 2. Extract Annual Age-Class Areas (1985-2025) from veg_age_<year>.tif
# -----------------------------------------------------------------------------
age_files <- file.path(dir_dynamics, sprintf("veg_age_%d.tif", years))
has_age_rasters <- all(file.exists(age_files))

if (has_age_rasters) {
  message("Extracting annual age-class composition from veg_age_<year>.tif ...")
  
  age_records <- lapply(years, function(y) {
    age_r <- rast(file.path(dir_dynamics, sprintf("veg_age_%d.tif", y)))
    
    # Detect persistent raster filename convention
    f_pers1 <- file.path(dir_dynamics, sprintf("persistent_forest_%d.tif", y))
    f_pers2 <- file.path(dir_dynamics, sprintf("persistent_%d.tif", y))
    pers_r  <- rast(if (file.exists(f_pers1)) f_pers1 else f_pers2)
    
    # Code: 5 = Persistent (since 1985); 1..4 = Regenerating age classes
    class_r <- ifel(
      pers_r == 1L, 5L,
      ifel(age_r >= 1L & age_r <= 5L,  1L,
           ifel(age_r >= 6L & age_r <= 10L, 2L,
                ifel(age_r >= 11L & age_r <= 20L, 3L,
                     ifel(age_r > 20L, 4L, NA_integer_))))
    )
    
    e <- expanse(class_r, unit = "km", byValue = TRUE, transform = FALSE)
    tibble(
      Year     = y,
      Class_ID = as.integer(e$value),
      Area_km2 = as.numeric(e$area)
    )
  })
  
  age_labels <- c(
    "5" = "Persistent (since 1985)",
    "4" = "Regenerating (> 20 yr)",
    "3" = "Regenerating (11–20 yr)",
    "2" = "Regenerating (6–10 yr)",
    "1" = "Regenerating (1–5 yr)"
  )
  
  age_colors <- c(
    "Persistent (since 1985)" = "#005a32",
    "Regenerating (> 20 yr)"  = "#238b45",
    "Regenerating (11–20 yr)" = "#41ab5d",
    "Regenerating (6–10 yr)"  = "#74c476",
    "Regenerating (1–5 yr)"   = "#c7e9c0"
  )
  
  df_panel_a <- bind_rows(age_records) %>%
    filter(!is.na(Class_ID)) %>%
    complete(Year = years, Class_ID = 1:5, fill = list(Area_km2 = 0)) %>%
    mutate(
      Category = factor(age_labels[as.character(Class_ID)], levels = rev(unname(age_labels)))
    )
  
  df_total_line <- df_panel_a %>%
    group_by(Year) %>%
    summarise(Total_km2 = sum(Area_km2), .groups = "drop")
  
} else {
  message("veg_age rasters not found; building 2-class (Persistent vs Regenerating) Panel A from CSV.")
  
  row_1985 <- tibble(
    Year = 1985,
    `Persistent (since 1985)` = df_raw$Persistent_km2[1] + df_raw$Persistent_Loss_km2[1],
    `Regenerating (post-1985)` = 0
  )
  
  age_colors <- c(
    "Persistent (since 1985)"  = "#005a32",
    "Regenerating (post-1985)" = "#74c476"
  )
  
  df_panel_a <- bind_rows(
    row_1985,
    df_raw %>% select(Year, `Persistent (since 1985)` = Persistent_km2, `Regenerating (post-1985)` = Regenerating_km2)
  ) %>%
    pivot_longer(-Year, names_to = "Category", values_to = "Area_km2") %>%
    mutate(Category = factor(Category, levels = rev(names(age_colors))))
  
  df_total_line <- df_panel_a %>%
    group_by(Year) %>%
    summarise(Total_km2 = sum(Area_km2), .groups = "drop")
}

write_csv(df_panel_a, file.path(dir_output, "rosa2021_age_structure_annual.csv"))

# -----------------------------------------------------------------------------
# 3. Panel A: Stacked Area of Persistent & Age-Stratified Regenerating Cover
# -----------------------------------------------------------------------------
p_a <- ggplot(df_panel_a, aes(x = Year, y = Area_km2, fill = Category)) +
  geom_area(alpha = 0.95, color = "white", linewidth = 0.15) +
  geom_line(
    data = df_total_line,
    aes(x = Year, y = Total_km2, linetype = "Total arboreal cover"),
    inherit.aes = FALSE,
    color = "grey15",
    linewidth = 0.7
  ) +
  scale_fill_manual(values = age_colors, name = NULL) +
  scale_linetype_manual(values = c("Total arboreal cover" = "dashed"), name = NULL) +
  scale_x_continuous(breaks = seq(1985, 2025, by = 5), expand = c(0.01, 0.01)) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.06))) +
  labs(
    title = "A. Arboreal Cover Composition and Stand Age Structure (1985–2025)",
    subtitle = "Apparent cover stability conceals progressive replacement of persistent cover by young regenerating stands",
    x = NULL,
    y = expression("Arboreal area (km"^2*")")
  ) +
  theme_classic(base_size = 11) +
  theme(
    plot.title = element_text(face = "bold", size = 12),
    plot.subtitle = element_text(size = 9.5, color = "grey30"),
    legend.position = "right",
    legend.text = element_text(size = 8.5),
    panel.grid.major.y = element_line(color = "grey92", linetype = "dotted")
  )

# -----------------------------------------------------------------------------
# 4. Panel B: Diverging Annual Gain (+) vs. Stratified Loss (-)
# -----------------------------------------------------------------------------
df_panel_b <- df_raw %>%
  transmute(
    Year,
    `Regeneration (Gain)`    = Gain_km2,
    `Persistent Loss`        = -Persistent_Loss_km2,
    `Regenerating Loss`      = -Regenerating_Loss_km2
  ) %>%
  pivot_longer(-Year, names_to = "Transition", values_to = "Area_km2") %>%
  mutate(
    Transition = factor(
      Transition,
      levels = c("Regeneration (Gain)", "Regenerating Loss", "Persistent Loss")
    )
  )

b_colors <- c(
  "Regeneration (Gain)" = "#31a354",
  "Regenerating Loss"   = "#fc9272",
  "Persistent Loss"     = "#a50f15"
)

p_b <- ggplot(df_panel_b, aes(x = Year, y = Area_km2, fill = Transition)) +
  geom_col(width = 0.78, position = "stack") +
  geom_hline(yintercept = 0, color = "grey20", linewidth = 0.5) +
  scale_fill_manual(values = b_colors, name = NULL) +
  scale_x_continuous(breaks = seq(1985, 2025, by = 5), expand = c(0.01, 0.01)) +
  scale_y_continuous(labels = function(x) abs(x)) +
  labs(
    title = "B. Annual Arboreal Gain (+) and Stratified Clearing (−)",
    subtitle = "Loss partitioned into persistent stands (since 1985) vs. secondary regenerating stands",
    x = NULL,
    y = expression("Annual change (km"^2*" yr"^-1*")")
  ) +
  theme_classic(base_size = 11) +
  theme(
    plot.title = element_text(face = "bold", size = 12),
    plot.subtitle = element_text(size = 9.5, color = "grey30"),
    legend.position = "right",
    legend.text = element_text(size = 8.5),
    panel.grid.major.y = element_line(color = "grey92", linetype = "dotted")
  )

# -----------------------------------------------------------------------------
# 5. Panel C: Annual Relative Clearing Rate (% of Available Stock)
# -----------------------------------------------------------------------------
df_panel_c <- df_raw %>%
  filter(Year >= 1987) %>%  # Regenerating stock exists from 1986 onward (cleared from 1987)
  transmute(
    Year,
    `Regenerating stands` = Rel_Loss_Regen_stock_pc,
    `Persistent stands`   = Rel_Loss_Pers_stock_pc
  ) %>%
  pivot_longer(-Year, names_to = "Stand_Type", values_to = "Clearing_Rate_pct") %>%
  filter(!is.na(Clearing_Rate_pct))

medians_c <- df_panel_c %>%
  group_by(Stand_Type) %>%
  summarise(Med_Rate = median(Clearing_Rate_pct, na.rm = TRUE), .groups = "drop")

c_colors <- c(
  "Regenerating stands" = "#d95f02",
  "Persistent stands"   = "#1b7837"
)

p_c <- ggplot(df_panel_c, aes(x = Year, y = Clearing_Rate_pct, color = Stand_Type)) +
  geom_line(linewidth = 0.85, alpha = 0.9) +
  geom_point(size = 1.6) +
  geom_hline(
    data = medians_c,
    aes(yintercept = Med_Rate, color = Stand_Type),
    linetype = "dashed",
    linewidth = 0.6,
    show.legend = FALSE
  ) +
  scale_color_manual(values = c_colors, name = NULL) +
  scale_x_continuous(breaks = seq(1985, 2025, by = 5), limits = c(1985, 2025), expand = c(0.01, 0.01)) +
  scale_y_continuous(expand = expansion(mult = c(0.02, 0.1))) +
  labs(
    title = "C. Annual Clearing Vulnerability by Stand History",
    subtitle = "Annual loss as % of standing stock at t−1 (dashed lines indicate 1987–2025 medians)",
    x = "Year",
    y = expression("Annual clearing rate (% yr"^-1*")")
  ) +
  theme_classic(base_size = 11) +
  theme(
    plot.title = element_text(face = "bold", size = 12),
    plot.subtitle = element_text(size = 9.5, color = "grey30"),
    legend.position = "right",
    legend.text = element_text(size = 8.5),
    panel.grid.major.y = element_line(color = "grey92", linetype = "dotted")
  )

# -----------------------------------------------------------------------------
# 6. Combine and Export Publication-Grade Figure
# -----------------------------------------------------------------------------
fig_rosa <- (p_a / p_b / p_c) +
  plot_layout(heights = c(1.15, 1, 0.95))

print(fig_rosa)
ggsave(
  filename = file.path(dir_output, "fig_rosa2021_rejuvenation_annual.png"),
  plot = fig_rosa,
  width = 11.5,
  height = 10.5,
  dpi = 300
)
message("Saved: output/utm/fig_rosa2021_rejuvenation_annual.png")