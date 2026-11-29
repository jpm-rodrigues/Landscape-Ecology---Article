# =============================================================================
# README: Spatial Contrast & Matching Analysis
# =============================================================================
#
# Script: scripts/spatial_contrast_matching.r
#
# PURPOSE
# -------
# Addresses Reviewer Point 1 ("Problemas essenciais"): the Quilombo territory
# is in the title but is never compared to the surrounding landscape. This
# script:
#   (a) Recalculates LULC composition and forest dynamics across 5 spatial
#       zones (Ocupada, CAR não-ocupada, Buffer 0–2 km, Buffer 2–5 km,
#       Matriz externa);
#   (b) Runs covariate matching (elevation + slope) to estimate the
#       attributable effect of Quilombo governance on forest persistence
#       and deforestation rates, controlling for topography.
#
#
# HOW TO RUN
# ----------
# 1. Open the R project: R/main/main.Rproj  (in RStudio)
#
# 2. Install the two new packages (MatchIt and cobalt are NOT in renv yet):
#
#      install.packages("MatchIt")
#      install.packages("cobalt")
#      renv::snapshot()   # optional: lock them into renv
#
# 3. Source the script:
#
#      source("scripts/spatial_contrast_matching.r")
#
#    Or open the file and run section-by-section (Ctrl+Shift+Enter).
#
# 4. The script takes ~5–15 min depending on your machine (the DEM crop +
#    project step is the bottleneck; it only loads the study area, not the
#    full 9 GB file).
#
#
# OUTPUTS (all in output/spatial_contrast/)
# ------------------------------------------
#
# Tables:
#   • zone_composition_full.csv    — Full class × zone × year table
#   • zone_composition_summary.csv — Forest/arboreal/pasture/silviculture PLAND
#   • zone_dynamics_comparison.csv — Persistent vs. regenerating forest per zone
#   • matching_balance.csv         — Pre/post-matching covariate balance
#   • matching_effects.csv         — ATT for each outcome variable
#   • matched_dataset.csv          — Full matched dataset (reproducibility)
#   • zone3_descriptive_summary.csv — Ocupada vs. CAR vs. External descriptive
#
# Figures:
#   • zone_trajectories.png        — 4-panel: forest, arboreal, persistent, loss
#   • matching_balance_plot.png    — Love plot (covariate balance)
#   • matching_effect_plot.png     — Dumbbell plot (ATT per outcome)
#
#
# HOW THIS ADDRESSES THE REVIEWER
# ---------------------------------
# Point 1 asks to:
#   ✓ "Recortar as métricas em três unidades: área ocupada, território CAR
#      e entorno"
#     → 5 zones created (occupied, CAR remainder, 0–2 km, 2–5 km, matrix)
#
#   ✓ "Usar buffers concêntricos ou pareamento por declividade, solo e
#      distância a estradas, para que a diferença não seja só de relevo"
#     → Nearest-neighbour Mahalanobis matching on elevation + slope
#     → Concentric buffers as descriptive zones
#
# Point 2 ("habitat arbóreo"):
#   ✓ Both forest-only AND arboreal (forest + savanna) outcomes are computed
#
# The key result to report in the manuscript: the ATT (Average Treatment
# effect on the Treated) for each outcome, with the permutation p-value.
# If ATT for persistent_forest is positive and significant, the Quilombo
# territory retains more old-growth forest than topographically similar
# external areas — directly answering the reviewer's challenge.
