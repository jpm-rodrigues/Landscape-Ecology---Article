# Regera forest_dynamics.png a partir de dinamica_planar.csv (area planar = convencao do landscapemetrics),
# reutilizando scripts/plot_fig4.r sem alterar. Equivale a rodar forest_dynamics.r corrigido + plot_fig4.r.
setwd("/home/jpmr/Mestrado/9. Trabalho final/R/main")
d <- read.csv("output/diagnostico/dinamica_planar.csv")
df_fig4 <- data.frame(
  Year = d$Year, Forest_km2 = d$Forest, Stable_km2 = d$Stable, Gain_km2 = d$Gain, Loss_km2 = d$Loss,
  Persistent_km2 = d$Pers, Regenerating_km2 = d$Regen,
  Persistent_Loss_perc = d$pctPersLoss, Regenerating_Loss_perc = d$pctRegenLoss)
src <- readLines("scripts/plot_fig4.r")
src <- sub('ggsave\\("output/utm/forest_dynamics.png"', 'ggsave("output/diagnostico/forest_dynamics_planar.png"', src)
suppressMessages(eval(parse(text = src)))
