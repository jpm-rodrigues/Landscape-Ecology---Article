#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ" :*
#import "../etc/formulas_en.typ" :*
// Change "Figure" to your desired text (e.g., "Fig." or "Figura")
#set figure(supplement: [Fig.])
// Change "Equation" to your desired text (e.g., "Eq." or "Equação")
#set math.equation(supplement: [Eq.])
#set heading(numbering: "1.1.") // kept here so it does not count as a page

= Methods
== Study area and scales of analysis
  The study area comprises the municipalities of Paraopeba and Caetanópolis (Minas Gerais, Brazil), within which the Pontinha Quilombola Territory is located. The community effectively occupies an area of 1,182 hectares—hereafter referred to as Pontinha (occupied area)—embedded within a total territory of 12.4 thousand hectares registered in the Rural Environmental Registry (CAR; code MG-3147402-031B373B36064777A4B3CA5E1F8B5D79) (@fig-area). The quilombola land regularization and titling process has been pending before INCRA under case No. 54170.002490/2004-98 for over two decades. The regional landscape analyzed encompasses the entirety of both municipalities (148,092 ha), situated in the ecotone between the Cerrado and the Atlantic Forest within the Paraopeba River basin.


== Data acquisition
  To analyze the land-use and land-cover time series, we used the cartographic dataset from MapBiomas Collection 11 @souza2020 at a nominal spatial resolution of 30 m.

  #[
    _PlanetScope_:
    The satellite imaging company Planet operates over 200 satellites providing daily global imagery at high spatial resolutions (3–4 m). Although these images are commercially available at high cost, Planet provides free access for academic purposes through its #abrev([Education and Research Program]).
    The program grants access to up to 3,000 km² per month of imagery acquired by satellites from the RapidEye and PlanetScope missions. The imagery used in this study was obtained from the _Dove_ satellite constellation and the _SuperDove_ instrument.
  ] <projetos-paralelos>

== Land-Use and Land-Cover Analysis
    Land-use and land-cover (LULC) data were analyzed at five-year intervals between 1985 and 2025, totaling nine dates (1985, 1990, 1995, 2000, 2005, 2010, 2015, 2020, and 2025). This temporal interval captures structural landscape reorganizations at decadal scales without losing sensitivity to the primary drivers of anthropogenic expansion, while reducing the computational demand for calculating patch-level spatial metrics @morales2026.

  #figure(image("images/en/mapa.png", width:85%), caption: [Study area showing the location of the Pontinha Quilombola Territory in the municipalities of Paraopeba and Caetanópolis, Minas Gerais, Brazil.]) <fig-area>
    Compositional analyses were quantified using the percentage of landscape (PLAND) metric, computed with the _landscapemetrics_ package (version 2.2.1) @landscapemetrics in the R environment (version 4.5.2).

    The original MapBiomas Collection 11 rasters are distributed in geographic coordinates (WGS84), a system in which the nominal 30 m pixel has variable dimensions (approximately 845 m² at the latitude of the study area). To ensure metric and geometric consistency in area, shape, and distance calculations, each layer was reclassified and reprojected once to the UTM SIRGAS 2000 Zone 23S coordinate reference system (EPSG:31983) using the nearest-neighbor method—appropriate for categorical data—onto a planar 30 m grid (900 m² per cell) shared across all years. Reprojection altered the area of dominant classes by less than 0.4% compared to geodesic area calculations on the original raster, generating no-data cells (0.8%) exclusively along the outer borders of the municipal boundary, which were excluded from metric computations.

  === Reclassification
    To enable an ecological analysis focused on the primary drivers of landscape modification, the original MapBiomas Collection 11 classes were reclassified into ten operational categories (@id-reassign).

    For structural, temporal, and counterfactual analyses of woody cover, native Forest Formation (MapBiomas ID 3) and Savanna Formation (MapBiomas ID 4) were unified into a single Native Arboreal Vegetation class.
    The classes wetland and swampy area (ID 11), grassland formation (ID 12), and rocky outcrop (ID 29) were grouped into the Grassland Formation class (ID 3).
    The Mosaic of Uses class (MapBiomas ID 21), which aggregates agricultural and livestock areas where the spatial scale of the Landsat sensor does not individualize targets, was merged into the Pasture class (ID 5). In the Paraopeba River basin and the regional ecotone, extensive cattle ranching with heterogeneous pastures and small subsistence plots constitutes the predominant form of this class, functioning structurally as an open matrix with low tree cover.
    The agricultural classes present in the original mapping (Soybean [ID 39], Other Temporary Crops [ID 41], and Other Perennial Crops [ID 48]) were unified into a single Agriculture class (ID 7).

    #id_reassign <id-reassign>

== Native arboreal vegetation dynamics analysis
  The analysis of temporal native arboreal cover dynamics followed the methodology proposed by #prose(<morales2026>), distinguishing pairwise transitions between successive intervals from the cumulative persistence trajectory across the entire historical series.

  Considering that native arboreal cover (combining native Forest and Savanna formations) is dynamic and remnants are at different successional stages, each pixel was initially classified in binary form ($1 = "arboreal", 0 = "non-arboreal"$). For each interval between a date $t_n$ and the preceding date $t_(n-1)$, three elementary pairwise events were defined:
  - *Stable arboreal cover:* pixels with native arboreal cover present in both $t_(n-1)$ and $t_n$ (@estavel);
  - *Arboreal gain:* pixels without native arboreal cover in $t_(n-1)$ that transitioned to arboreal cover in $t_n$ (@ganho);
  - *Arboreal loss:* pixels with native arboreal cover in $t_(n-1)$ that were cleared in $t_n$ (@perda).

  #event_stable <estavel>
  #event_gain <ganho>
  #event_loss <perda>

  To evaluate stand rejuvenation over four decades, 1985 ($t_0$) was established as the baseline year, considering 100% of the initial native arboreal cover as *persistent arboreal cover*. In subsequent years, persistent arboreal cover was tracked continuously (@floresta-persistente), corresponding to arboreal pixels that remained free of any clearing event since 1985. By exclusion, *regenerating arboreal cover* at $t_n$ encompasses all native arboreal cover originating from gains in any post-1985 interval (@floresta-regeneracao):

  #forest_persistent <floresta-persistente>
  #forest_regenerating <floresta-regeneracao>

  To determine whether clearing preferentially affects persistent old-growth or secondary remnants, arboreal loss at $t_n$ was stratified according to the pixel's history at $t_(n-1)$ (@perda-persistente and @perda-regeneracao):

  #persistent_loss <perda-persistente>
  #regenerating_loss <perda-regeneracao>

  Because absolute area loss depends on the pre-existing stock of each category, the relative loss rate of each category was calculated by dividing the loss observed during the interval by its respective available area at the beginning of the interval ($t_(n-1)$). Origin transitions of gained arboreal cover and destination transitions of lost arboreal cover were identified through spatial overlay of land-use and land-cover classes between $t_(n-1)$ and $t_n$. All calculations were performed using the _terra_ package (version 1.9-50) @hijmans2020 in R.

  === Annual Arboreal Cover Dynamics, Stand-Age Tracking, and Temporal Sensitivity
  To overcome the assumption of linear persistence inherent to five-year observation intervals and to detect short-lived clearing–regrowth cycles occurring within intermediate years, we analyzed the complete annual MapBiomas Collection 11 series from 1985 to 2025 (41 annual maps and 40 consecutive one-year transitions; full mathematical formulations are provided in Supplementary Material, Supplementary Methods, Eqs. S1–S14). All annual rasters were reclassified to merge native Forest and Savanna formations into a unified native arboreal vegetation class and reprojected onto the same 30 m UTM grid (EPSG:31983) prior to applying pairwise and cumulative transition equations.

  To quantify stand rejuvenation and post-clearing turnover at annual resolution, we tracked continuous vegetation stand age ($A_n$, in years) at the pixel level across the 41-year series (Supplementary Methods, Eq. S9). Pixels present in the baseline year ($t_0 = 1985$) were assigned an initial age of $A_0 = 1$. In each subsequent year $t_n$, stand age incremented by one year for surviving pixels ($A_n = (A_(n-1) + 1) dot C_n$, where $C_n in \{0, 1\}$ denotes native arboreal cover) and reset to zero upon any clearing event. Following @rosa2021, post-1985 regenerating cover was stratified into four stand-age cohorts (`1–5 yr`, `6–10 yr`, `11–20 yr`, and `> 20 yr`) alongside persistent cover maintained continuously since 1985 (@fig-rosa, Panel A).

  For every annual clearing event, we recorded stand age at the time of clearing ($A_(n-1) dot "Loss"_n$; Eq. S10) to isolate short-lived ephemeral regeneration cleared within $<= 5$ years of establishment (Eq. S11) and to compare annual stock-relative clearing rates ($"% yr"^(-1)$) between persistent and regenerating stands (Eqs. S12–S14; @fig-rosa, Panels B–C) @piffer2022. Finally, to test whether the pronounced clearing pulse during 1985–1990 disproportionately influenced cumulative rejuvenation estimates, we recalculated persistence and regeneration trajectories using 1990 as an alternative baseline ($t_0 = 1990$) across both five-year and annual time series.

== Functional structure analysis of native arboreal patches
  To characterize vegetation fragmentation and reorganization, patch-, class-, and landscape-level metrics were calculated with the _landscapemetrics_ package @landscapemetrics, defining patches using the eight-neighbor rule (queen's case, `directions = 8`).

  At the class level, we evaluated the number of patches (NP), total class area (AREA, in hectares), mean patch area (AREA_MN), and percentage of landscape (PLAND). Core area percentage of landscape (CPLAND) was computed using an edge depth of 30 m (1 cell). Shape complexity was quantified using the shape index (SHAPE; @patton1975). Spatial aggregation was measured using the aggregation index (AI; @he2000), the clumpiness index (CLUMPY; @mcgarigal2012), and mean contiguity (CONTIG_MN). At the landscape level, NP and AI were quantified.

  Native arboreal patches were categorized into five size classes (< 10 ha, 10–60 ha, 60–180 ha, 180–400 ha, and > 400 ha), adapting the stratification of @morales2026 to the ecological requirements of nectarivorous bats and small mammals of the Cerrado. Fragments < 10 ha and 10–60 ha act primarily as stepping stones and supplementary foraging resources; patches of 60–180 ha and 180–400 ha support partial home ranges and temporary roosts; and patches > 400 ha correspond to the scale of a complete home range for focal species such as _Glossophaga soricina_ (whose home ranges span 430 to 890 ha; @aguiar2014), constituting the structural refugia capable of sustaining viable resident populations.

  === Shape Complexity and Isolation
  The patch shape index quantifies the ratio between the observed perimeter and the perimeter of a square of equal area ($"SHAPE" = 0.25 dot p slash sqrt(a)$), equaling 1 for perfectly square patches and increasing progressively with irregularity and edge-effect potential @patton1975.

  The degree of isolation was evaluated using the Euclidean nearest-neighbor distance (ENN). Owing to the discrete 30 m grid, the minimum ENN between non-contiguous patches is 60 m (separation by one cell). To characterize proximity at the scale of daily pollinator movement, we evaluated mean ENN and the proportions of native arboreal patches having a neighbor within 100 m and within 200 m.

== Spatial contrast and topographically matched counterfactual analysis <sec-spatial-contrast>

  To test whether quilombola territorial governance buffers native arboreal vegetation against clearing and rejuvenation relative to the surrounding landscape, we partitioned the 148,092.03 ha study extent (`EPSG:31983`, 30 m planar grid) into five mutually exclusive spatial zones: (1) *Occupied Quilombo area* (`Ocupada`; 1,218.96 ha rasterized / 1,182 ha vector), representing the sector under effective traditional occupation and community management; (2) *Non-occupied CAR territory* (`CAR_nao_ocupada`; 11,327.04 ha), corresponding to the remaining area within the Rural Environmental Registry (CAR) perimeter still pending titling; (3) *Immediate buffer* (`Buffer_0_2km`; 11,547.81 ha), encompassing external lands within 0–2 km of the CAR boundary; (4) *Intermediate buffer* (`Buffer_2_5km`; 15,376.41 ha), spanning 2–5 km outside the CAR perimeter; and (5) *External matrix* (`Matriz_externa`; 108,621.81 ha), comprising the remainder of the two municipalities beyond 5 km. Zone polygons were rasterized onto the reference 30 m grid using boundary-inclusive cell assignment (`touches = TRUE`) with priority ordered from the occupied core outward so boundary cells were retained within the inner territorial units. Across all nine five-year dates (1985–2025), we quantified zonal land-use and land-cover composition (`PLAND`), cumulative persistent arboreal cover (present continuously since 1985), regenerating arboreal cover, and interval loss rates using the `terra` package @hijmans2020.

  Because topographic constraints can confound comparisons between traditional territories and surrounding agricultural lands @dearaujofonseca2025, we complemented the zonal descriptive trajectories with a covariate-matching analysis. We generated a systematic regular grid of 36,777 sample points ($approx 201 "m"$ spacing to mitigate fine-scale spatial autocorrelation) across the five zones, yielding 3,265 points inside the Quilombo CAR boundary (`373` in `Ocupada` and `2,892` in `CAR_nao_ocupada`) and 33,512 points in the external landscape (`Buffer_0_2km`, `Buffer_2_5km`, and `Matriz_externa`). At each point, we extracted elevation (m) and terrain slope (degrees) derived from a bilinearly resampled 30 m digital elevation model (`terra::terrain`), alongside five binary outcomes representing unified native arboreal cover (`Forest + Savanna`): arboreal cover in 2025, persistent arboreal cover across all nine dates (1985–2025), recent arboreal clearing between 2020 and 2025 (arboreal in 2020, non-arboreal in 2025), and cumulative arboreal loss between 1985 and 2025 (arboreal in 1985, non-arboreal in 2025).

  Using the `MatchIt` package in R, we performed 1:1 nearest-neighbor Mahalanobis matching without replacement between treated points inside the Quilombo CAR territory ($n = 3,265$) and external control points, enforcing a caliper of $0.5 "SD"$ on both elevation and slope. Covariate balance before and after matching was verified with the `cobalt` package using a standardized mean difference threshold of $|"SMD"| < 0.1$. For each outcome, we estimated the Average Treatment Effect on the Treated (ATT, in percentage points) as the difference in mean prevalence between matched treated and control units, assessing statistical significance via two-sided permutation tests (10,000 randomizations). Finally, to disentangle internal governance regimes masked by pooling the entire CAR polygon, we disaggregated descriptive outcomes and topographic profiles across three tenure tiers: the effectively occupied area (`Ocupada`), the non-occupied CAR sector (`CAR_nao_ocupada`), and the external landscape.

#[== Reconstruction of 3×3 m resolution land-use and land-cover maps using PlanetScope imagery
For Land-Use and Land-Cover classification at 3 m resolution, two classification models were tested: one supervised and one unsupervised. Both were applied to the same orthorectified surface reflectance image.
Both analyses were conducted using the Python machine learning library _scikit-learn_, version 1.9.0 @scikit-learn.
=== Random Forest Model
The Random Forest machine learning algorithm was employed for classification using the red, green, blue, near-infrared (NIR), red edge, green I, coastal blue, and yellow bands of the _SuperDove_ instrument, in addition to the NDVI, NDBI, and NDWI spectral indices.
=== Variational Bayesian Gaussian Mixture Model
An unsupervised classification model was applied using a Variational Bayesian Gaussian Mixture Model #abrev([_Variational Bayesian Gaussian Mixture Model_ - VBGMM]) @le2025.
] <projetos-paralelos>

#[ === InVEST Suite
  The InVEST model suite is a set of models for mapping and valuing ecosystem services.
  #figure(image("images/methods/InVEST_exclusion.png", width: 80%), caption: [InVEST models and preliminary evaluation.]) <fig-exclusion>
] <projetos-paralelos>

#[== Scenarios<cenarios>
  - Resilience to climate change;
  - How could land regularization change the scenario of the Pontinha Quilombola Territory?
  - Using the 1985 map as a baseline to measure a given process.
] <projetos-paralelos>
