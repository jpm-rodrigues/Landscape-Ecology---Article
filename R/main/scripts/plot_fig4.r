library(ggplot2)
library(tidyr)
library(dplyr)
library(patchwork) # Used to arrange the three plots together

# ---------------------------------------------------------
# 1. Forest Cover Dynamics (Left Plot)
# ---------------------------------------------------------
# Prepare data: make Loss negative to stack below zero[cite: 4]
df_plot1 <- df_fig4 %>%
  select(Year, Stable_km2, Gain_km2, Loss_km2) %>%
  mutate(Loss_km2 = -Loss_km2) %>% 
  pivot_longer(cols = c(Stable_km2, Gain_km2, Loss_km2), 
               names_to = "Event", values_to = "Area") %>%
  # Updated factor levels to place Stable_km2 at the base of the positive y-axis
  mutate(Event = factor(Event, levels = c("Gain_km2","Stable_km2", "Loss_km2")))

p1 <- ggplot(df_plot1, aes(x = factor(Year), y = Area, fill = Event)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = round(abs(Area), 2)), position = position_stack(vjust = 0.5), color = "white", size = 3) +
  scale_fill_manual(values = c("Stable_km2" = "#2e5c31", "Gain_km2" = "#b5d3a5", "Loss_km2" = "#b22222"),
                    labels = c( "Ganho de Floresta", "Estável","Perda de Floresta")) +
  labs(title = "Dinâmica da cobertura florestal", subtitle = "Valor interno à barra expresso em Km²", x = "Ano", y = expression("Área (Km"^2*")"), fill = "Evento") +
  theme_classic() +
  theme(legend.position = "bottom")

# ---------------------------------------------------------
# 2. Deforestation Dynamics (Top Right Plot)
# ---------------------------------------------------------
# Calculate area from percentages to set bar heights, but keep % for labels[cite: 4]
df_plot2 <- df_fig4 %>%
  filter(Year > 1986) %>% # 1986 has no loss/gain[cite: 4]
  mutate(Pers_Loss_Area = Loss_km2 * (Persistent_Loss_perc / 100),
         Regen_Loss_Area = Loss_km2 * (Regenerating_Loss_perc / 100)) %>%
  select(Year, Pers_Loss_Area, Regen_Loss_Area, Persistent_Loss_perc, Regenerating_Loss_perc) %>%
  pivot_longer(cols = ends_with("Area"), names_to = "Category", values_to = "Area") %>%
  mutate(Percentage = ifelse(Category == "Pers_Loss_Area", Persistent_Loss_perc, Regenerating_Loss_perc),
         Category = factor(Category, levels = c("Regen_Loss_Area", "Pers_Loss_Area")))

p2 <- ggplot(df_plot2, aes(x = factor(Year), y = Area, fill = Category)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = round(Percentage, 1)), position = position_stack(vjust = 0.5), color = "white", size = 3) +
  scale_fill_manual(values = c("Pers_Loss_Area" = "#2e5c31", "Regen_Loss_Area" = "#b5d3a5"),
                    labels = c("Floresta em Regeneração", "Floresta Persistente")) +
  labs(title = "Dinâmica de desmatamento", 
       subtitle = "Valores internos à barra expressos em %", # Added commentary
       x = "Ano", y = expression("Área (Km"^2*")"), fill = "Tipo de Floresta\n  Desmatada") +
  theme_classic() +
  theme(legend.position = "bottom")

# ---------------------------------------------------------
# 3. Persistent vs Regenerating Proportion (Bottom Right Plot)
# ---------------------------------------------------------
# Persistent = forest present in 1985 and never lost since; Regenerating = all
# other forest (total forest - persistent), i.e. the cumulative result of gains.
# (Persistent + Gain of the last interval would omit regeneration from earlier
# intervals and does not add up to the total forest cover.)
df_plot3 <- df_fig4 %>%
  filter(Year > 1986) %>%
  mutate(Perc_Persistent = (Persistent_km2 / Forest_km2) * 100,
         Perc_Regenerating = (Regenerating_km2 / Forest_km2) * 100) %>%
  select(Year, Persistent_km2, Regenerating_km2, Perc_Persistent, Perc_Regenerating) %>%
  pivot_longer(cols = c(Persistent_km2, Regenerating_km2), names_to = "Category", values_to = "Area") %>%
  mutate(Percentage = ifelse(Category == "Persistent_km2", Perc_Persistent, Perc_Regenerating),
         Category = factor(Category, levels = c("Regenerating_km2", "Persistent_km2")))

p3 <- ggplot(df_plot3, aes(x = factor(Year), y = Area, fill = Category)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = round(Percentage, 1)), position = position_stack(vjust = 0.5), color = "white", size = 3) +
  scale_fill_manual(values = c("Persistent_km2" = "#2e5c31", "Regenerating_km2" = "#b5d3a5"),
                    labels = c("Floresta em Regeneração", "Floresta Persistente")) +
  labs(title = "Proporção de Floresta Persistente/em Recuperação", 
       subtitle = "Valores internos à barra expressos em %", # Added commentary
       x = "Ano", y = expression("Área (Km"^2*")"), fill = "Tipo de Floresta") +
  theme_classic() +
  theme(legend.position = "bottom")
# ---------------------------------------------------------
# 4. Arrange the Layout
# ---------------------------------------------------------
# Use patchwork to place p1 on the left, and p2/p3 stacked on the right[cite: 4]
final_plot <- p1 + (p2 / p3) + 
  plot_layout(widths = c(1.5, 1)) # Adjusts the left panel to be wider

# Display the combined figure
final_plot

dir.create("output/utm", recursive = TRUE, showWarnings = FALSE)
ggsave("output/utm/forest_dynamics.png", width = 16, height = 9, dpi = 300, scale = 0.8)

