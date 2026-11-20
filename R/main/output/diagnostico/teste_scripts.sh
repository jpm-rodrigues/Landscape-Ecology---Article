#!/bin/sh
# Valida os scripts corrigidos escrevendo tudo em /tmp (nada em data/ ou output/ e sobrescrito).
set -e
S=scripts
mkdir -p /tmp/fd /tmp/out
sed 's|data/raw/forest_dynamics|/tmp/fd|' $S/forest_dynamics.r > /tmp/fd_test.r
sed -e 's|scripts/conf/useful_objects.r|nao_existe.r|g' -e 's|data/raw/forest_dynamics|/tmp/fd|' -e 's|dir_output   <- "output"|dir_output   <- "/tmp/out"|' $S/forest_transitions.r > /tmp/ft_test.r
sed 's|ggsave("forest_dynamics.png"|ggsave("/tmp/out/forest_dynamics.png"|' $S/plot_fig4.r > /tmp/plot_test.r
sed -i 's|write.csv(df_fig4, "output/forest_dynamics_metrics.csv"|write.csv(df_fig4, "/tmp/out/forest_dynamics_metrics.csv"|' /tmp/fd_test.r
Rscript --vanilla -e '
source("/tmp/fd_test.r")
print(round(df_fig4, 2), row.names = FALSE)
source("/tmp/plot_test.r")
source("/tmp/ft_test.r")
d <- read.csv("/tmp/out/forest_loss_destinations.csv")
print(aggregate(Area_km2 ~ End_Year, d, sum))
cat("png:", file.exists("/tmp/out/forest_dynamics.png"), file.exists("/tmp/out/forest_transitions_analysis.png"), "\n")
# copia para a pasta de diagnostico (persistente)
file.copy(c("/tmp/out/forest_dynamics.png","/tmp/out/forest_transitions_analysis.png","/tmp/out/forest_dynamics_metrics.csv"), "output/diagnostico/", overwrite = TRUE)
'
