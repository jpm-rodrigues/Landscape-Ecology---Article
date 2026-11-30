// =============================================================================
// Supplementary Results — Standalone Typst Document
// Compile directly via:
//   typst compile "dissertação/chapters/material suplementar/Tables and images.typ"
// =============================================================================
#set math.equation(numbering: "(S1)", supplement: [Eq. S])

#set document(
  title: "Supplementary Results",
)

#set page(
  paper: "a4",
  margin: 2.5cm,
  numbering: "S1",
  number-align: right,
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: luma(110))
      _Supplementary Results_
      #h(1fr)
      #counter(page).display("S1")
    ]
  },
)

#set text(  size: 10.5pt,
  lang: "en",
)

#set par(
  justify: true,
  leading: 0.65em,
  first-line-indent: 1.2em,
)

#set heading(numbering: "S1.1.")
#show heading: it => {
  set par(first-line-indent: 0pt)
  v(0.6em)
  it
  v(0.3em)
}

#set figure(supplement: [Fig. S])
#show figure.caption: it => {
  set text(size: 9pt)
  set par(justify: true, first-line-indent: 0pt, leading: 0.55em)
  it
}

// =============================================================================
// Content
// =============================================================================


= Supplementary Methods

== Annual Arboreal Cover Dynamics, Stand-Age Tracking, and Temporal Sensitivity

Five-year observation intervals assume linear persistence between successive mapping dates and cannot detect short-lived clearing–regrowth cycles occurring within intermediate years @piffer2022. To evaluate temporal sensitivity and quantify stand rejuvenation at annual resolution, we analyzed the complete annual MapBiomas Collection 11 time series from 1985 to 2025 ($N = 41$ annual maps and $40$ consecutive one-year transitions). All annual rasters were reclassified to merge native Forest and Savanna formations into a unified native arboreal vegetation class and reprojected onto the same planar 30 m UTM SIRGAS 2000 Zone 23S grid (EPSG:31983; $900 " m"^2$ cell area) used in the five-year workflow. All raster algebra operations were implemented in R using the _terra_ package @hijmans2020.

=== Pairwise Transitions and Cumulative Persistence

For each annual time step $t_n$ ($n in \{1, 2, dots, 40\}$), native arboreal cover was represented as a binary raster $C_n in \{0, 1\}$, where $C_n = 1$ denotes native arboreal vegetation (Forest + Savanna) and $C_n = 0$ denotes non-arboreal land cover. Because $C_n$ takes only binary values, pixel-wise multiplication operates as a logical `AND` operator, partitioning each consecutive annual transition ($t_(n-1) -> t_n$) into three mutually exclusive events @morales2026:

$ "Stable"_n = C_(n-1) dot C_n $ <eq-s-stable>

$ "Gain"_n = (1 - C_(n-1)) dot C_n $ <eq-s-gain>

$ "Loss"_n = C_(n-1) dot (1 - C_n) $ <eq-s-loss>

where $"Stable"_n = 1$ identifies pixels maintaining arboreal cover across both consecutive years (@eq-s-stable), $"Gain"_n = 1$ identifies non-arboreal pixels ($1 - C_(n-1) = 1$) transitioning to arboreal cover at $t_n$ (@eq-s-gain), and $"Loss"_n = 1$ identifies arboreal pixels ($C_(n-1) = 1$) cleared between $t_(n-1)$ and $t_n$ (@eq-s-loss).

To distinguish long-term undisturbed cover from secondary regrowth across the four-decade series, all arboreal pixels present in the baseline year ($t_0 = 1985$) were initialized as *persistent arboreal cover* (@eq-s-pers0). In every subsequent year $t_n$, persistent cover was updated recursively (@eq-s-persn) so that only pixels remaining continuously arboreal without any clearing interruption since $t_0$ were retained. By complement, *regenerating arboreal cover* at $t_n$ encompasses all arboreal pixels originating from at least one post-$t_0$ gain event (@eq-s-regenn):

$ "Persistent"_0 = C_0 $ <eq-s-pers0>

$ "Persistent"_n = "Persistent"_(n-1) dot C_n $ <eq-s-persn>

$ "Regenerating"_n = C_n dot (1 - "Persistent"_n) $ <eq-s-regenn>

Because every pixel cleared during $t_(n-1) -> t_n$ ($"Loss"_n = 1$) belonged either to the persistent stock or to the regenerating stock at $t_(n-1)$, total annual clearing was partitioned completely into persistent loss (@eq-s-persloss) and regenerating loss (@eq-s-regenloss):

$ "Persistent Loss"_n = "Loss"_n dot "Persistent"_(n-1) $ <eq-s-persloss>

$ "Regenerating Loss"_n = "Loss"_n dot (1 - "Persistent"_(n-1)) $ <eq-s-regenloss>

This formulation ensures that clearing of older secondary stands (established in any prior interval $t_k$ with $0 < k < n - 1$) is fully accounted for within regenerating loss rather than left unassigned.

=== Continuous Stand-Age Tracking and Ephemeral Clearing

To characterize vegetation rejuvenation and secondary turnover dynamics @rosa2021, we tracked continuous stand age $A_n$ (in years) at the pixel level across the 41-year series. Baseline arboreal pixels in 1985 were assigned an initial age of $A_0 = C_0$, and in each subsequent annual step, stand age incremented by one year for surviving arboreal pixels and reset to zero immediately upon clearing (@eq-s-age):

$ A_n = (A_(n-1) + 1) dot C_n $ <eq-s-age>

In each observation year $t_n$, post-1985 regenerating cover ($"Regenerating"_n = 1$) was stratified into four stand-age cohorts (`1–5 yr`, `6–10 yr`, `11–20 yr`, and `> 20 yr`) alongside persistent cover maintained continuously since 1985.

For every annual clearing event, stand age at the time of clearing ($A_("loss", n)$) was obtained by intersecting the preceding year's stand-age raster with the current clearing mask (@eq-s-ageloss). Short-lived, ephemeral clearing–regrowth cycles cleared within five years of establishment ($"Loss"_(<= 5 "yr", n)$)—which remain undetectable under five-year sampling—were isolated using the indicator rule in @eq-s-ephemeral:

$ A_("loss", n) = A_(n-1) dot "Loss"_n $ <eq-s-ageloss>

$ "Loss"_(<= 5 "yr", n) = cases(
  1 & "if " 1 <= A_("loss", n) <= 5,
  0 & "otherwise"
) $ <eq-s-ephemeral>

=== Stock-Relative Clearing Rates and Baseline Sensitivity

Because the standing area of persistent cover declines monotonically over time while regenerating cover expands, absolute area cleared ($"km"^2 "yr"^(-1)$) does not directly reflect clearing vulnerability. To compare turnover intensity across stand histories on a standardized per-capita basis @piffer2022, annual stock-relative clearing rates ($% "yr"^(-1)$) were calculated by dividing the area cleared in each category during $t_(n-1) -> t_n$ by its respective standing area at $t_(n-1)$ (@eq-s-ratepers and @eq-s-rateregen):

$ R_("pers", n) = frac("Area"("Persistent Loss"_n), "Area"("Persistent"_(n-1))) times 100 $ <eq-s-ratepers>

$ R_("regen", n) = frac("Area"("Regenerating Loss"_n), "Area"("Regenerating"_(n-1))) times 100 $ <eq-s-rateregen>

In addition, the relative contribution of persistent and regenerating stands to total annual clearing ($P_("pers", n) + P_("regen", n) = 100\%$) was computed as:

$ P_("pers", n) = frac("Area"("Persistent Loss"_n), "Area"("Loss"_n)) times 100, quad P_("regen", n) = frac("Area"("Regenerating Loss"_n), "Area"("Loss"_n)) times 100 $ <eq-s-share>

Finally, to test whether the pronounced clearing pulse between 1985 and 1990—and potential classification uncertainty during the earliest Landsat years—disproportionately influenced cumulative rejuvenation estimates, we re-executed @eq-s-pers0 through @eq-s-regenloss using 1990 as an alternative baseline ($t_0 = 1990$) for both the five-year ($1990$–$2025$, $7$ intervals) and annual ($1990$–$2025$, $35$ transitions) time series.
#pagebreak()

= Supplementary Results
== Direct land-use destinations of cleared native arboreal vegetation stratified by stand history (1985–2025)
Conversion of native arboreal cover across the Pontinha landscape is overwhelmingly driven by expansion into agropastoral land uses @fig-supp-loss-destinations . Pasture represents the single dominant destination across all historical cohorts, absorbing between 70.9% and 87.9% of cleared arboreal cover per 5-year transition window. Industrial silviculture (commercial _Eucalyptus_ plantations) constitutes the second largest direct conversion trajectory, accounting for up to 24.5% of cleared areas, particularly along persistent old-growth forest boundaries. Stratification by stand history demonstrates a functional dichotomy in land-use drivers: the clearing of secondary regenerating stands operates primarily as short-term pasture fallow cycling (ephemeral vegetation cleared within 1–5 years of establishment), whereas the loss of persistent old-growth vegetation represents permanent structural conversion to extensive cattle grazing and commercial forestry. Minor destinations (< 5% combined) include herbaceous-shrub vegetation, urban infrastructure, small-scale mining, and agricultural fields.
#figure(
  image("/chapters/images/en/forest_loss_destinations_by_history_clean.png", width: 100%),
  caption: [
    *Annual arboreal loss destinations by stand history (1986–2025).* Stacked bars show annual converted area ($"km"^2$) for (A) all arboreal loss, (B) persistent arboreal stands present since 1985, and (C) secondary regenerating stands established post-1985. Minor destination classes (urbanized area, mining, and water) are grouped as _Other_.
  ],
) <fig-supp-loss-destinations>

== Temporal Distribution of Patch Shape Complexity <sec-s-shape>

Across all nine quinquennial dates (1985–2025), patch shape complexity (`SHAPE`) scaled positively with arboreal patch-size class (@fig-s-shape). Fragments `< 10 ha` ($n = 1,932$--$2,101$) exhibited narrow, right-skewed distributions clustered near compact configurations ($mu = 1.6$--$1.7$, $"Md" = 1.6$, $"SD" = 0.4$). Intermediate classes showed progressively broader distributions, averaging $mu = 2.5$--$2.7$ ($"Md" = 2.4$--$2.6$, $"SD" = 0.8$--$0.9$, $n = 257$--$307$) in `10–60 ha` and $mu = 3.3$--$3.9$ ($"Md" = 3.4$--$3.6$, $"SD" = 1.0$--$1.2$, $n = 45$--$76$) in `60–180 ha`, whereas `180–400 ha` patches ($n = 16$--$22$) simplified gradually from $mu = 4.6$ ($"Md" = 4.6$) in 1985 to $mu = 3.8$--$3.9$ ($"Md" = 3.6$--$3.8$) in 2015–2025. Patches `> 400 ha` ($n = 8$--$19$) displayed the highest shape irregularity and within-class dispersion ($mu = 5.5$--$7.6$, $"Md" = 5.0$--$8.4$, $"SD" = 2.1$--$3.6$), with broad, occasionally bimodal curves reflecting elongated composite remnants constrained by drainage networks and topography.

#figure(
  image("/chapters/images/en/shape_ridges.png", width: 95%),
  caption: [Temporal distribution of the dimensionless shape index (`SHAPE`) across unified native arboreal vegetation patch-size classes, 1985–2025. Annotations indicate the mean ($mu$), median ($"Md"$), standard deviation ($"SD"$), and patch count ($n$) for each size class and year.]
) <fig-s-shape>

== Covariate Balance and Counterfactual Effect Estimates <sec-s-matching>

Prior to covariate matching, sample points within the Pontinha Quilombo CAR perimeter ($n = 3,265$; `373` in `Ocupada` and `2,892` in `CAR_nao_ocupada`) were situated at lower elevations ($"SMD" = -1.650$) and gentler slopes ($"SMD" = -0.277$) than candidate external control points ($n = 33,512$). Using 1:1 nearest-neighbor Mahalanobis matching without replacement with a $0.5 "SD"$ caliper, all $3,265$ treated points were paired with external controls (`1,747` in `Matriz_externa`, `1,078` in `Buffer_0_2km`, and `440` in `Buffer_2_5km`), eliminating topographic imbalance across both elevation ($695.4 plus.minus 27.0 "m"$ vs. $695.4 plus.minus 27.1 "m"$; $|"SMD"| = 0.0002$) and terrain slope ($3.53 plus.minus 2.86 degree$ vs. $3.54 plus.minus 2.86 degree$; $|"SMD"| = 0.0005$).

Across the $3,265$ matched sample pairs (@fig-s-matching-effects), evaluating the pooled CAR perimeter revealed no statistically significant buffering effect relative to topographically matched external lands for 2025 unified native arboreal cover ($24.10%$ vs. $22.85%$; $"ATT" = +1.26 "pp"$, displayed as $+1.3 "pp"$; $p = 0.2376$), persistent arboreal cover continuously present since 1985 ($13.94%$ vs. $13.08%$; $"ATT" = +0.86 "pp"$, displayed as $+0.9 "pp"$; $p = 0.3244$), or recent 2020–2025 arboreal clearing ($2.21%$ vs. $1.81%$; $"ATT" = +0.40 "pp"$, displayed as $+0.4 "pp"$; $p = 0.2802$). Conversely, cumulative 1985–2025 arboreal loss was significantly higher inside the pooled CAR boundary ($27.41%$ vs. $19.82%$; $"ATT" = +7.60 "pp"$, displayed as $+7.6 "pp"$; $p < 0.0001$), reflecting extensive historical conversion within the untitled `CAR_nao_ocupada` sector. (Note that the top two rows in @fig-s-matching-effects yield identical estimates because native Forest and Savanna formations were unified into a single arboreal class prior to sampling.)

#figure(
  image("/chapters/images/en/matching_effect_plot_annual.png", width: 95%),
  caption: [Nearest-neighbor Mahalanobis matching estimates of Quilombo CAR territory effects (ATT, percentage points) on arboreal cover, persistence, and deforestation across $3,265$ matched sample pairs.]
) <fig-s-matching-effects>

// =============================================================================
// Embedded Standalone Bibliography
// =============================================================================

#v(1em)
#bibliography(
  bytes("
    @manual{hijmans2020,
      title = {terra: Spatial Data Analysis},
      author = {Hijmans, Robert J.},
      year = {2026},
      note = {R package},
      url = {https://rspatial.org/}
    }
    @unpublished{morales2026,
      title = {Four Decades of Arboreal Habitat Rejuvenation and Structural Simplification in a Cerrado--Atlantic Forest Transition},
      author = {Morales, J. P.},
      year = {2026},
      note = {Main manuscript}
    }
    @article{piffer2022,
      title = {Turnover rates of regenerated forests challenge restoration efforts in the Brazilian Atlantic Forest},
      author = {Piffer, Pedro R. and Rosa, Marcos R. and Tambosi, Leandro R. and Metzger, Jean Paul and Uriarte, Mar{\\'i}a},
      journal = {Environmental Research Letters},
      volume = {17},
      number = {4},
      pages = {045009},
      year = {2022},
      doi = {10.1088/1748-9326/ac5713}
    }
    @article{rosa2021,
      title = {Hidden destruction of older forests threatens Brazil's Atlantic Forest and challenges restoration programs},
      author = {Rosa, Marcos R. and Brancalion, Pedro H. S. and Crouzeilles, Renato and Tambosi, Leandro R. and Piffer, Pedro R. and Lenti, Felipe E. B. and Hirota, M{\\'a}rcia and Santiami, Edson and Metzger, Jean Paul},
      journal = {Science Advances},
      volume = {7},
      number = {4},
      pages = {eabc4547},
      year = {2021},
      doi = {10.1126/sciadv.abc4547}
    }
  "),
  title: "springer-basic-author-date",
  style: "apa",
)
