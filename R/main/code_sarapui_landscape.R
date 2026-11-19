# Options and libraries ----

options(scipen = 999) #avoid scientific notation *optional
library(tidyverse)
library(ggplot2)
library(scales)
library(dplyr)
library(ggridges)
library(data.table)
library(stringr)
library(shadowtext)
library(patchwork)
library(classInt)
library(terra)

# LULC Analysis ----

# importing the fragstats results

serie_patch_data <- fread("results_batch.patch")
serie_class_data <- fread("results_batch.class")
serie_landscape_data <- fread("results_batch.land")

head(serie_patch_data)
View(serie_class_data)
View(serie_landscape_data)

# Using str_extract to extract the year

patch_series = data.frame("Ano"=c(str_extract(serie_patch_data$LID, "\\d{4}")),
                          "LULC"=c(serie_patch_data$TYPE),
                          "Area"=c(serie_patch_data$AREA),
                          "Shape"=c(serie_patch_data$SHAPE),
                          "ENN"=c(serie_patch_data$ENN))

class_series = data.frame(Ano = str_extract(serie_class_data$LID, "\\d{4}"),
                          LULC = as.factor(serie_class_data$TYPE),
                          Land_Proportion = round(serie_class_data$PLAND,2),
                          NP = as.numeric(serie_class_data$NP)) # new data.frame with LULC data

# Useful objects
class_names <- c("agriculture_annual" = "Agriculture (Annual)",
                 "pasture" = "Pasture",
                 "urban" = "Urban Areas",
                 "forest" = "Forest",
                 "wetland" = "Wetlands",
                 "agriculture_perennial" = "Agriculture (Perennial)",
                 "silviculture" = "Silviculture",
                 "mining" = "Mining",
                 "water" = "Surface Water")

class_colors <- c("agriculture_annual" = "#E8BEFF",
                  "pasture" = "#E6E600",
                  "urban" = "#343434",
                  "forest" = "#5C8944",
                  "wetland" = "#45C2A5",
                  "agriculture_perennial" = "#FFBEE8",
                  "silviculture" = "#897044",
                  "mining" = "#FFAA00",
                  "water" = "#0000FF")

# Bar plot

class_series$Ano <- factor(class_series$Ano, levels = c(1986, 1991, 1996, 2001, 2006, 2011, 2016, 2021)) # Ordenar os anos para garantir que estejam em ordem crescente
area_total <- 1549.75 # to use in y labels (Km²)

Figure_2 = ggplot(class_series, aes(x = factor(Ano),
                                    y = Land_Proportion,
                                    fill = LULC)) +
  geom_bar(stat = "identity") +
  scale_y_continuous(
    name = "Landscape Proportion (%)",
    breaks = seq(0, 100, 25),
    labels = function(x) {
      paste0(
        x, "%\n(",
        round(x * area_total / 100),
        " km²)")}) +
  labs(x = "Target Year", fill = "LULC Class") +
  theme_classic(base_size = 15) +
  geom_shadowtext(
    aes(label = ifelse(Land_Proportion > 1.0,
                       round(Land_Proportion, 2), "")),
    position = position_stack(vjust = 0.5),
    color = "black",
    bg.color = "white",
    bg.r = 0.22
  ) +
  ggtitle(NULL,
          subtitle = "Inside-bar values expressed in % (< 1%)") +
  theme(
    axis.title = element_text(size = 12),
    axis.text = element_text(size = 10),
    axis.text.y = element_text(hjust = 0.5),
    legend.title = element_text(size = 10),
    legend.text = element_text(size = 10),
    plot.subtitle = element_text(size = 8),
    legend.position = "bottom"
  ) +
  scale_fill_manual(values = class_colors,
                    labels = class_names) +
  scale_x_discrete(drop = FALSE)

ggsave(
  filename = "Figure_2.jpeg",
  plot = Figure_2,
  device = "jpeg",            # image format
  width = 22,                # Largura (em cm)
  height = 24,               # Altura (em cm)
  units = "cm",              # Units
  dpi = 600                  # Resolution DPI
)

# Forest Cover Dynamics ----
# creating a data.frame to summarize forest cover events (loss, gain, stability) by target year

forest_cvr_srp =  data.frame('Year'=c(1986,1991,1996,2001,2006,2011,2016,2021),
                             'forest_total'=c(353425,342194,345615,343090,343172,354617,381298,407670),
                             'forest_loss'=c(0,36225,21784,21102,17359,12831,12179,41393),
                             'forest_stable'=c(353425,317200,320410,324513,325731,330341,342438,339850),
                             'forest_gain'=c(0,24994,25205,18577,17441,24276,38860,67775)) # units = pixels (30x30m)

# values extracted from forest cover binary rasters
forest_cvr_srp$forest_total_m2 = round(forest_cvr_srp$forest_total*900,2) # m²
forest_cvr_srp$forest_total_ha = round(forest_cvr_srp$forest_total_m2/10000,2) # ha
forest_cvr_srp$forest_total_km2 = round(forest_cvr_srp$forest_total_m2/1000000,2) # Km²

forest_cvr_srp$forest_loss_m2 = round(forest_cvr_srp$forest_loss*900,2)
forest_cvr_srp$forest_loss_ha = round(forest_cvr_srp$forest_loss_m2/10000,2)
forest_cvr_srp$forest_loss_km2 = round(forest_cvr_srp$forest_loss_m2/1000000,2)
forest_cvr_srp$forest_loss_km2.neg = round(forest_cvr_srp$forest_loss_km2*(-1),2) # using -1 to represent forest loss

forest_cvr_srp$forest_stable_m2 = round(forest_cvr_srp$forest_stable*900,2)
forest_cvr_srp$forest_stable_ha = round(forest_cvr_srp$forest_stable_m2/10000,2)
forest_cvr_srp$forest_stable_km2 = round(forest_cvr_srp$forest_stable_m2/1000000,2)

forest_cvr_srp$forest_gain_m2 = round(forest_cvr_srp$forest_gain*900,2)
forest_cvr_srp$forest_gain_ha = round(forest_cvr_srp$forest_gain_m2/10000,2)
forest_cvr_srp$forest_gain_km2 = round(forest_cvr_srp$forest_gain_m2/1000000,2)

forest_cvr_srp$forest_stb_perc = round((forest_cvr_srp$forest_stable/forest_cvr_srp$forest_total)*100,2)
forest_cvr_srp$forest_gain_perc = round((forest_cvr_srp$forest_gain/forest_cvr_srp$forest_total)*100,2)
forest_cvr_srp$forest_loss_perc = round((forest_cvr_srp$forest_loss/forest_cvr_srp$forest_total)*100,2)

forest_cvr_srp_trs <- reshape(forest_cvr_srp,
                              varying = list(c("forest_loss_km2.neg", "forest_gain_km2", "forest_stable_km2")),
                              v.names = "Area (Km²)",
                              timevar = "Event",
                              times = c("Forest Loss", "Forest Gain", "Stable"),
                              direction = "long") # changing data format to use in ggplot2

forest_cvr_srp_trs <- forest_cvr_srp_trs[, c("Year", "Area (Km²)", "Event")] # adjusting rows names
head(forest_cvr_srp_trs)
forest_cvr_srp_trs$Event <- factor(forest_cvr_srp_trs$Event, levels = c("Stable", "Forest Gain", "Forest Loss"))

# Forest Events (loss, gain, stable)

Figure3_a = ggplot(forest_cvr_srp_trs, aes(x=`Year`, y=`Area (Km²)`, fill=`Event`, label=`Area (Km²)`)) +
  geom_bar(stat="identity") +
  scale_fill_manual(values = c("Forest Gain" = "#B4C491", "Stable" = "#31572C", "Forest Loss" = "#AA2B1D")) +
  theme_classic() +
  scale_x_continuous(breaks = forest_cvr_srp_trs$`Year`, labels = forest_cvr_srp_trs$`Year`) +
  scale_y_continuous(breaks = seq(-50, 350, by = 50)) +
  geom_shadowtext(
    aes(label = ifelse(`Area (Km²)` == 0, NA, `Area (Km²)`)), position=position_stack(vjust=0.5),
    color = "black",
    bg.color = "white",
    bg.r = 0.22
  )  +
  ggtitle("Forest Cover Dynamics in the Sarapuí River Basin between 1986 and 2021", subtitle = "Inside-bar values expressed in Km²") +
  theme(
    axis.title = element_text(size = 12),
    axis.text = element_text(size = 10),
    axis.text.y = element_text(hjust = 0.5),
    legend.title = element_text(size = 12),
    legend.text = element_text(size = 10),
    plot.title = element_text(size = 12),
    plot.subtitle = element_text(size = 10),
    legend.position = "bottom"
  )

# Forest Loss Analysis

loss_analysis_srp = data.frame("Year"=c(1991,1991,1996,1996,2001,2001,2006,2006,2011,2011,2016,2016,2021,2021),
                               "valor"=c(36225,0,17079,4705,12711,8391,10309,7050,7095,5736,5846,6333,21911,19482),
                               "Forest Loss Category"=c("Persistent Forest","Regenerating Forest","Persistent Forest","Regenerating Forest",
                                                        "Persistent Forest","Regenerating Forest","Persistent Forest","Regenerating Forest",
                                                        "Persistent Forest","Regenerating Forest","Persistent Forest","Regenerating Forest",
                                                        "Persistent Forest","Regenerating Forest"))

loss_analysis_srp = edit(loss_analysis_srp) # change collum name, (replace '.' by ' ')
loss_analysis_srp$"Area (m²)" = round(loss_analysis_srp$valor*900,2)
loss_analysis_srp$"Area (Km²)" = round(loss_analysis_srp$`Area (m²)`/1000000,2)

loss_analysis_srp$"Area (%)" = c(100,0,
                                 round((17079/21784)*100,2),round((4705/21784)*100,2),
                                 round((12711/21102)*100,2),round((8391/21102)*100,2),
                                 round((10309/17359)*100,2),round((7050/17359)*100,2),
                                 round((7095/12831)*100,2),round((5736/12831)*100,2),
                                 round((5846/12179)*100,2),round((6333/12179)*100,2),
                                 round((21911/41393)*100,2),round((19482/41393)*100,2))

Figure3_b = ggplot(loss_analysis_srp, aes(x=`Year`, y=`Area (Km²)`,fill=`Forest Loss Category`,label=`Area (%)`)) +
  geom_bar(stat="identity") +
  scale_fill_brewer(palette="Paired") +
  scale_fill_manual(values = c("#31572C","#B4C491")) +
  theme_classic() +
  scale_x_continuous(breaks = loss_analysis_srp$`Year`, labels = loss_analysis_srp$`Year`) +
  geom_shadowtext(aes(label = ifelse(`Area (%)` == 0, NA, `Area (%)`)), position=position_stack(vjust=0.5),
                  color = "black",
                  bg.color = "white",
                  bg.r = 0.22) +
  ggtitle("Deforestation Dynamics", subtitle = "Inside-bars values expressed in %") +
  theme(
    axis.title = element_text(size = 12),
    axis.text = element_text(size = 10),
    axis.text.y = element_text(hjust = 0.5),
    legend.title = element_text(size = 12),
    legend.text = element_text(size = 10),
    plot.title = element_text(size = 12),
    plot.subtitle = element_text(size = 10),
    legend.position = "bottom"
  ) +
  scale_y_continuous(breaks = seq(0, 50, by = 5))

# Forest cover category (persistent x regenerating) proportions

veg_tipo_srp = data.frame("Year"= c(1991,1991,1996,1996,2001,2001,2006,
                                    2006,2011,2011,2016,2016,2021,2021),
                          "Area" = c(317200,24994,300121,(345615-300121),
                                     290300,(343090-290300),283518,(343172-283518),
                                     280369,(354617-280369),278937,(381298-278937),
                                     263737,(407670-263737)),
                          "Forest Category" = c("Persistent Forest","Regenerating Forest","Persistent Forest","Regenerating Forest",
                                                "Persistent Forest","Regenerating Forest","Persistent Forest","Regenerating Forest",
                                                "Persistent Forest","Regenerating Forest","Persistent Forest","Regenerating Forest",
                                                "Persistent Forest","Regenerating Forest"))

veg_tipo_srp=edit(veg_tipo_srp)  # change collum name, (replace '.' by ' ')

veg_tipo_srp$"Area (m²)" = round(veg_tipo_srp$`Area`*900,2)
veg_tipo_srp$"Area (Km²)" = round(veg_tipo_srp$`Area (m²)`/1000000,2)

veg_tipo_srp$"Area (%)" = c(round((317200/(342194))*100,2),
                            round((24994/(342194))*100,2),
                            round((300121/345615)*100,2),
                            round((45494/345615)*100,2),
                            round((290300/343090)*100,2),
                            round((52790/343090)*100,2),
                            round((283518/343172)*100,2),
                            round((59654/343172)*100,2),
                            round((280369/354617)*100,2),
                            round((74248/354617)*100,2),
                            round((278937/381298)*100,2),
                            round((102361/381298)*100,2),
                            round((263737/407670)*100,2),
                            round((143933/407670)*100,2))

Figure3_c = ggplot(veg_tipo_srp, aes(x=`Year`, y=`Area (Km²)`,fill=`Forest Category`,label=`Area (%)`)) +
  geom_bar(stat="identity") +
  scale_fill_brewer(palette="Paired")+
  scale_fill_manual(values = c("#31572C","#B4C491"))+
  theme_classic()+
  scale_x_continuous(breaks = veg_tipo_srp$`Year`, labels = veg_tipo_srp$`Year`) +
  geom_shadowtext(position=position_stack(vjust=0.5),
                  color = "black",
                  bg.color = "white",
                  bg.r = 0.22)+
  ggtitle("Persistent vs Regenerating Forest Proportion", subtitle = "Inside-bars values expressed in %")+
  theme(
    axis.title = element_text(size = 12),
    axis.text = element_text(size = 10),
    axis.text.y = element_text(hjust = 0.5),
    legend.title = element_text(size = 12),
    legend.text = element_text(size = 10),
    plot.title = element_text(size = 12),
    plot.subtitle = element_text(size = 10),
    legend.position = "bottom"
  ) +
  scale_y_continuous(breaks = seq(0, 450, by = 50))

# Merging graphics with patchwork package

Figure_3 = Figure3_a + (Figure3_b / Figure3_c)

ggsave(
  filename = "Figure_3a.jpeg", # Nome do arquivo
  plot = Figure_3,          # Objeto do gráfico
  device = "jpeg",            # Formato do arquivo
  width = 35,                # Largura (em cm, para folha A4)
  height = 20,               # Altura (em cm, para formato quadrado)
  units = "cm",              # Unidade das dimensões
  dpi = 300                  # Resolução em DPI
)

# Patch Analysis ----

head(patch_series)

forest_data_series <- patch_series %>% filter(LULC == "forest")
head(forest_data_series)

forest_data_series$`Area Class` <- cut(
  forest_data_series$Area,
  breaks = c(-Inf, 10, 50, 100, 400, Inf),
  labels = c("< 10 ha",
             "10–50 ha",
             "50–100 ha",
             "100–400 ha",
             "> 400 ha"),
  right = FALSE) # Using the São Paulo state forest patches classes

# shape index plot (Supplementary Material - Figure S1)

stats_shape <- forest_data_series %>%
  group_by(Ano, `Area Class`) %>%
  summarise(
    mean = mean(Shape, na.rm = TRUE),
    median = median(Shape, na.rm = TRUE),
    sd = sd(Shape, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  ) # Calculating the descriptive statistics

max_shape <- max(forest_data_series$Shape, na.rm = TRUE) # plot limits

stats_shape <- stats_shape %>%
  mutate(x_pos = max_shape) # plot limits

forest_data_series <- forest_data_series %>%
  mutate(
    Shape_plot = case_when(
      `Area Class` == "< 10 ha" ~ pmin(Shape, 10),
      `Area Class` == "10–50 ha" ~ pmin(Shape, 10),
      `Area Class` == "50–100 ha" ~ pmin(Shape, 15),
      `Area Class` == "100–400 ha" ~ pmin(Shape, 15),
      `Area Class` == "> 400 ha" ~ pmin(Shape, 25),
      TRUE ~ Shape ))

stats_shape <- forest_data_series %>%
  group_by(Ano, `Area Class`) %>%
  summarise(
    mean = mean(Shape, na.rm = TRUE),
    median = median(Shape, na.rm = TRUE),
    sd = sd(Shape, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  ) %>%
  mutate(
    x_pos = case_when(
      `Area Class` == "< 10 ha" ~ 8,
      `Area Class` == "10–50 ha" ~ 8,
      `Area Class` == "50–100 ha" ~ 15,
      `Area Class` == "100–400 ha" ~ 15,
      `Area Class` == "> 400 ha" ~ 25
    )
  )

Figure_S1 = ggplot(forest_data_series,
                   aes(x = Shape_plot,
                       y = Ano,
                       fill = after_stat(x))) +
  geom_density_ridges_gradient(
    scale = 1.1,
    rel_min_height = 0.01,
    color = "white",
    alpha = 0.9
  ) +
  facet_wrap(~ `Area Class`,
             ncol = 5,
             scales = "free_x") +
  scale_fill_gradient(
    low = "#B4C491",
    high = "#31572C",
    guide = "none"
  ) +
  geom_text(
    data = stats_shape,
    aes(x = x_pos * 0.98,
        y = Ano,
        label = paste0(
          "μ=", round(mean,1),
          "\nMd=", round(median,1),
          "\nSD=", round(sd,1),
          "\nn=", n
        )),
    inherit.aes = FALSE,
    hjust = 1,
    vjust = -0.2,
    size = 3
  ) +
  labs(
    x = "Shape Index (adm.)",
    y = "Year"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "none",
    axis.title = element_text(size = 12),
    axis.text = element_text(size = 10),
    strip.text = element_text(size = 12, face = "bold"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor.x = element_blank(),
    panel.grid.minor = element_blank()
  )

ggsave(
  filename = "Figure_S1.jpeg",
  plot = Figure_S1,
  device = "jpeg",
  width = 35,
  height = 20,
  units = "cm",
  dpi = 300
)

# ENN Plot (Supplementary Material - Figure S2)

forest_data_series <- forest_data_series %>%
  mutate(ENN_plot = case_when(
    `Area Class` == "< 10 ha" & ENN > 1000 ~ 1000,
    `Area Class` == "10–50 ha" & ENN > 600 ~ 600,
    TRUE ~ ENN
  ))

stats_df <- forest_data_series %>%
  group_by(Ano, `Area Class`) %>%
  summarise(
    mean = mean(ENN, na.rm = TRUE),
    median = median(ENN, na.rm = TRUE),
    sd = sd(ENN, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )

stats_df <- stats_df %>%
  mutate(x_pos = case_when(
    `Area Class` == "< 10 ha" ~ 1000,
    `Area Class` == "10–50 ha" ~ 600,
    `Area Class` == "50–100 ha" ~ 200,
    `Area Class` == "100–400 ha" ~ 150,
    `Area Class` == "> 400 ha" ~ 125,
    TRUE ~ max(forest_data_series$ENN, na.rm = TRUE)
  ))

Figure_S2 = ggplot(forest_data_series,
                   aes(x = ENN_plot,
                       y = Ano,
                       fill = after_stat(x))) +
  geom_density_ridges_gradient(
    scale = 1.1,
    rel_min_height = 0.01,
    color = "white",
    alpha = 0.9
  ) +
  facet_wrap(~ `Area Class`,
             ncol = 5,
             scales = "free_x") +
  scale_fill_gradient(
    low = "#B4C491",
    high = "#31572C",
    guide = "none"   # remove legenda
  ) +
  geom_text(
    data = stats_df,
    aes(x = x_pos * 0.98,
        y = Ano,
        label = paste0(
          "μ=", round(mean,1),
          "\nMd=", round(median,1),
          "\nSD=", round(sd,1),
          "\nn=", n
        )),
    inherit.aes = FALSE,
    hjust = 1,
    vjust = -0.2,
    size = 3
  ) +
  labs(
    x = "Euclidean Nearest Neighbor Distance (m)",
    y = "Year"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "none",
    axis.title = element_text(size = 12),
    axis.text = element_text(size = 10),
    strip.text = element_text(size = 12, face = "bold"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor.x = element_blank(),
    panel.grid.minor = element_blank()
  )

ggsave(
  filename = "Figure_S2.jpeg",
  plot = Figure_S2,
  device = "jpeg",
  width = 35,
  height = 20,
  units = "cm",
  dpi = 300
)

patch_desc_stats <- forest_data_series %>%
  group_by(`Area Class`) %>%
  summarise(
    mean_area = mean(Area),
    median_area = median(Area),
    sd_area = sd(Area),
    mean_shape = mean(Shape),
    median_shape = median(Shape),
    sd_shape = sd(Shape),
    min_shape = min(Shape),
    max_shape = max(Shape),
    mean_enn = mean(ENN),
    median_enn = median(ENN),
    sd_enn = sd(ENN),
    min_enn = min(ENN),
    max_enn = max(ENN)) # Descriptive statistics table *optional

View(patch_desc_stats)

# Patches proportion

head(forest_data_series)

green_palette <- colorRampPalette(c("#B4C491", "#31572C"))(5)

patch_count <- forest_data_series %>%
  group_by(Ano, `Area Class`) %>%
  summarise(n_patches = n(), .groups = "drop")

area_prop <- forest_data_series %>%
  group_by(Ano, `Area Class`) %>%
  summarise(total_area = sum(Area), .groups = "drop") %>%
  group_by(Ano) %>%
  mutate(prop_area = total_area / sum(total_area) * 100) %>%
  ungroup()

forest_data_series$`Area Class` <- factor(
  forest_data_series$`Area Class`,
  levels = c("< 10 ha",
             "10–50 ha",
             "50–100 ha",
             "100–400 ha",
             "> 400 ha")
)

patch_count$`Area Class` <- factor(
  patch_count$`Area Class`,
  levels = c("< 10 ha",
             "10–50 ha",
             "50–100 ha",
             "100–400 ha",
             "> 400 ha"))

# GRÁFICO PRINCIPAL

Figure4_a <- ggplot(patch_count,
                    aes(x = factor(Ano),
                        y = n_patches,
                        fill = `Area Class`)) +

  geom_bar(stat = "identity") +

  # Shadowtext para <10 e 10–50
  geom_shadowtext(
    data = subset(patch_count,
                  `Area Class` %in% c("< 10 ha", "10–50 ha")),
    aes(label = n_patches),
    position = position_stack(vjust = 0.65),
    color = "black",
    bg.color = "white",
    bg.r = 0.22,
    size = 3,
    inherit.aes = TRUE
  ) +
  scale_fill_manual(values = green_palette) +

  labs(
    x = "Year",
    y = "Total Patches per Class Area (np)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    legend.position = "none",
    panel.grid.minor = element_blank()
  )

# GRÁFICO ZOOM (até 120)

Figure4_b <- ggplot(patch_count,
                    aes(x = factor(Ano),
                        y = n_patches,
                        fill = `Area Class`)) +
  geom_bar(stat = "identity") +
  geom_shadowtext(
    data = subset(patch_count,
                  `Area Class` %in% c("50–100 ha",
                                      "100–400 ha",
                                      "> 400 ha")),
    aes(label = n_patches),
    position = position_stack(vjust = 0.5),
    color = "black",
    bg.color = "white",
    bg.r = 0.22,
    size = 3,
    inherit.aes = TRUE
  ) +   # Shadowtext apenas para classes > 10–50
  scale_fill_manual(values = green_palette) +
  coord_cartesian(ylim = c(0, 120)) +
  labs(
    x = NULL,
    y = NULL
  ) +
  theme_minimal(base_size = 12) +
  theme(
    legend.position = "none",
    axis.title = element_blank(),
    panel.grid.minor = element_blank(),
    axis.text.x = element_text(
      angle = 45,
      hjust = 1,
      vjust = 0.5))

# COMBINAR

Figure4_c <- Figure4_a + Figure4_b +
  plot_layout(widths = c(2, 1))

Figure4_c

# PROPORÇÃO

Figure4_d <- ggplot(area_prop,
                    aes(x = factor(Ano),
                        y = prop_area,
                        fill = `Area Class`)) +

  geom_bar(stat = "identity") +

  geom_shadowtext(
    aes(label = ifelse(prop_area == 0,
                       NA,
                       paste0(round(prop_area, 1), "%"))),
    position = position_stack(vjust = 0.5),
    color = "black",
    bg.color = "white",
    bg.r = 0.22,
    size = 3
  ) +

  scale_fill_manual(values = green_palette) +

  labs(
    x = "Year",
    y = "Forest Area Proportion (%)"
  ) +

  theme_minimal(base_size = 13) +
  theme(
    legend.position = "bottom",
    axis.title = element_text(size = 12),
    axis.text = element_text(size = 10),
    panel.grid.minor = element_blank()
  )

Figure4_d

Figure_4 = Figure4_c / Figure4_d

Figure_4

ggsave(
  filename = "Figure_4.jpeg",
  plot = Figure_4,
  device = "jpeg",
  width = 22,
  height = 20,
  units = "cm",
  dpi = 300
)


# Sensitivity Analysis ----
# Nodes ----
# Importing data (Graphab output .txt)

nodes <- read_delim(
  "nodes_pc.txt",
  delim = ";",
  show_col_types = FALSE)

pc_total <- nodes %>%
  select(starts_with("d_PC_d")) # new object -> only PC total for each distance

head(pc_total)

quantile(pc_total$d_PC_d500_p0.5_Graph_500, 0.99, na.rm = TRUE)

pc_total_long <- pc_total %>%
  pivot_longer(
    cols = everything(),
    names_to = "distance",
    values_to = "PC")

pc_total_long

quantile(pc_total_long$PC, 0.99, na.rm = TRUE)

# Pc total natural breaks to top1% values:

q99 <- quantile(pc_total_long$PC, 0.99, na.rm = TRUE)

pc_top1 <- pc_total_long %>%
  filter(PC >= q99)

library(classInt)

jenks_top1 <- classIntervals(
  pc_top1$PC,
  n = 4,
  style = "jenks"
)

break_values <- jenks_top1$brks

break_values

# Pc total natural breaks to top1% values (per distance):

q99_50 <- quantile(pc_total$d_PC_d50_p0.5_Graph_50, 0.99, na.rm = TRUE)

q99_50

pc_top1_50 <- pc_total %>%
  filter(d_PC_d50_p0.5_Graph_50 >= q99)

jenks_top1_50 <- classIntervals(
  pc_top1_50$d_PC_d50_p0.5_Graph_50,
  n = 5,
  style = "jenks"
)

break_values_50 <- jenks_top1_50$brks

break_values_50

# PC total analysis
# (log transformation, descriptive statistics and data visualization)

# Log tansformation

c <- pc_total %>%
  unlist() %>%
  .[. > 0] %>%
  min() / 2 # (minimum positive value in pc_total / 2) -> constant (c) to use in log transformation

pc_total_log <- pc_total %>% mutate(
  across(everything(),
         ~ log10(.x + c))) # log transformation (log10 + c)

pc_total_log_pos <- pc_total_log %>%
  mutate(across(
    everything(),
    ~ .x - min(.x, na.rm = TRUE))) # linearly shift on log-transformed values
#       (avoiding negative values)

# put the data on long formate (for ggplot2 usage)

pc_long_log <- pc_total_log_pos %>%
  pivot_longer(
    cols = everything(),
    names_to = "distance",
    values_to = "PC")

pc_long_log <- pc_long_log %>%
  mutate(
    distance = case_when(str_detect(distance, "d50_")  ~ "50 m",
                         str_detect(distance, "d100") ~ "100 m",
                         str_detect(distance, "d200") ~ "200 m",
                         str_detect(distance, "d300") ~ "300 m",
                         str_detect(distance, "d400") ~ "400 m",
                         str_detect(distance, "d500_") ~ "500 m",
                         TRUE ~ distance)) # creating a variable to the focal dist.

pc_long_log$distance <- factor(pc_long$distance,
                               levels = c("50 m", "100 m", "200 m", "300 m", "400 m", "500 m"))
# levels to use in ggplot2

# Graphic generation
# Descriptive Statistics

stats_pc <- pc_long_log %>%
  group_by(distance) %>%
  summarise(
    mean   = mean(PC, na.rm = TRUE),
    median = median(PC, na.rm = TRUE),
    sd     = sd(PC, na.rm = TRUE),
    .groups = "drop"
  )

# Plot
Figure_S3a <- ggplot(pc_long_log,
                     aes(x = PC,
                         y = distance,
                         fill = after_stat(x))) +

  geom_density_ridges_gradient(
    scale = 2.5,
    rel_min_height = 0.01,
    linewidth = 0.3,
    color = "black"
  ) +

  scale_fill_gradient(
    low = "#B4C491",
    high = "#31572C",
    guide = "none"
  ) +

  coord_cartesian(xlim = c(0, 6.5)) +

  theme_minimal() +
  theme(
    panel.grid = element_blank(),
    plot.margin = margin(5, 10, 5, 5)
  ) +

  labs(
    x = "Nodes' Total PC (Log10 + c)",
    y = "Dispersion distances (m)"
  )

Figure_S3 <- Figure_S3a / Figure_S3b +
  plot_layout(heights = c(3, 1))

Figure_S3

ggsave(
  filename = "Figure_S3.jpeg", # Nome do arquivo
  plot = Figure_S3,          # Objeto do gráfico
  device = "jpeg",            # Formato do arquivo
  width = 22,                # Largura (em cm, para folha A4)
  height = 16,               # Altura (em cm, para formato quadrado)
  units = "cm",              # Unidade das dimensões
  dpi = 300                  # Resolução em DPI
)
# Decomposed PC (Intra, Flux and Conn) - Nodes ----
# Análise das componentes da PC para os Nós (inter, flux e conn)

pc_parts <- nodes %>%
  select(contains("PCIntra"),
         contains("PCFlux"),
         contains("PCCon"))

View(pc_parts)

# Encontrar o menor valor positivo no dataframe
d <- pc_parts %>%
  unlist() %>%
  .[. > 0] %>%
  min() / 2

# Aplicar transformação log10(x + c)
pc_parts_log <- pc_parts %>%
  mutate(across(
    everything(),
    ~ log10(.x + d)
  ))

# Deslocamento da escala negativa para uma escala positiva

pc_parts_log_pos <- pc_parts_log %>%
  mutate(across(
    everything(),
    ~ .x - min(.x, na.rm = TRUE)
  ))

head(pc_parts_log_pos)

# Conversão para o formato longo

pc_long2 <- pc_parts_log_pos %>%
  pivot_longer(
    cols = everything(),
    names_to = "colname",
    values_to = "PC"
  )

View(pc_long2)

# Extração das frações da PC e Distâncias

pc_long2 <- pc_long2 %>%
  mutate(
    component = case_when(
      str_detect(colname, "PCIntra") ~ "Intra",
      str_detect(colname, "PCFlux")  ~ "Flux",
      str_detect(colname, "PCCon")   ~ "Conn"
    ),
    distance = case_when(
      str_detect(colname, "_d50_")  ~ "50 m",
      str_detect(colname, "_d100_") ~ "100 m",
      str_detect(colname, "_d200_") ~ "200 m",
      str_detect(colname, "_d300_") ~ "300 m",
      str_detect(colname, "_d400_") ~ "400 m",
      str_detect(colname, "_d500_") ~ "500 m"
    )
  )

# Ordenar fatores (para geração dos gráficos)

pc_long2$distance  <- factor(
  pc_long2$distance,
  levels = c("50 m", "100 m", "200 m", "300 m", "400 m", "500 m")
)

pc_long2$component <- factor(
  pc_long2$component,
  levels = c("Intra", "Flux", "Conn")
)

# Graficos

head(pc_parts_plot)

Figure_S4a <- ggplot(pc_parts_plot,
                     aes(x = PC,
                         y = distance,
                         fill = after_stat(x))) +

  geom_density_ridges_gradient(
    scale = 2.5,
    rel_min_height = 0.01,
    linewidth = 0.3,
    color = "black"
  ) +

  scale_fill_gradient(
    low = "#B4C491",
    high = "#31572C",
    guide = "none"
  ) +

  facet_wrap(~ component, ncol = 3, scales = "free_x") +

  theme_minimal() +
  theme(
    panel.grid = element_blank(),
    plot.margin = margin(10, 10, 5, 10)
  ) +

  labs(
    x = "Nodes' PC Fractions (Log10 + c)",
    y = "Dispersion distances (m)"
  )

stats_parts <- stats_parts %>%
  group_by(component) %>%
  mutate(
    row = rep(1:2, each = 3),
    col = rep(1:3, times = 2)
  ) %>%
  ungroup()

Figure_s4b <- ggplot(stats_parts,
                     aes(x = col, y = -row)) +

  geom_text(
    aes(label = paste0(
      distance,
      "\nμ = ", round(mean,2),
      "\nMd = ", round(median,2),
      "\nSD = ", round(sd,2)
    )),
    size = 3.5
  ) +

  facet_wrap(~ component, ncol = 3) +

  scale_x_continuous(limits = c(0.5, 3.5)) +
  scale_y_continuous(limits = c(-2.5, -0.5)) +

  theme_void() +
  theme(
    strip.text = element_text(size = 11, face = "bold"),
    plot.margin = margin(5, 10, 10, 10)
  )

Figure_S4 <- Figure_S4a /
  Figure_s4b +
  plot_layout(heights = c(3, 1.2))

Figure_S4

ggsave(
  filename = "Figure_S4.jpeg", # Nome do arquivo
  plot = Figure_S4,          # Objeto do gráfico
  device = "jpeg",            # Formato do arquivo
  width = 22,                # Largura (em cm, para folha A4)
  height = 20,               # Altura (em cm, para formato quadrado)
  units = "cm",              # Unidade das dimensões
  dpi = 300                  # Resolução em DPI
)

# Links ----
# LINKS – TOTAL PC (Log10 + c) – apenas valores > 0
# 1. Ler arquivos

link50  <- read_delim("links_50m.txt",  delim = ";", show_col_types = FALSE)
link100 <- read_delim("links_100m.txt", delim = ";", show_col_types = FALSE)
link200 <- read_delim("links_200m.txt", delim = ";", show_col_types = FALSE)
link300 <- read_delim("links_300m.txt", delim = ";", show_col_types = FALSE)
link400 <- read_delim("links_400m.txt", delim = ";", show_col_types = FALSE)
link500 <- read_delim("links_500m.txt", delim = ";", show_col_types = FALSE)

# 2. Extrair PC total

pc_links <- bind_rows(
  link50  %>% transmute(PC = `d_PC_d50_p0.5_Graph_50`,  distance = "50 m"),
  link100 %>% transmute(PC = `d_PC_d100_p0.5_Graph_100`, distance = "100 m"),
  link200 %>% transmute(PC = `d_PC_d200_p0.5_Graph_200`, distance = "200 m"),
  link300 %>% transmute(PC = `d_PC_d300_p0.5_Graph_300`, distance = "300 m"),
  link400 %>% transmute(PC = `d_PC_d400_p0.5_Graph_400`, distance = "400 m"),
  link500 %>% transmute(PC = `d_PC_d500_p0.5_Graph_500`, distance = "500 m")
)


# Top-1%

quantile(link50$d_PC_d50_p0.5_Graph_50, 0.99, na.rm = TRUE)
# 3. Manter apenas valores > 0

pc_links <- pc_links %>%
  filter(PC > 0)

# 4. Transformação log10

pc_links <- pc_links %>%
  mutate(PC_log = log10(PC))

# Deslocar para positivo (como feito para os nós)

min_log <- min(pc_links$PC_log)

pc_links <- pc_links %>%
  mutate(
    PC = PC_log - min_log,
    distance = factor(distance,
                      levels = c("50 m","100 m","200 m",
                                 "300 m","400 m","500 m"))
  )

# 5. Estatísticas descritivas

stats_links <- pc_links %>%
  group_by(distance) %>%
  summarise(
    mean   = mean(PC, na.rm = TRUE),
    median = median(PC, na.rm = TRUE),
    sd     = sd(PC, na.rm = TRUE),
    .groups = "drop"
  )

# 6. Ridge plot

Figure_S5_a <- ggplot(pc_links,
                      aes(x = PC,
                          y = distance,
                          fill = after_stat(x))) +

  geom_density_ridges_gradient(
    scale = 2.5,
    rel_min_height = 0.01,
    linewidth = 0.3,
    color = "black"
  ) +

  scale_fill_gradient(
    low = "#B4C491",
    high = "#31572C",
    guide = "none"
  ) +

  theme_minimal() +
  theme(
    panel.grid = element_blank(),
    plot.margin = margin(5, 10, 5, 5)
  ) +

  labs(
    x = "Links' Total PC (Log10 + c)",
    y = "Dispersion distances (m)"
  )

# 7. Painel inferior com estatísticas

Figure_S5_b <- ggplot(stats_links,
                      aes(x = distance, y = 1)) +

  geom_text(aes(label = paste0(
    distance, "\n",
    "μ = ", round(mean, 2), "\n",
    "Md = ", round(median, 2), "\n",
    "SD = ", round(sd, 2)
  )),
  size = 4) +

  theme_void() +
  theme(
    plot.margin = margin(0, 10, 5, 5)
  )

# 8. Unir com patchwork

Figure_S5 <- Figure_S5_a / Figure_S5_b +
  plot_layout(heights = c(3, 1))

Figure_S5

# 9. Salvar

ggsave(
  filename = "Figure_S5.jpeg",
  plot = Figure_S5,
  device = "jpeg",
  width = 22,
  height = 16,
  units = "cm",
  dpi = 300
)

# PC Surface ----

# import pc surface rasters

r50_orig  <- rast("PC_Total_50.tif")
r100_orig <- rast("PC_Total_100.tif")
r200_orig <- rast("PC_Total_200.tif")
r300_orig <- rast("PC_Total_300.tif")
r400_orig <- rast("PC_Total_400.tif")
r500_orig <- rast("PC_Total_500.tif")

names(r50_orig)  <- "50 m"
names(r100_orig) <- "100 m"
names(r200_orig) <- "200 m"
names(r300_orig) <- "300 m"
names(r400_orig) <- "400 m"
names(r500_orig) <- "500 m"

pc_stack_orig <- c(r50_orig, r100_orig, r200_orig,
                   r300_orig, r400_orig, r500_orig)

# converting to long format (useful for ggplot2)

pc_df_orig <- as.data.frame(pc_stack_orig, xy = TRUE, na.rm = TRUE)

pc_long_orig <- pc_df_orig %>%
  pivot_longer(
    cols = -c(x, y),
    names_to = "distance",
    values_to = "PC_orig"
  )  # _orig -> Original pc values

# Log transformation

# Extract all values
values_all_orig <- values(pc_stack_orig)
values_all_orig <- values_all_orig[values_all_orig > 0]

min_pos_orig <- min(values_all_orig, na.rm = TRUE)

c_value <- min_pos_orig / 2

# log10 + constante
pc_stack_log <- log10(pc_stack_orig + c_value)

# shift para positivo
min_log_val <- global(pc_stack_log, fun = min, na.rm = TRUE)[1,1]

pc_stack_log_shift <- pc_stack_log - min_log_val

# Converting the log-transformed data to long format

pc_df_log <- as.data.frame(pc_stack_log_shift, xy = TRUE, na.rm = TRUE)

pc_long_log <- pc_df_log %>%
  pivot_longer(
    cols = -c(x, y),
    names_to = "distance",
    values_to = "PC_log"
  )

# plot's order

ordem_dist <- c("50 m", "100 m", "200 m",
                "300 m", "400 m", "500 m")

pc_long_orig$distance <- factor(pc_long_orig$distance,
                                levels = ordem_dist)

pc_long_log$distance <- factor(pc_long_log$distance,
                               levels = ordem_dist)

# 5% cut for visualization pourposes

orig_limits <- quantile(pc_long_orig$PC_orig,
                        probs = c(0.05, 0.95),
                        na.rm = TRUE)

pc_long_orig$PC_clip_orig <- pmax(
  pmin(pc_long_orig$PC_orig, orig_limits[2]),
  orig_limits[1]
)

log_limits <- quantile(pc_long_log$PC_log,
                       probs = c(0.05, 0.95),
                       na.rm = TRUE)

pc_long_log$PC_clip_log <- pmax(
  pmin(pc_long_log$PC_log, log_limits[2]),
  log_limits[1]
)

# PLOTS

Plot_PC_original <- ggplot(pc_long_orig) +
  geom_raster(aes(x = x, y = y, fill = PC_clip_orig)) +
  facet_wrap(~ distance, ncol = 3) +
  scale_fill_gradientn(
    colours = c("#FE3C19",
                "#FF7A1F",
                "#F2FE2A",
                "#6BCB1F",
                "#147218"),
    limits = orig_limits,
    breaks = seq(orig_limits[1], orig_limits[2], length.out = 4),
    labels = scales::label_number(accuracy = 0.01),
    name = "PC Values",
    guide = guide_colorbar(
      direction = "horizontal",
      barwidth = unit(10, "cm"),   # ← aqui você estica (dobro aprox.)
      barheight = unit(0.6, "cm"),
      title.position = "top",
      title.hjust = 0.5
    )
  ) +
  coord_equal(expand = FALSE) +
  labs(x = NULL, y = NULL) +
  theme_minimal(base_size = 12) +
  theme(
    panel.grid = element_blank(),
    axis.text = element_blank(),
    axis.ticks = element_blank(),
    legend.position = "bottom",
    strip.text = element_text(size = 12, face = "bold"),
    panel.spacing = unit(0.6, "lines"),
    plot.margin = margin(0,0,0,0)
  )

Plot_PC_original # Original Values

Plot_PC_log <- ggplot(pc_long_log) +
  geom_raster(aes(x = x, y = y, fill = PC_clip_log)) +
  facet_wrap(~ distance, ncol = 3) +
  scale_fill_gradientn(
    colours = c("#FE3C19",
                "#FF7A1F",
                "#F2FE2A",
                "#6BCB1F",
                "#147218"),
    limits = log_limits,
    breaks = seq(log_limits[1], log_limits[2], length.out = 4),
    labels = scales::label_number(accuracy = 0.01),
    name = "PC Values (Log10 + c)",
    guide = guide_colorbar(
      direction = "horizontal",
      barwidth = unit(10, "cm"),   # mesmo tamanho
      barheight = unit(0.6, "cm"),
      title.position = "top",
      title.hjust = 0.5
    )
  ) +
  coord_equal(expand = FALSE) +
  labs(x = NULL, y = NULL) +
  theme_minimal(base_size = 12) +
  theme(
    panel.grid = element_blank(),
    axis.text = element_blank(),
    axis.ticks = element_blank(),
    legend.position = "bottom",
    strip.text = element_text(size = 12, face = "bold"),
    panel.spacing = unit(0.6, "lines"),
    plot.margin = margin(0,0,0,0)
  )

Plot_PC_log # Log-transformed Values

# Exporting

ggsave(
  "Plot_PC_original.jpeg",
  Plot_PC_original,
  width = 22,
  height = 14,
  units = "cm",
  dpi = 300
)

ggsave(
  "Plot_PC_log.jpeg",
  Plot_PC_log,
  width = 22,
  height = 14,
  units = "cm",
  dpi = 300
)

# Density plots (Log-transformed PC Surfaces)

stats_log <- pc_long_log %>%
  group_by(distance) %>%
  summarise(
    mean   = mean(PC_log, na.rm = TRUE),
    median = median(PC_log, na.rm = TRUE),
    sd     = sd(PC_log, na.rm = TRUE),
    min    = min(PC_log, na.rm = TRUE),
    max    = max(PC_log, na.rm = TRUE),
    .groups = "drop"
  )


Figure_PC_log_ridges_top <- ggplot(pc_long_log,
                                   aes(x = PC_log,
                                       y = distance,
                                       fill = after_stat(x))) +

  geom_density_ridges_gradient(
    scale = 2.5,
    rel_min_height = 0.01,
    linewidth = 0.3,
    color = "black"
  ) +

  scale_fill_gradientn(
    colours = c("#FE3C19",
                "#FF7A1F",
                "#F2FE2A",
                "#6BCB1F",
                "#147218"),
    breaks = seq(min(pc_long_log$PC_log, na.rm = TRUE),
                 max(pc_long_log$PC_log, na.rm = TRUE),
                 length.out = 5),
    labels = scales::label_number(accuracy = 0.01),
    name = "PC Values (Log10 + c)",
    guide = guide_colorbar(
      direction = "horizontal",
      barwidth = unit(10, "cm"),   # mesmo tamanho
      barheight = unit(0.6, "cm"),
      title.position = "top",
      title.hjust = 0.5
    )
  ) +

  coord_cartesian(xlim = c(0, max(pc_long_log$PC_log))) +

  theme_minimal(base_size = 13) +
  theme(
    panel.grid = element_blank(),
    legend.position = "bottom",
    axis.title = element_text(size = 13),
    axis.text = element_text(size = 11)
  ) +

  labs(
    x = NULL,
    y = "Dispersion distances (m)"
  )

Figure_PC_log_ridges_bottom <- ggplot(stats_log,
                                      aes(x = distance, y = 1)) +

  # Distância (título)
  geom_text(aes(label = distance),
            y = 1.25,
            size = 5) +

  # Média
  geom_text(aes(label = paste0("μ = ", round(mean, 2))),
            y = 1.12,
            size = 4) +

  # Mediana
  geom_text(aes(label = paste0("Md = ", round(median, 2))),
            y = 1.00,
            size = 4) +

  # Desvio padrão
  geom_text(aes(label = paste0("SD = ", round(sd, 2))),
            y = 0.88,
            size = 4) +

  # Mínimo
  geom_text(aes(label = paste0("Min = ", round(min, 2))),
            y = 0.76,
            size = 4) +

  # Máximo
  geom_text(aes(label = paste0("Max = ", round(max, 2))),
            y = 0.64,
            size = 4) +

  coord_cartesian(ylim = c(0.6, 1.3)) +

  theme_void() +
  theme(
    plot.margin = margin(5, 10, 5, 10)
  )


density_surface <- Figure_PC_log_ridges_top / Figure_PC_log_ridges_bottom +
  plot_layout(heights = c(3, 1))


ggsave(
  "density_surface.jpeg",
  density_surface,
  width = 24,
  height = 20,
  units = "cm",
  dpi = 300
)
# Clusters ----
clusters_50 = read_delim(
  "clusters_50.txt",
  delim = ";",
  show_col_types = FALSE
)

View(clusters_50)

summary(clusters_50$modularity)

# Opcional -> remoção de clusters com modularity = 0

# Remover clusters com modularity = 0
clusters_50_off <- clusters_50 %>%
  filter(modularity > 0)

# Conferir quantos ficaram
nrow(clusters_50_off)
nrow(clusters_50)

#Sumário descritivo da modularidade
summary(clusters_50_off$modularity)

quantile(clusters_50$modularity, 0.99, na.rm = TRUE)

# cluster 100

clusters_100 = read_delim(
  "clusters_100.txt",
  delim = ";",
  show_col_types = FALSE
)

quantile(clusters_100$modularity, 0.99, na.rm = TRUE)

# cluster 200

clusters_200 = read_delim(
  "clusters_200.txt",
  delim = ";",
  show_col_types = FALSE
)

quantile(clusters_200$modularity, 0.99, na.rm = TRUE)

# cluster 300

clusters_300 = read_delim(
  "clusters_300.txt",
  delim = ";",
  show_col_types = FALSE
)

quantile(clusters_300$modularity, 0.99, na.rm = TRUE)

# cluster 400

clusters_400 = read_delim(
  "clusters_400.txt",
  delim = ";",
  show_col_types = FALSE
)

quantile(clusters_400$modularity, 0.99, na.rm = TRUE)

# cluster 500

clusters_500 = read_delim(
  "clusters_500.txt",
  delim = ";",
  show_col_types = FALSE
)

quantile(clusters_500$modularity, 0.99, na.rm = TRUE)

# juntando os clusters

clusters_total <- bind_rows(
  clusters_50  %>% mutate(distance = "50 m"),
  clusters_100 %>% mutate(distance = "100 m"),
  clusters_200 %>% mutate(distance = "200 m"),
  clusters_300 %>% mutate(distance = "300 m"),
  clusters_400 %>% mutate(distance = "400 m"),
  clusters_500 %>% mutate(distance = "500 m")
)

View(clusters_total)

clusters_total_off <- clusters_total %>%
  filter(modularity > 0)

quantile(clusters_total_off$modularity, 0.95, na.rm = TRUE) #0.01173675 Limiar ainda muito baixo

quantile(clusters_total$modularity, 0.99, na.rm = TRUE) #0.02105466 Limiar Utilizado para hotspots -> 1% 'melhores' sub-redes de conectividade

# Gráfico

clusters_total$distance <- factor(
  clusters_total$distance,
  levels = c("50 m", "100 m", "200 m", "300 m", "400 m", "500 m")
)

ggplot(clusters_total, aes(x = modularity, color = distance)) +
  geom_density(size = 1) +

  geom_vline(
    xintercept = 0.02105466,
    linetype = "dashed",
    color = "black",
    linewidth = 0.8
  ) +

  scale_x_continuous(
    trans = "log10"
  ) +

  scale_y_continuous(
    labels = label_number(accuracy = 0.01)
  ) +

  scale_color_manual(
    values = my_colors
  ) +

  theme_bw() +
  labs(
    x = "Modularidade",
    y = "Densidade",
    color = "Distância de dispersão",
    title = "Distribuição da modularidade dos clusters por distância"
  )





# Time Series PC Analysis ----
# nodes ----
# Importing the files (graphab results .txt)
nodes_1986 <- read.delim("nodes_1986.txt", sep = ";")
nodes_1991 <- read.delim("nodes_1991.txt", sep = ";")
nodes_1996 <- read.delim("nodes_1996.txt", sep = ";")
nodes_2001 <- read.delim("nodes_2001.txt", sep = ";")
nodes_2006 <- read.delim("nodes_2006.txt", sep = ";")
nodes_2011 <- read.delim("nodes_2011.txt", sep = ";")
nodes_2016 <- read.delim("nodes_2016.txt", sep = ";")
nodes_2021 <- read.delim("nodes_2021.txt", sep = ";")

head(nodes_2021)

# Extractiong only the Total PC and add the Year
pc_1986 <- nodes_1986 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_1986) %>%
  mutate(year = "1986")

pc_1991 <- nodes_1991 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_1991) %>%
  mutate(year = "1991")

pc_1996 <- nodes_1996 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_1996) %>%
  mutate(year = "1996")

pc_2001 <- nodes_2001 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_2001) %>%
  mutate(year = "2001")

pc_2006 <- nodes_2006 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_2006) %>%
  mutate(year = "2006")

pc_2011 <- nodes_2011 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_2011) %>%
  mutate(year = "2011")

pc_2016 <- nodes_2016 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_2016) %>%
  mutate(year = "2016")

pc_2021 <- nodes_2021 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_2021) %>%
  mutate(year = "2021")

# merge all years
pc_nodes_long_temporal <- bind_rows(
  pc_1986,
  pc_1991,
  pc_1996,
  pc_2001,
  pc_2006,
  pc_2011,
  pc_2016,
  pc_2021)

pc_nodes_long_temporal$year <- factor(
  pc_nodes_long_temporal$year,
  levels = c("1986","1991","1996","2001",
             "2006","2011","2016","2021"))

head(pc_nodes_long_temporal)

# Log-transformation
min_pos_global_temporal <- min(pc_nodes_long_temporal$PC[pc_nodes_long_temporal$PC > 0], na.rm = TRUE)

c_value_temporal <- min_pos_global_temporal / 2 # defining the constant (c)

pc_nodes_long_temporal$PC_log <- log10(pc_nodes_long_temporal$PC + c_value_temporal)

min_log_global_temporal <- min(pc_nodes_long_temporal$PC_log, na.rm = TRUE)

pc_nodes_long_temporal$PC_log_shift <- pc_nodes_long_temporal$PC_log - min_log_global_temporal

q99_global_temporal <- quantile(pc_nodes_long_temporal$PC, 0.99, na.rm = TRUE)

pc_top1_original_temporal <- pc_nodes_long_temporal %>%
  filter(PC >= q99_global_temporal)

head(pc_nodes_long_temporal)

# Figures

Figure_PC_density_top1_original <- ggplot(pc_top1_original_temporal,
                                          aes(x = PC,
                                              y = year,
                                              fill = after_stat(x))) +
  geom_density_ridges_gradient(
    scale = 2.5,
    rel_min_height = 0.01,
    color = "black",
    size = 0.3
  ) +
  scale_fill_gradientn(
    colours = c("#B4C491", "#31572C"),
    name = "PC Values"
  ) +
  labs(
    x = "Nodes' Total PC (Top 1%)",
    y = "Year"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    panel.grid = element_blank(),
    legend.position = "none"
  )
stats_top1_original <- pc_top1_original_temporal %>%
  group_by(year) %>%
  summarise(
    min    = min(PC, na.rm = TRUE),
    max    = max(PC, na.rm = TRUE),
    mean   = mean(PC, na.rm = TRUE),
    median = median(PC, na.rm = TRUE),
    sd     = sd(PC, na.rm = TRUE),
    .groups = "drop"
  )


Figure_stats_top1_original <- ggplot(stats_top1_original,
                                     aes(x = year, y = 1)) +
  geom_text(aes(label = year), y = 1.15, size = 4.5) +
  geom_text(aes(label = paste0("Min = ", round(min, 4))),    y = 1.05, size = 3.8) +
  geom_text(aes(label = paste0("Max = ", round(max, 4))),    y = 0.98, size = 3.8) +
  geom_text(aes(label = paste0("Mean = ", round(mean, 4))),  y = 0.91, size = 3.8) +
  geom_text(aes(label = paste0("Median = ", round(median, 4))), y = 0.84, size = 3.8) +
  geom_text(aes(label = paste0("SD = ", round(sd, 4))),      y = 0.77, size = 3.8) +
  coord_cartesian(ylim = c(0.72, 1.18)) +
  theme_void()

Panel_top1_original <- Figure_PC_density_top1_original /
  Figure_stats_top1_original +
  plot_layout(heights = c(3, 1))

Panel_top1_original

ggsave(
  "Panel_top1_original_nodes.jpeg",
  Panel_top1_original,
  width = 28,
  height = 20,
  units = "cm",
  dpi = 300
)


Figure_PC_density_log_all <- ggplot(pc_nodes_long_temporal,
                                    aes(x = PC_log_shift,
                                        y = year,
                                        fill = after_stat(x))) +
  geom_density_ridges_gradient(
    scale = 2.5,
    rel_min_height = 0.01,
    color = "black",
    size = 0.3
  ) +
  scale_fill_gradientn(
    colours = c("#B4C491", "#31572C"),
    name = "PC Values (Log10 + c)"
  ) +
  labs(
    x = "Nodes' Total PC (Log10 + c)",
    y = "Year"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    panel.grid = element_blank(),
    legend.position = "none"
  )
stats_log_all <- pc_nodes_long_temporal %>%
  group_by(year) %>%
  summarise(
    min    = min(PC_log_shift, na.rm = TRUE),
    max    = max(PC_log_shift, na.rm = TRUE),
    mean   = mean(PC_log_shift, na.rm = TRUE),
    median = median(PC_log_shift, na.rm = TRUE),
    sd     = sd(PC_log_shift, na.rm = TRUE),
    .groups = "drop"
  )


Figure_stats_log_all <- ggplot(stats_log_all,
                               aes(x = year, y = 1)) +
  geom_text(aes(label = year), y = 1.15, size = 4.5) +
  geom_text(aes(label = paste0("Min = ", round(min, 3))),    y = 1.05, size = 3.8) +
  geom_text(aes(label = paste0("Max = ", round(max, 3))),    y = 0.98, size = 3.8) +
  geom_text(aes(label = paste0("Mean = ", round(mean, 3))),  y = 0.91, size = 3.8) +
  geom_text(aes(label = paste0("Median = ", round(median, 3))), y = 0.84, size = 3.8) +
  geom_text(aes(label = paste0("SD = ", round(sd, 3))),      y = 0.77, size = 3.8) +
  coord_cartesian(ylim = c(0.72, 1.18)) +
  theme_void()

Panel_log_all <- Figure_PC_density_log_all /
  Figure_stats_log_all +
  plot_layout(heights = c(3, 1))

Panel_log_all

ggsave(
  filename = "nodes_total_pc_log_serie.jpeg", # Nome do arquivo
  plot = Panel_log_all,          # Objeto do gráfico
  device = "jpeg",            # Formato do arquivo
  width = 28,                # Largura (em cm, para folha A4)
  height = 20,               # Altura (em cm, para formato quadrado)
  units = "cm",              # Unidade das dimensões
  dpi = 300                  # Resolução em DPI
)

# Decomposed PC (Intra, Flux and Conn) - Nodes (1986-2021) ----

# Extrair frações de cada ano

parts_1986 <- nodes_1986 %>%
  select(
    PCIntra = contains("PCIntra"),
    PCFlux  = contains("PCFlux"),
    PCCon   = contains("PCCon")
  ) %>%
  mutate(year = "1986")

parts_1991 <- nodes_1991 %>%
  select(
    PCIntra = contains("PCIntra"),
    PCFlux  = contains("PCFlux"),
    PCCon   = contains("PCCon")
  ) %>%
  mutate(year = "1991")

parts_1996 <- nodes_1996 %>%
  select(
    PCIntra = contains("PCIntra"),
    PCFlux  = contains("PCFlux"),
    PCCon   = contains("PCCon")
  ) %>%
  mutate(year = "1996")

parts_2001 <- nodes_2001 %>%
  select(
    PCIntra = contains("PCIntra"),
    PCFlux  = contains("PCFlux"),
    PCCon   = contains("PCCon")
  ) %>%
  mutate(year = "2001")

parts_2006 <- nodes_2006 %>%
  select(
    PCIntra = contains("PCIntra"),
    PCFlux  = contains("PCFlux"),
    PCCon   = contains("PCCon")
  ) %>%
  mutate(year = "2006")

parts_2011 <- nodes_2011 %>%
  select(
    PCIntra = contains("PCIntra"),
    PCFlux  = contains("PCFlux"),
    PCCon   = contains("PCCon")
  ) %>%
  mutate(year = "2011")

parts_2016 <- nodes_2016 %>%
  select(
    PCIntra = contains("PCIntra"),
    PCFlux  = contains("PCFlux"),
    PCCon   = contains("PCCon")
  ) %>%
  mutate(year = "2016")

parts_2021 <- nodes_2021 %>%
  select(
    PCIntra = contains("PCIntra"),
    PCFlux  = contains("PCFlux"),
    PCCon   = contains("PCCon")
  ) %>%
  mutate(year = "2021")

pc_parts_temporal <- bind_rows(
  parts_1986, parts_1991, parts_1996, parts_2001,
  parts_2006, parts_2011, parts_2016, parts_2021
)

pc_parts_temporal$year <- factor(
  pc_parts_temporal$year,
  levels = c("1986","1991","1996","2001",
             "2006","2011","2016","2021")
)


# Global Constant
d_temporal <- pc_parts_temporal %>%
  select(PCIntra, PCFlux, PCCon) %>%
  unlist() %>%
  .[. > 0] %>%
  min() / 2

# Log10 + c
pc_parts_log <- pc_parts_temporal %>%
  mutate(across(
    c(PCIntra, PCFlux, PCCon),
    ~ log10(.x + d_temporal)
  ))

# Positive shift
min_log_global_parts <- pc_parts_log %>%
  select(PCIntra, PCFlux, PCCon) %>%
  unlist() %>%
  min(na.rm = TRUE)

pc_parts_log_shift <- pc_parts_log %>%
  mutate(across(
    c(PCIntra, PCFlux, PCCon),
    ~ .x - min_log_global_parts
  ))

# Long format data.frame

pc_parts_long_temporal <- pc_parts_log_shift %>%
  pivot_longer(
    cols = c(PCIntra, PCFlux, PCCon),
    names_to = "component",
    values_to = "PC"
  )

pc_parts_long_temporal$component <- factor(
  pc_parts_long_temporal$component,
  levels = c("PCIntra","PCFlux","PCCon"),
  labels = c("Intra","Flux","Conn")
)

# stats by year

stats_parts_temporal <- pc_parts_long_temporal %>%
  filter(PC > 0) %>%
  group_by(component, year) %>%
  summarise(
    mean   = mean(PC, na.rm = TRUE),
    median = median(PC, na.rm = TRUE),
    sd     = sd(PC, na.rm = TRUE),
    .groups = "drop"
  )

stats_parts_temporal <- stats_parts_temporal %>%
  group_by(component) %>%
  mutate(
    row = rep(1:2, each = 4),
    col = rep(1:4, times = 2)
  ) %>%
  ungroup()

# visual organization

stats_parts_temporal <- stats_parts_temporal %>%
  group_by(component) %>%
  mutate(
    row = rep(1:2, each = 4),
    col = rep(1:4, times = 2)
  ) %>%
  ungroup()

# Dnsities Plots

Figure_temporal_parts_a <- ggplot(
  pc_parts_long_temporal %>%
    filter(PC > 0),
  aes(x = PC,
      y = year,
      fill = after_stat(x))
) +

  geom_density_ridges_gradient(
    scale = 2.5,
    rel_min_height = 0.01,
    linewidth = 0.3,
    color = "black"
  ) +

  scale_fill_gradient(
    low = "#B4C491",
    high = "#31572C",
    guide = "none"
  ) +

  facet_wrap(~ component, ncol = 3, scales = "free_x") +

  theme_minimal(base_size = 13) +
  theme(
    panel.grid = element_blank(),
    plot.margin = margin(10, 10, 5, 10),
    axis.title = element_text(size = 13),
    axis.text = element_text(size = 11)
  ) +

  labs(
    x = "Nodes' PC Fractions (Log10 + c)",
    y = "Year"
  )

# stats pannel

Figure_temporal_parts_b <- ggplot(
  stats_parts_temporal,
  aes(x = col, y = -row)
) +

  geom_text(
    aes(label = paste0(
      year,
      "\nμ = ", round(mean, 2),
      "\nMd = ", round(median, 2),
      "\nSD = ", round(sd, 2)
    )),
    size = 3.2
  ) +

  facet_wrap(~ component, ncol = 3) +

  scale_x_continuous(limits = c(0.5, 4.5)) +
  scale_y_continuous(limits = c(-2.5, -0.5)) +

  theme_void() +
  theme(
    strip.text = element_text(size = 11, face = "bold"),
    plot.margin = margin(5, 10, 10, 10)
  )

# merge

Figure_temporal_parts <- Figure_temporal_parts_a /
  Figure_temporal_parts_b +
  plot_layout(heights = c(3, 1.2))

Figure_temporal_parts

# export

ggsave(
  "Figure_temporal_PC_parts.jpeg",
  Figure_temporal_parts,
  width = 26,
  height = 22,
  units = "cm",
  dpi = 300
)

# links ----

# Importing the files (graphab results .txt)
links_1986 <- read.delim("links_1986.txt", sep = ";")
links_1991 <- read.delim("links_1991.txt", sep = ";")
links_1996 <- read.delim("links_1996.txt", sep = ";")
links_2001 <- read.delim("links_2001.txt", sep = ";")
links_2006 <- read.delim("links_2006.txt", sep = ";")
links_2011 <- read.delim("links_2011.txt", sep = ";")
links_2016 <- read.delim("links_2016.txt", sep = ";")
links_2021 <- read.delim("links_2021.txt", sep = ";")

head(links_2021)

# Extractiong only the Total PC and add the Year
pc_1986 <- links_1986 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_1986) %>%
  mutate(year = "1986")

pc_1991 <- links_1991 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_1991) %>%
  mutate(year = "1991")

pc_1996 <- links_1996 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_1996) %>%
  mutate(year = "1996")

pc_2001 <- links_2001 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_2001) %>%
  mutate(year = "2001")

pc_2006 <- links_2006 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_2006) %>%
  mutate(year = "2006")

pc_2011 <- links_2011 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_2011) %>%
  mutate(year = "2011")

pc_2016 <- links_2016 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_2016) %>%
  mutate(year = "2016")

pc_2021 <- links_2021 %>%
  select(ID, PC = d_PC_d200_p0.5_Graph_2021) %>%
  mutate(year = "2021")

# merge all years
pc_links_long_temporal <- bind_rows(
  pc_1986,
  pc_1991,
  pc_1996,
  pc_2001,
  pc_2006,
  pc_2011,
  pc_2016,
  pc_2021)

pc_links_long_temporal$year <- factor(
  pc_links_long_temporal$year,
  levels = c("1986","1991","1996","2001",
             "2006","2011","2016","2021"))

head(pc_links_long_temporal)

# Log-transformation

# constant (c)
min_pos_global_temporal_links <- min(pc_links_long_temporal$PC[pc_links_long_temporal$PC > 0], na.rm = TRUE)

c_value_temporal_links <- min_pos_global_temporal_links / 2

# log10
pc_links_long_temporal$PC_log <- log10(pc_links_long_temporal$PC + c_value_temporal_links)

# shift to positive values
min_log_global_temporal_links <- min(pc_links_long_temporal$PC_log, na.rm = TRUE)

pc_links_long_temporal$PC_log_shift <- pc_links_long_temporal$PC_log - min_log_global_temporal_links

# top 1% values (original scale)
q99_global_temporal_links <- quantile(pc_links_long_temporal$PC, 0.99, na.rm = TRUE)

q99_global_temporal_links

pc_top1_original_temporal_links <- pc_links_long_temporal %>%
  filter(PC >= q99_global_temporal_links)

# Figures

Figure_PC_density_top1_original_links <- ggplot(pc_top1_original_temporal_links,
                                                aes(x = PC,
                                                    y = year,
                                                    fill = after_stat(x))) +

  geom_density_ridges_gradient(
    scale = 2.5,
    rel_min_height = 0.01,
    color = "black",
    size = 0.3
  ) +

  scale_fill_gradientn(
    colours = c("#B4C491", "#31572C"),
    name = "PC Values"
  ) +

  labs(
    x = "Links' Total PC (Top 1%)",
    y = "Year"
  ) +

  theme_minimal(base_size = 13) +
  theme(
    panel.grid = element_blank(),
    legend.position = "none"
  )

stats_top1_original_links <- pc_top1_original_temporal_links %>%
  group_by(year) %>%
  summarise(
    min    = min(PC, na.rm = TRUE),
    max    = max(PC, na.rm = TRUE),
    mean   = mean(PC, na.rm = TRUE),
    median = median(PC, na.rm = TRUE),
    sd     = sd(PC, na.rm = TRUE),
    .groups = "drop"
  )


Figure_stats_top1_original_links <- ggplot(stats_top1_original_links,
                                           aes(x = year, y = 1)) +

  geom_text(aes(label = year), y = 1.15, size = 4.5) +

  geom_text(aes(label = paste0("Min = ", round(min, 4))),    y = 1.05, size = 3.8) +
  geom_text(aes(label = paste0("Max = ", round(max, 4))),    y = 0.98, size = 3.8) +
  geom_text(aes(label = paste0("Mean = ", round(mean, 4))),  y = 0.91, size = 3.8) +
  geom_text(aes(label = paste0("Median = ", round(median, 4))), y = 0.84, size = 3.8) +
  geom_text(aes(label = paste0("SD = ", round(sd, 4))),      y = 0.77, size = 3.8) +

  coord_cartesian(ylim = c(0.72, 1.18)) +
  theme_void()

Figure_stats_top1_original_links

Panel_top1_original_links <- Figure_PC_density_top1_original_links /
  Figure_stats_top1_original_links +
  plot_layout(heights = c(3, 1))

Panel_top1_original_links

ggsave(
  "Panel_top1_original_links.jpeg",
  Panel_top1_original_links,
  width = 28,
  height = 20,
  units = "cm",
  dpi = 300
)



Figure_pc_links_long_temporal <- ggplot(pc_links_long_temporal,
                                        aes(x = PC_log_shift,
                                            y = year,
                                            fill = after_stat(x))) +
  geom_density_ridges_gradient(
    scale = 2.5,
    rel_min_height = 0.01,
    color = "black",
    size = 0.3
  ) +
  scale_fill_gradientn(
    colours = c("#B4C491", "#31572C"),
    name = "PC Values (Log10 + c)"
  ) +
  labs(
    x = "Links' Total PC (Log10 + c)",
    y = "Year"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    panel.grid = element_blank(),
    legend.position = "none"
  )
stats_log_all_links <- pc_links_long_temporal %>%
  group_by(year) %>%
  summarise(
    min    = min(PC_log_shift, na.rm = TRUE),
    max    = max(PC_log_shift, na.rm = TRUE),
    mean   = mean(PC_log_shift, na.rm = TRUE),
    median = median(PC_log_shift, na.rm = TRUE),
    sd     = sd(PC_log_shift, na.rm = TRUE),
    .groups = "drop"
  )


Figure_stats_log_all_links <- ggplot(stats_log_all_links,
                                     aes(x = year, y = 1)) +
  geom_text(aes(label = year), y = 1.15, size = 4.5) +
  geom_text(aes(label = paste0("Min = ", round(min, 2))),    y = 1.05, size = 3.8) +
  geom_text(aes(label = paste0("Max = ", round(max, 2))),    y = 0.98, size = 3.8) +
  geom_text(aes(label = paste0("Mean = ", round(mean, 2))),  y = 0.91, size = 3.8) +
  geom_text(aes(label = paste0("Median = ", round(median, 2))), y = 0.84, size = 3.8) +
  geom_text(aes(label = paste0("SD = ", round(sd, 2))),      y = 0.77, size = 3.8) +
  coord_cartesian(ylim = c(0.72, 1.18)) +
  theme_void()

Panel_log_all_links <- Figure_pc_links_long_temporal /
  Figure_stats_log_all_links +
  plot_layout(heights = c(3, 1))

Panel_log_all_links

ggsave(
  filename = "links_total_pc_log_serie.jpeg", # Nome do arquivo
  plot = Panel_log_all_links,          # Objeto do gráfico
  device = "jpeg",            # Formato do arquivo
  width = 28,                # Largura (em cm, para folha A4)
  height = 20,               # Altura (em cm, para formato quadrado)
  units = "cm",              # Unidade das dimensões
  dpi = 300                  # Resolução em DPI
)

# PC Surface ----

# import pc surface rasters

surface_86 <- rast("PC_Surface_1986.tif")
surface_91 <- rast("PC_Surface_1991.tif")
surface_96 <- rast("PC_Surface_1996.tif")
surface_01 <- rast("PC_Surface_2001.tif")
surface_06 <- rast("PC_Surface_2006.tif")
surface_11 <- rast("PC_Surface_2011.tif")
surface_16 <- rast("PC_Surface_2016.tif")
surface_21 <- rast("PC_Surface_2021.tif")

names(surface_86) <- "1986"
names(surface_91) <- "1991"
names(surface_96) <- "1996"
names(surface_01) <- "2001"
names(surface_06) <- "2006"
names(surface_11) <- "2011"
names(surface_16) <- "2016"
names(surface_21) <- "2021"

# Log transformation

files <- c(
  "PC_surface_1986.tif",
  "PC_surface_1991.tif",
  "PC_surface_1996.tif",
  "PC_surface_2001.tif",
  "PC_surface_2006.tif",
  "PC_surface_2011.tif",
  "PC_surface_2016.tif",
  "PC_surface_2021.tif"
) # rasters list

rasters_list <- lapply(files, rast)

min_pos_global <- Inf

for (r in rasters_list) {
  vals <- values(r, na.rm = TRUE)
  vals_pos <- vals[vals > 0]

  if (length(vals_pos) > 0) {
    min_pos_global <- min(min_pos_global, min(vals_pos))
  }
}

min_pos_global # min positive vaule

# constant (c)

c_value_surface <- min_pos_global / 2

# Log10

rasters_log_list <- lapply(rasters_list, function(r) {
  log10(r + c_value_surface)
})

# min log

min_log_global <- Inf

for (r in rasters_log_list) {
  min_log_global <- min(min_log_global,
                        global(r, "min", na.rm = TRUE)[1,1])
}

min_log_global

# positive shift

rasters_log_shift_list <- lapply(rasters_log_list, function(r) {
  r - min_log_global
})

# Log-transformed rasters export

years <- c("1986","1991","1996","2001",
           "2006","2011","2016","2021")

output_names <- paste0("PC_surface_log_shift_", years, ".tif")

for (i in seq_along(rasters_log_shift_list)) {

  writeRaster(
    rasters_log_shift_list[[i]],
    filename = output_names[i],
    overwrite = TRUE,
    wopt = list(
      datatype = "FLT4S",     # float 32 bits (ideal para valores contínuos)
      gdal = c("COMPRESS=LZW")  # compressão sem perda
    )
  )
}

# plots

head(rasters_log_shift_list)

#  Converter lista de rasters para dataframe longo

years <- c("1986","1991","1996","2001",
           "2006","2011","2016","2021")

surface_long_orig <- purrr::map2_df(
  rasters_list,
  years,
  ~ as.data.frame(.x, xy = TRUE, na.rm = TRUE) %>%
    rename(PC_orig = 3) %>%
    mutate(year = .y)
)

surface_long_orig$year <- factor(
  surface_long_orig$year,
  levels = years
)

# Definir limites globais (corte 5%)


orig_limits <- quantile(
  surface_long_orig$PC_orig,
  probs = c(0.05, 0.95),
  na.rm = TRUE
)

# clipping visual
surface_long_orig$PC_clip_orig <- pmax(
  pmin(surface_long_orig$PC_orig, orig_limits[2]),
  orig_limits[1]
)

# Plot
surface_pc_serie =  ggplot(surface_long_orig) +
  geom_raster(aes(x = x, y = y, fill = PC_clip_orig)) +

  facet_wrap(~ year, ncol = 4) +

  scale_fill_gradientn(
    colours = c("#FE3C19",
                "#FF7A1F",
                "#F2FE2A",
                "#6BCB1F",
                "#147218"),
    limits = orig_limits,
    breaks = seq(orig_limits[1], orig_limits[2], length.out = 4),
    labels = scales::label_number(accuracy = 0.01),
    name = "PC Values",
    guide = guide_colorbar(
      direction = "horizontal",
      barwidth = unit(10, "cm"),
      barheight = unit(0.6, "cm"),
      title.position = "top",
      title.hjust = 0.5
    )
  ) +

  coord_equal(expand = FALSE) +

  labs(x = NULL, y = NULL) +

  theme_minimal(base_size = 12) +
  theme(
    panel.grid = element_blank(),
    axis.text = element_blank(),
    axis.ticks = element_blank(),
    legend.position = "bottom",
    strip.text = element_text(size = 12, face = "bold"),
    panel.spacing = unit(0.6, "lines"),
    plot.margin = margin(0,0,0,0)
  )


ggsave(
  "surface_pc_serie.jpeg",
  surface_pc_serie,
  width = 26,
  height = 14,
  units = "cm",
  dpi = 300
)

# Log-transformed maps


#  Converter lista log-shift para dataframe longo
years <- c("1986","1991","1996","2001",
           "2006","2011","2016","2021")

surface_long_log <- purrr::map2_df(
  rasters_log_shift_list,
  years,
  ~ as.data.frame(.x, xy = TRUE, na.rm = TRUE) %>%
    rename(PC_log_shift = 3) %>%
    mutate(year = .y)
)

surface_long_log$year <- factor(
  surface_long_log$year,
  levels = years
)

# Definir limites globais (corte 5%)

log_limits <- quantile(
  surface_long_log$PC_log_shift,
  probs = c(0.05, 0.95),
  na.rm = TRUE
)

# clipping visual
surface_long_log$PC_clip_log <- pmax(
  pmin(surface_long_log$PC_log_shift, log_limits[2]),
  log_limits[1]
)


# Plot

surface_pc_serie_log <- ggplot(surface_long_log) +
  geom_raster(aes(x = x, y = y, fill = PC_clip_log)) +

  facet_wrap(~ year, ncol = 4) +

  scale_fill_gradientn(
    colours = c("#FE3C19",
                "#FF7A1F",
                "#F2FE2A",
                "#6BCB1F",
                "#147218"),
    limits = log_limits,
    breaks = seq(log_limits[1], log_limits[2], length.out = 4),
    labels = scales::label_number(accuracy = 0.01),
    name = "PC Values (Log10 + c)",
    guide = guide_colorbar(
      direction = "horizontal",
      barwidth = unit(10, "cm"),
      barheight = unit(0.6, "cm"),
      title.position = "top",
      title.hjust = 0.5
    )
  ) +

  coord_equal(expand = FALSE) +

  labs(x = NULL, y = NULL) +

  theme_minimal(base_size = 12) +
  theme(
    panel.grid = element_blank(),
    axis.text = element_blank(),
    axis.ticks = element_blank(),
    legend.position = "bottom",
    strip.text = element_text(size = 12, face = "bold"),
    panel.spacing = unit(0.6, "lines"),
    plot.margin = margin(0,0,0,0)
  )

# Export

ggsave(
  "surface_pc_serie_log.jpeg",
  surface_pc_serie_log,
  width = 26,
  height = 14,
  units = "cm",
  dpi = 300
)

# densities

stats_surface_log <- surface_long_log %>%
  group_by(year) %>%
  summarise(
    mean   = mean(PC_log_shift, na.rm = TRUE),
    median = median(PC_log_shift, na.rm = TRUE),
    sd     = sd(PC_log_shift, na.rm = TRUE),
    min    = min(PC_log_shift, na.rm = TRUE),
    max    = max(PC_log_shift, na.rm = TRUE),
    .groups = "drop"
  )

Figure_surface_log_ridges_top <- ggplot(surface_long_log,
                                        aes(x = PC_log_shift,
                                            y = year,
                                            fill = after_stat(x))) +

  geom_density_ridges_gradient(
    scale = 2.5,
    rel_min_height = 0.01,
    linewidth = 0.3,
    color = "black"
  ) +

  scale_fill_gradientn(
    colours = c("#FE3C19",
                "#FF7A1F",
                "#F2FE2A",
                "#6BCB1F",
                "#147218"),
    breaks = seq(min(surface_long_log$PC_log_shift, na.rm = TRUE),
                 max(surface_long_log$PC_log_shift, na.rm = TRUE),
                 length.out = 5),
    labels = scales::label_number(accuracy = 0.01),
    name = "PC Surface Values (Log10 + c)",
    guide = guide_colorbar(
      direction = "horizontal",
      barwidth = unit(10, "cm"),
      barheight = unit(0.6, "cm"),
      title.position = "top",
      title.hjust = 0.5
    )
  ) +

  coord_cartesian(xlim = c(0, max(surface_long_log$PC_log_shift))) +

  theme_minimal(base_size = 13) +
  theme(
    panel.grid = element_blank(),
    legend.position = "bottom",
    axis.title = element_text(size = 13),
    axis.text = element_text(size = 11)
  ) +

  labs(
    x = NULL,
    y = "Year"
  )

Figure_surface_log_ridges_bottom <- ggplot(stats_surface_log,
                                           aes(x = year, y = 1)) +

  geom_text(aes(label = year),
            y = 1.25,
            size = 5) +

  geom_text(aes(label = paste0("μ = ", round(mean, 2))),
            y = 1.12,
            size = 4) +

  geom_text(aes(label = paste0("Md = ", round(median, 2))),
            y = 1.00,
            size = 4) +

  geom_text(aes(label = paste0("SD = ", round(sd, 2))),
            y = 0.88,
            size = 4) +

  geom_text(aes(label = paste0("Min = ", round(min, 2))),
            y = 0.76,
            size = 4) +

  geom_text(aes(label = paste0("Max = ", round(max, 2))),
            y = 0.64,
            size = 4) +

  coord_cartesian(ylim = c(0.6, 1.3)) +

  theme_void() +
  theme(
    plot.margin = margin(5, 10, 5, 10)
  )

density_surface <- Figure_surface_log_ridges_top /
  Figure_surface_log_ridges_bottom +
  plot_layout(heights = c(3, 1))

ggsave(
  "density_surface_log_shift.jpeg",
  density_surface,
  width = 24,
  height = 20,
  units = "cm",
  dpi = 300
)

# density 2021

plot_2021 = ggplot(
  surface_long_log %>% dplyr::filter(year == "2021"),
  aes(x = PC_log_shift,
      y = year,
      fill = after_stat(x))
) +

  geom_density_ridges_gradient(
    scale = 1,
    rel_min_height = 0.01,
    linewidth = 0.3,
    color = "black"
  ) +

  scale_fill_gradientn(
    colours = c("#FE3C19",
                "#FF7A1F",
                "#F2FE2A",
                "#6BCB1F",
                "#147218"),
    breaks = seq(min(surface_long_log$PC_log_shift, na.rm = TRUE),
                 max(surface_long_log$PC_log_shift, na.rm = TRUE),
                 length.out = 5),
    labels = scales::label_number(accuracy = 0.01)
  ) +

  coord_cartesian(xlim = c(0, max(surface_long_log$PC_log_shift))) +

  scale_y_discrete(
    labels = NULL,          # remove "2021"
    expand = c(0.02, 0.02)  # reduz espaço vertical
  ) +

  scale_x_continuous(
    labels = NULL,
    expand = c(0,0)
  ) +

  theme_minimal(base_size = 13) +
  theme(
    panel.grid = element_blank(),
    legend.position = "none",
    axis.title = element_blank(),
    axis.text.x = element_text(size = 11),
    axis.text.y = element_blank(),   # remove texto do eixo y
    axis.ticks.y = element_blank()   # remove tick do eixo y
  )

ggsave(
  "plot_20212.jpeg",
  plot_2021,
  width = 12,
  height = 3,
  units = "cm",
  dpi = 300
)





# Clusters / Hotspots ----

# importing (graphab output)
cluster_1986 <- read.delim("cluster_1986.txt", sep=";")
cluster_1991 <- read.delim("cluster_1991.txt", sep=";")
cluster_1996 <- read.delim("cluster_1996.txt", sep=";")
cluster_2001 <- read.delim("cluster_2001.txt", sep=";")
cluster_2006 <- read.delim("cluster_2006.txt", sep=";")
cluster_2011 <- read.delim("cluster_2011.txt", sep=";")
cluster_2016 <- read.delim("cluster_2016.txt", sep=";")
cluster_2021 <- read.delim("cluster_2021.txt", sep=";")

# merge
clusters_total <- dplyr::bind_rows(
  cluster_1986 %>% mutate(year = "1986"),
  cluster_1991 %>% mutate(year = "1991"),
  cluster_1996 %>% mutate(year = "1996"),
  cluster_2001 %>% mutate(year = "2001"),
  cluster_2006 %>% mutate(year = "2006"),
  cluster_2011 %>% mutate(year = "2011"),
  cluster_2016 %>% mutate(year = "2016"),
  cluster_2021 %>% mutate(year = "2021")
)

clusters_total$year <- factor(
  clusters_total$year,
  levels=c("1986","1991","1996","2001","2006","2011","2016","2021")
)

View(clusters_total)

# Top 1%

threshold_clusters <- quantile(
  clusters_total$modularity,
  0.99,
  na.rm=TRUE
)

threshold_clusters

clusters_top1 <- clusters_total %>%
  filter(modularity >= threshold_clusters)

View(clusters_top1)

clusters_top1 %>%
  count(year)

clusters_total %>%
  group_by(year) %>%
  summarise(
    mean_mod = mean(modularity, na.rm=TRUE),
    median_mod = median(modularity, na.rm=TRUE),
    max_mod = max(modularity, na.rm=TRUE))


ggplot(clusters_total,
       aes(x=modularity,
           y=year)) +
  ggridges::geom_density_ridges() +
  theme_minimal() ggplot(
    surface_long_log %>% dplyr::filter(year == "2021"),
    aes(x = PC_log_shift,
        y = year,
        fill = after_stat(x))
  ) +

  geom_density_ridges_gradient(
    scale = 1,
    rel_min_height = 0.01,
    linewidth = 0.3,
    color = "black"
  ) +

  scale_fill_gradientn(
    colours = c("#FE3C19",
                "#FF7A1F",
                "#F2FE2A",
                "#6BCB1F",
                "#147218"),
    breaks = seq(min(surface_long_log$PC_log_shift, na.rm = TRUE),
                 max(surface_long_log$PC_log_shift, na.rm = TRUE),
                 length.out = 5),
    labels = scales::label_number(accuracy = 0.01)
  ) +

  coord_cartesian(xlim = c(0, max(surface_long_log$PC_log_shift))) +

  scale_y_discrete(
    labels = NULL,          # remove "2021"
    expand = c(0.02, 0.02)  # reduz espaço vertical
  ) +

  scale_x_continuous(
    expand = c(0, 0)        # aproxima a densidade do eixo x
  ) +

  theme_minimal(base_size = 13) +
  theme(
    panel.grid = element_blank(),
    legend.position = "none",
    axis.title = element_blank(),
    axis.text.x = element_text(size = 11),
    axis.text.y = element_blank(),   # remove texto do eixo y
    axis.ticks.y = element_blank()   # remove tick do eixo y
  )
