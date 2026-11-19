# Analysis of `resultado_brutos.csv` (1985–2025)

Method reference: Morales & Valente (2026), *J. Biogeography* 53:e70272. Code: `analysis.R` (same folder). Tables: `t*.csv`. Figures: `f*.png`.

## 0. Data

| Item | Value |
|---|---|
| Dates | 1985, 1990, …, 2025 (9 snapshots, 5-year step; the paper uses 1986–2021, 8 snapshots) |
| Levels | class (8 metrics × 10 classes), landscape (`np`, `ai`), patch (`area`, `enn`, `shape`; 55,135 rows) |
| Total area | 148,091 ha (1,481 km²). The paper's basin is 1,549.75 km², so this is a different extent or clip. |
| Integrity | Σ`ca` is constant across years. Σ`pland` = 100. Σ patch area = `ca` (error 1e-11). Patch count = `np` in all class × year cells. |

Units: area in ha, ENN in m, `pland`/`ai` in %.

## 1. Land-cover composition (`pland`, % of landscape)

| Class | 1985 | 1990 | 2000 | 2010 | 2020 | 2025 | Δ 1985→2025 (ha) |
|---|---|---|---|---|---|---|---|
| Forest formation | 22.8 | 16.6 | 14.1 | 13.0 | 13.7 | 13.7 | **−13,429 (−39.8%)** |
| Savanna formation | 8.4 | 5.3 | 5.3 | 6.0 | 7.1 | 6.8 | −2,348 (−18.9%) |
| Grassland formation | 9.0 | 9.8 | 9.2 | 9.4 | 8.4 | 7.6 | −1,940 (−14.6%) |
| Silviculture | 0.5 | 1.7 | 3.2 | 5.9 | 8.7 | 8.7 | **+12,014 (×15.9)** |
| Pasture | 55.8 | 63.1 | 64.2 | 61.2 | 56.4 | 56.5 | +958 (+1.2%) |
| Perennial crop | 0.005 | – | 0.015 | 0.002 | 0.35 | 0.61 | +895 |
| Annual crop | 0.12 | 0.08 | 0.48 | 1.25 | 1.98 | 2.45 | +3,453 (×21) |
| Urban | 2.4 | 2.4 | 2.3 | 2.0 | 2.0 | 2.2 | −318 (−8.9%) |
| Mining | 0.02 | 0.23 | 0.50 | 0.65 | 0.65 | 0.70 | +1,004 (×30) |
| Water | 0.93 | 0.87 | 0.71 | 0.68 | 0.63 | 0.73 | −289 (−21%) |

Main points:

- **Pasture is the matrix, but it is not shrinking much overall.** It jumps +10,758 ha between 1985 and 1990 and peaks at 96,605 ha in 1995. It then declines to 83,649 ha in 2025, which is −13.4% from the peak but +1.2% over the whole series. The paper reports a 33.8% pasture decline. This dataset does not reproduce that figure, so the pasture class definition probably differs from the paper's (see §6).
- **Silviculture is the main land-use change.** It grew ×16 (808 → 12,822 ha), with the fastest growth in 2005–2015 (+3,100 ha per 5 years) and a plateau after 2020 (−71 ha in 2020–2025). It is now larger than the savanna class.
- **Annual crops, perennial crops and mining are small but accelerating.** Perennial crop went from 8 ha to 903 ha, mostly after 2015.
- **The native-vegetation sum shows a strong 1985→1990 drop and then an apparent stability.**

| Native vegetation | 1985 | 1990 | 1995 | 2000 | 2005 | 2010 | 2015 | 2020 | 2025 |
|---|---|---|---|---|---|---|---|---|---|
| Forest + savanna (ha) | 46,165 | 32,331 | 28,413 | 28,819 | 28,864 | 28,146 | 30,081 | 30,930 | 30,389 |
| Forest + savanna (% of landscape) | 31.2 | 21.8 | 19.2 | 19.5 | 19.5 | 19.0 | 20.3 | 20.9 | 20.5 |

From 1995 onward the forest + savanna share stays in a 19–21% band. This is the same "apparent stability at ≈20%" described in the paper, which suggests the paper's "forest" corresponds to classes 1 + 2 here (inference). The 1985–1995 collapse (−17,750 ha) is not in the paper's narrative.

## 2. Forest formation: configuration (class-level)

| Metric | 1985 | 1990 | 2000 | 2010 | 2020 | 2025 | Trend |
|---|---|---|---|---|---|---|---|
| `np` | 2,438 | 2,272 | 2,293 | 2,378 | 2,539 | 2,510 | ↓ then ↑ (+10.5% since 1990) |
| `area_mn` (ha) | 13.8 | 10.8 | 9.1 | 8.1 | 8.0 | 8.1 | ↓ then flat |
| `ai` (%) | 88.1 | 86.8 | 85.3 | 83.9 | 83.9 | 83.8 | monotonic ↓ |
| `clumpy` | 0.846 | 0.841 | 0.828 | 0.816 | 0.813 | 0.813 | monotonic ↓ |
| `contig_mn` | 0.566 | 0.570 | 0.563 | 0.563 | 0.554 | 0.561 | ≈ flat |
| `cpland` (%) | 15.9 | 11.0 | 8.9 | 7.8 | 8.2 | 8.2 | ↓ then flat |

- `ai` and `clumpy` fall in every interval (Spearman ρ = −0.98 and −1.00, n = 9, so descriptive only). **Forest has become less aggregated throughout the series, even after its area stabilised.**
- Since 1990, `np` has risen (ρ = +0.98) while `area_mn` has fallen. This is the signature of subdivision and creation of small patches, not of consolidation.
- 2010→2025 is the one period of recovery: forest area +1,080 ha (+5.6%). `np` also rose (+5.5%), and `ai` and `clumpy` did not recover. The gain is therefore in new small patches, not in infilling or connecting existing ones.
- `cpland` (core-area-like share of the landscape) is a poor indicator here because it simply follows area.

Other classes (see `f2_class_metrics.png`):

- **Savanna.** `ai` fell to 78.3 in 1995 and has risen to 81.1 since. `np` fluctuates (1,079–1,502) and `area_mn` has recovered from 5.8 to 7.7 ha. Its trends are not significant (p > 0.3).
- **Grassland.** `np` collapsed 1,631 → 518 (−68%), with `area_mn` rising 8 → 25 ha (2015). This looks like consolidation or conversion of small grassland patches, in contrast to forest.
- **Silviculture.** `ai` rose 88.9 → 94.4 and `np` rose 55 → 296. These are large, compact stands.
- **Urban.** `np` fell 431 → 182 while `area_mn` doubled (8.3 → 17.9 ha). This is coalescence of urban patches.
- **Water.** `np` rose 413 → 608 and `area_mn` fell 3.3 → 1.8 ha (many small water bodies). `ca` hit a minimum in 2015 (814 ha).

## 3. Forest formation: patch size classes (paper thresholds)

Number of patches and share of forest area, by size class:

| Class | n 1985 | n 2025 | % patches 1985 → 2025 | % forest area 1985 | 2000 | 2010 | 2025 |
|---|---|---|---|---|---|---|---|
| <10 ha | 2,119 | 2,170 | 86.9 → 86.5 | 12.6 | 18.7 | 22.2 | 21.5 |
| 10–50 ha | 226 | 265 | 9.3 → 10.6 | 14.2 | 26.5 | 27.1 | 28.1 |
| 50–100 ha | 46 | 40 | 1.9 → 1.6 | 9.3 | 11.7 | 15.7 | 13.7 |
| 100–400 ha | 36 | 31 | 1.5 → 1.2 | 22.2 | 28.8 | 24.8 | 25.5 |
| **>400 ha** | **11** | **4** | 0.45 → 0.16 | **41.6** | 14.2 | 10.2 | 11.2 |

- **The very large patches were largely lost.** Between 1985 and 2010, >400 ha patches fell from 11 to 3, and the area they held from 14,040 to 1,967 ha (−86%). After 2010 they recovered slightly (4 patches, 2,269 ha).
- The **largest forest patch shrank from 3,436 ha (LPI 2.32%) in 1985 to 785 ha (0.53%) in 2025**. The top-10 patches held 40.2% of forest area in 1985 and 18.5% in 2025.
- Because the big patches fragmented, forest area moved into small and medium classes. The <10 ha class holds 21.5% of forest area (12.6% in 1985), and 10–50 ha holds 28.1% (14.2%).
- Patch counts are stable. <10 ha patches make up 86–87% of all patches in every year, matching the paper's 84–88%.
- **Shape (SHAPE_MN).** Within each size class it is almost constant, and it rises with patch size (<10 ha: 1.64; 10–50: 2.6; 50–100: 3.3; 100–400: 4.0–4.6; >400: 6.4–8.1). The paper's mean values for >400 ha patches are higher (10–13), probably because it merges forest and savanna into one class. Forest area-weighted shape fell 5.5 → 3.4, i.e. the large, complex patches were replaced by simpler ones.
- **Isolation (ENN).**
  - Mean ENN of <10 ha patches rose from 141 m (1985) to a peak of 173 m (2000) and then fell to 160 m (2025). It is still higher than in 1985.
  - The share of forest patches within ≤200 m of a neighbour fell from 80.7% (1985) to 71.2% (2000) and recovered to 75.7% (2025). That is lower than in 1985.
  - ≤100 m: 55.3% → 42.9% (2005) → 46.4%.
  - The ENN of >400 ha patches is at the floor value (57.65 m, 2 pixels) in all years.
  - The paper reports a "gradual decrease" of ENN in small classes. Here ENN decreases after ~2000 but has not returned to the 1985 level.

Savanna (`t2_savanna_size_classes.csv`): there is only one >400 ha patch (1985, 409 ha). Since then the 100–400 ha class has grown from 9 to 13 patches and from 11.8% to 20.6% of savanna area. The 10–50 ha class holds ~35–43% of area. Savanna has been consolidating while forest has not.

## 4. Landscape level

`np` fell from 7,020 (1985) to 5,714 (1995). It then rose steadily to 6,434 (2025), +12.6% since 1995. `ai` rose from 89.8 to 92.0 (1995–2005) and has declined to 90.9 since. Landscape-wide, the matrix became more patchy again after 2005, with silviculture, annual crops and forest patches adding new patches.

## 5. Synthesis

1. **Phase 1 (1985–1995): large native-vegetation loss.** Forest −11,570 ha, savanna −6,180 ha. Pasture (+13,900 ha) and silviculture (+3,700 ha) expand. The biggest forest patches are subdivided.
2. **Phase 2 (1995–2010): slow forest loss and fragmentation without large area change.** Forest −2,940 ha, `np` stable, `ai`/`clumpy` keep falling. Large patches keep shrinking.
3. **Phase 3 (2010–2025): partial recovery.** Forest +1,080 ha, savanna +1,163 ha, grassland −2,567 ha. Silviculture takes +4,120 ha, pasture −6,950 ha. New forest is mainly small patches, so aggregation does not improve for forest (`ai` flat), while isolation improves slightly (ENN, % patches ≤200 m).

The main message is the same as the paper's. A flat forest percentage (≈ 19–21% for forest + savanna since 1995) hides continued structural change. The pattern here differs in direction from the paper's in one respect: in this dataset forest aggregation (`ai`, `clumpy`) declines and the large-patch share of forest area shrinks, while the paper reports increasing aggregation and a recovery of the >400 ha class to 33.5%. Possible reasons are in §6.

## 6. Caveats and recommended checks

1. **Forest and savanna are separate classes.** The paper merges forest and cerradão into one "native forest" class before computing patches. Here, classes 1 and 2 are analysed separately, so touching forest and savanna patches are split. This inflates patch counts, lowers area and shape of the largest patches, and probably explains the different >400 ha and SHAPE results. **Recommendation:** merge 1 + 2 and recompute patch metrics for a like-for-like comparison with the paper.
2. **The 1985→1990 step is very large** (forest −27%, savanna −37%, pasture +13%, mining ×10). The paper's series starts in 1986 and shows ~0.7% variation in forest cover until 2011. Check a 1985→1990 transition matrix, and annual maps 1985–1990, to see whether this is real change or a classification discontinuity in the first years of the MapBiomas series. It drives most of the 1985–2010 declines in forest area, `ai` and >400 ha patches. All trends computed over 1985–2025 inherit this.
3. **Different data or reclassification from the paper.** Total area (1,481 vs 1,550 km²), pasture trajectory (+1.2% here vs −33.8% there) and silviculture share (8.7% vs 11.7%) all differ. Pasture, agriculture and mosaic classes may have been mapped differently. Document the reclassification used.
4. **Very small classes give unreliable metrics.** Perennial crop has a single 7.8 ha patch in 1985 and is absent (NA) in 1990 and 1995. Its `ai`/`clumpy` values are degenerate (e.g., 97.6 in 1985, 67.2 in 2010). Mining and annual crop in 1985–1995 (≤ 15–39 patches) are also unstable. Do not interpret these trends.
5. **Plausible classification noise.** Urban area decreases 3,580 → 2,840 ha (1985–2005) and then rises. Urban cover rarely shrinks, so mixed-pixel noise or mining/urban confusion is possible. The water minimum in 2015 coincides with the 2014–2016 drought in SE Brazil (hypothesis, not tested).
6. **Resolution and ENN.** Minimum patch area is 0.0831 ha (≈ 28.8 m pixel), and the minimum ENN is 57.65 m (2 pixels). ENN medians therefore take a few discrete values (57.65, 64.46, 81.53, 115.3 m …). Prefer means and the share of patches below a threshold over medians.
7. **No transition or connectivity results are in the CSV.** Persistent vs regenerating forest, forest gain/loss events, graph PC, subnetworks and hotspots cannot be derived from these data. They need the rasters (`rasters_proj`) and Graphab. The claim of "rejuvenation" or "turnover hidden behind stability" is therefore not tested here. It is only consistent with the observed np/area/ai pattern.
8. **n = 9 time points.** Spearman values are descriptive. They are strongly shaped by the 1985 point (for forest `np`, ρ = +0.73 over 1985–2025 and +0.98 over 1990–2025).
9. **Class-level `np` includes 8-neighbour merging only if configured in the landscapemetrics call.** Confirm the neighbourhood rule (4 vs 8) used when the metrics were computed, since it directly changes `np`, `ai`, ENN and size-class counts.

## 7. Suggested next steps

1. Merge classes 1 + 2 and rerun the patch analysis (§3) for direct comparison with the paper.
2. Build the 1985→1990 (and each later) transition matrix, and test whether to start the series at 1990.
3. Compute forest gain/loss/stable per interval (paper Eq. 1–3), then persistent vs regenerating forest.
4. If a connectivity analysis is planned, use a 200 m threshold as in the paper (or a sensitivity range of 50–500 m) in Graphab.
