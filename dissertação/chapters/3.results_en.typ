#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ": *

= Results
== Landscape composition and land-use and land-cover change
The 148,092 ha study landscape underwent substantial reorganization between 1985 and 2025 (@LULC-analysis). Forest formation cover declined from 22.75% (33,698 ha) to 13.68% (20,252 ha), representing a 39.9% reduction. Almost the entire decline occurred during the first decade: forest formation dropped to 16.54% in 1990 and 14.94% in 1995, fluctuating thereafter between 12.9% and 14.1% of the landscape.

Silviculture represented the primary land-use change. Its area expanded nearly 16-fold, from 0.54% (806 ha) in 1985 to 8.66% (12,821 ha) in 2025, with most of this expansion occurring between 2005 and 2015. Pasture, the dominant landscape matrix class, varied between 55.9% and 65.3% over the time series, peaking in 1995 and declining to 56.5% in 2025. Agriculture (the unified class combining soybean, sugarcane and other temporary and perennial crops) also exhibited marked expansion, increasing from 0.12% (177 ha) in 1985 to 3.06% (4,532 ha) in 2025—a more than 25-fold increase concentrated mainly from the 2000s onward.

Combined, forest and savanna formations—representing arboreal native vegetation—occupied 31.1% of the landscape in 1985, 21.8% in 1990, and 19.1% in 1995. Since then, this proportion remained between 19.0% and 20.8%, reaching 20.5% in 2025.

#figure(image("images/en/area_classes_evolution_annual.png"), caption: [Evolution of landscape composition in Pontinha (1985–2025), as a proportion of total area (%).]) <LULC-analysis>

#nota([
  The 1985–1990 transition is the largest in the period: forest formation −27%, savanna formation −37%, pasture +13%. Before submission, verify this transition in the annual maps of MapBiomas Collection 11 to rule out a classification discontinuity in the early years of the series. All trends calculated over 1985–2025 inherit this interval.
])

== Forest dynamics
Forest loss was greatest at the beginning of the series. It declined from 109.4 km² in the 1985–1990 interval (32% of the 337.0 km² of forest existing in 1985) to 12.1 km² in the 2020–2025 interval, whereas forest gain ranged between 11.8 and 28.4 km² per interval (@forest-dinamics). Persistent forest, present since 1985, declined continuously from 92.9% of total forest cover in 1990 to 58.7% in 2025, while regenerating forest—resulting from post-1985 gains—increased from 7.1% to 41.3%, or 84 km² in 2025.

Across all intervals, pasture was the primary destination of converted forest, accounting for 47% to 74% of forest loss. Silviculture was the second most important destination between 1990 and 2015, accounting for 13% to 30% of the loss in each interval (@forest-transitions).

Forest loss increasingly affected regenerating forest. The share of loss occurring in regenerating forest was zero in 1990—when all forest was persistent by definition—and rose steadily to 31.5% in 2000, 54.6% in 2010, and 73.3% in 2025. This reversal parallels the growing share of regenerating forest in the total forest stock and therefore does not, by itself, indicate that regenerating forest is preferentially cleared. To test this, it is necessary to compare the loss rate of each category relative to its available area at the beginning of the interval. In the 2020–2025 interval, loss was 3.2 km² out of 122 km² of persistent forest (2.7%) and 8.9 km² out of 81 km² of regenerating forest (11.0%), a rate roughly four times higher. This disparity was already present in earlier intervals (e.g., 6.9% versus 19.9% in 2005–2010).

#figure(image("images/en/forest_dynamics.png"), caption: [Temporal dynamics of forest cover by five-year interval. Left: pairwise balance of stable forest area, forest gain, and forest loss within each interval (km²). Right: proportion of forest loss stratified into persistent and regenerating forest, and relative share of persistent and regenerating forest in the total forest stock.]) <forest-dinamics>

#figure(image("images/en/forest_transitions_analysis.png"), caption: [Destination of lost forest (top) and origin of gained forest (bottom) by interval. Values inside bars indicate the proportion of each class.]) <forest-transitions>

#nota([
  All spatial analyses are derived from rasters reclassified and reprojected once to EPSG:31983 at 30 m pixel resolution (`class_reclassify.r`), and areas use the planar 900 m² grid per cell, following the same convention as _landscapemetrics_. Consequently, the forest area in the dynamics analysis matches the landscape metrics exactly (e.g., 245.01 km² in 1990). Loss in regenerating forest is calculated as $"Loss"_n times (1 - "Persistent"_(n-1))$, which differs from Eq. 5 of the reference article ($"Loss"_n times "Gain"_(n-1)$), which ignores forest regenerated in earlier intervals. This definition should be described in the Methods.
])

== Forest patch structure
The number of forest patches decreased from 2,499 in 1985 to 2,319 in 1990 and increased steadily thereafter, reaching 2,559 in 2025 (+10.3% since 1990). Patch size distribution shifted markedly. Patches larger than 400 ha declined from 12 to 4, and their share of total forest area fell from 43.6% to 11.1% (@patches). The largest single forest patch shrank from 3,483 ha (1985) to 790 ha (2025), and the total area occupied by patches > 400 ha dropped from approximately 14,700 ha to approximately 2,250 ha.

Concurrently, forest area shifted toward smaller patch-size classes. Patches smaller than 10 ha—which accounted for 86.6% to 87.5% of all patches across all years—increased from 13.0% to 21.8% of total forest area, while the 10–60 ha and 60–180 ha classes increased from 17.3% to 31.3% and from 11.1% to 23.6%, respectively. This redistribution indicates fragmentation of large patches rather than simple area loss.

#figure(image("images/en/patches.png"), caption: [Number of arboreal vegetation patches by area class (a, b) and proportion of forest area occupied by each class (c), 1985–2025. Panel b magnifies the larger area classes.]) <patches>

Regarding shape, patch complexity increased consistently with fragment size across all years (@shapes-plot). Patches smaller than 10 ha exhibited compact, geometrically simple configurations with narrow, right-skewed distributions ($mu$ = 1.6–1.7, SD = 0.4). Mean shape index rose progressively across the intermediate size classes—reaching 2.5–2.7 in 10–60 ha, 3.3–3.8 in 60–180 ha, and 4.0–4.9 in 180–400 ha—and peaked at 6.4–8.1 in patches > 400 ha. Within each size class, distributional patterns remained temporally stable over the 40-year series, although larger classes displayed progressively broader, flatter, and occasionally bimodal curves (SD = 1.1–3.3 for patches > 400 ha), reflecting higher geometric variability and low sample sizes ($n$ = 3–11) among elongated remnants constrained by drainage networks and topography. Despite this within-class stability, the landscape-level area-weighted mean shape index declined from 5.6 in 1985 to 3.4 in 2025, indicating that the fragmentation of large, convoluted forest blocks into smaller, more compact patches drove an overall geometric simplification of forest cover.

#figure(image("images/en/shape_ridges.png"), caption: [Temporal distribution of the shape index (dimensionless) across arboreal vegetation patch-size classes, 1985–2025. Annotations indicate the mean ($mu$), median (Md), standard deviation (SD), and number of patches ($n$) for each class and year.]) <shapes-plot>

The isolation of small patches (< 10 ha) increased between 1985 and 1990: mean Euclidean nearest-neighbor distance rose from 139 m to 168 m, remained between 168 m and 172 m until 2010, and receded to 159 m in 2025—still above the initial value. The proportion of forest patches with a neighbor within 200 m dropped from 81.2% (1985) to 72.4% (2000) and partially recovered to 76.8% (2025), without returning to its initial level. The proportion with a neighbor within 100 m declined from 58.4% to 46.1% in 2005, standing at 49.4% in 2025. Patches > 400 ha exhibited the minimum possible ENN value (60 m, or two pixels) from 1990 onward, meaning that the remaining large patches have very close neighbors.

Meanwhile, forest aggregation decreased almost continuously: the aggregation index (AI) declined from 87.7% to 83.2%, stabilizing after 2010 (83.4% in 2010 and 83.2% in 2025), and the clumpiness index (CLUMPY) fell from 0.841 to 0.806 across all intervals. Given the temporal span of the series (nine dates), these values characterize a consistent, monotonic descriptive trajectory of forest cover disaggregation across the landscape.

#nota([
  Patch analyses treat forest and savanna as separate classes. The reference article (Morales & Valente, 2026) merges these formations prior to calculating remnants. Merging them may alter patch number, area, and shape and should be performed before comparing with that study.
])

== Patterns in other classes and at the landscape scale
Other land-cover classes exhibited distinct trajectories. Grassland formation lost patches sharply (from 1,655 to 524 patches over the series), while mean patch area increased from 8.0 to 24.6 ha in 2015 before receding to 21.6 ha in 2025, suggesting consolidation followed by area loss rather than fragmentation. Silviculture expanded from 57 to 293 patches with increasingly compact shapes (AI rising from 88.4% to 94.1%). Agriculture increased from 4 patches in 1985 to 310 patches in 2025 with a high degree of aggregation (AI of 91.4%), consolidating itself as a major new anthropogenic component of the landscape. Savanna formation showed a slight increase in AI after 1995 (from 77.6% to 80.5%), maintaining a relatively stable aggregation pattern throughout the series.

At the landscape scale, the total number of patches decreased from 7,165 in 1985 to 5,828 in 1995 and rose again to 6,479 in 2025 (+11.2% since 1995). Landscape aggregation increased from 89.5% in 1985 to 91.7% in 1995 and remained at that level until 2010, before declining again to 90.7% in 2025, indicating that the landscape matrix became more fragmented once more after 2010.
