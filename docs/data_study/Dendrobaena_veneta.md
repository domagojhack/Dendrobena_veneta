# Data study: *Dendrobaena veneta* (Rosa, 1886)

Prepared 17 Dec 2026 for the AmP entry in `entries/Dendrobaena_veneta/`. This study adds to the
earlier review (`earthworm_amp_review/review.md`, §3 and §5), which covered the core literature and
the fixes listed in `entries/CHANGES.md`. Records: `data/new_species/Dendrobaena_veneta_extracted.csv`
(39 earlier records + 15 new ones).

## 1. Taxonomy and ecology

| Item | Value | Source |
|---|---|---|
| Family | Lumbricidae | — |
| Synonyms | *Eisenia veneta*, *Eisenia hortensis* (commercial "European nightcrawler"; strain names unverified) | JageRein2006 |
| Ecological category | epigeic to epi-endogeic; lives in litter and organic debris (manure heaps, compost) | JageRein2006; MuyiRein1994 |
| Reproduction | obligately amphimictic hermaphrodite; mostly 1 hatchling per cocoon (1.02–1.2) | ViljRein1991, 1992; FayoMich1997 |
| Distribution and climate | European (natural habitat mean about 15 °C, per ViljRein1991); cultured worldwide | ViljRein1991 |
| Moisture optimum | about 75% substrate moisture (15 °C) | MuyiRein1994 (abstract) |

## 2. Search log (this round)

| Source | Query / action | Screened | Included |
|---|---|---|---|
| AdvanDEB knowledge base | `search_documents("earthworm")`; `search_literature("Dendrobaena veneta Eisenia veneta respiration growth temperature")` | 10 earthworm documents, 10 passages | 0 new data (Hobbelen & van Gestel 2007 only cite Fayolle 1997) |
| User's Google Drive | full-text search for the 7 target species; listing of three earthworm literature folders (about 70 PDFs) | about 70 titles | Jager, Reinecke & Reinecke 2006 (PDF, `Jager_et_al_2006.pdf`) |
| Web search | "Dendrobaena veneta oxygen consumption respiration rate body mass temperature earthworm" | 10 hits | 0 (no respiration data for this species; Kiss et al. 2021 checked, not relevant) |
| Repo PDFs (`papers/`) | Fayolle 1997 Figs 3–4; Viljoen 1992 Figs 2–3 rendered at 100–400 dpi | 4 figures | 2 digitised (Fayolle Figs 3, 4) |

## 3. New data extracted

| AmP label | Value | Unit | T (°C) | Food | n | Source, location | Status |
|---|---|---|---|---|---|---|---|
| `tN_ps25/20/15/10` | 8 points each, 42–189 d; 85.9 / 82.4 / 58.4 / 9.5 at 189 d | cocoons/worm (× 1.02 → embryos) | 25, 20, 15, 10 | paper sludge | 7 × 5 worms | FayoMich1997 Fig. 3 | digitised from repo PDF (400 dpi); 189 d values match the text (85/82/58/9) |
| `tN_hm25/20/15/10` | 6 points each, 83–189 d; 46.1 / 31.8 / 31.8 / 4.6 at 189 d | cocoons/worm | 25, 20, 15, 10 | horse manure + peat | 7 × 5 | FayoMich1997 Fig. 4 | digitised; 10 °C matches text (4); **15 and 20 °C curves overlap and their symbols could not be told apart**, so both carry the mean of the two traced lines |
| `tN_J5_25`, `tN_J5_15` | every 5 d, 40–200 d; 44.7 and 24.8 at 200 d | cocoons per clitellate worm (× 1.1 / 1.2) | 25, 15 | cattle manure | 5 × 5 worms | JageRein2006 Fig. 2 | read exactly from the PDF's vector graphics |
| `tN_J10_25`, `tN_J10_15` | every 5 d; 23.1 at 175 d and 14.2 at 200 d | as above | 25, 15 | cattle manure | 2 × 10 worms | JageRein2006 Fig. 2 | exact; weight 0 (density effect) |
| T_A (DEB fit) | 2810 (5 worms), 3870 (10 worms) | K | 15–25 | cattle manure | — | JageRein2006 Table 1 | discussion point |
| Lp (vol. length) | 8.57 (5 worms) vs 9.88 mm (10 worms) | mm | — | — | — | JageRein2006 Table 1 | discussion point |
| Rm | 0.406 vs 0.306 | cocoons/d | 20 (ref) | — | — | JageRein2006 Table 1 | discussion point |
| Wwb | 23 mg, SD 5.2 (day-old hatchlings) | mg | 25/15 | — | — | JageRein2006 §2.1 | confirms ViljRein1991 Wwb_25 |

How the Fayolle curves were read: pages rendered at 400 dpi; axis ticks located by pixel counting
(7.96 px per cocoon); means taken as the midpoint between the two error-bar caps or the symbol
centre. Where the 20 and 25 °C paper-sludge lines overlap (104–166 d), the two line traces were
followed 20–35 px left and right of each time point and extrapolated to it; left and right
extrapolations agreed within 0.2 cocoons. Scripts: `tools/digitise/fay_runs.py`, `fay_lines.py`,
`jager2006_fig2.py`.

## 4. Changes to the entry

- 12 new `tN` data sets, predicted by integrating `reprod_rate` along von Bertalanffy growth from
  birth (subfunction `N_cum` in `predict_Dendrobaena_veneta.m`), with the food-specific f.
- `TN_ps` (189 d points) kept but set to weight 0, because the same values are now inside the curves.
- Discussion points D7 (Jager's T_A) and D8 (density effect); DOI added to JageRein2006.
- COMPLETE 3 → 3.3.

## 5. Figures still to digitise

- ViljRein1991 Fig. 2 and ViljRein1992 Fig. 2: fraction of worms non-clitellate, pre-clitellate and
  clitellate vs age (hatched area charts; the pattern boundaries need manual tracing).
- ViljRein1992 Fig. 3 (cocoon rate vs age) is superseded by JageRein2006 Fig. 2 (same data, cumulative).

## 6. Data gaps

- Respiration (JO vs weight and temperature): none found for *D. veneta*.
- Life span: none (entry uses a guess).
- Ingestion and assimilation: none.
- Gut-voided weights and dry/wet ratio from primary sources: the 12.8% dry matter is a secondary citation.

## 7. Recommended experiments

1. O₂ consumption of gut-voided worms of 3–4 sizes at 10, 15, 20 and 25 °C (pins [p_M] and T_A independently of growth).
2. Individually reared cohorts from hatching at 3 temperatures on one food, weighed weekly to the plateau, with clitellum stage and cocoons per individual (separates density effects from temperature).
3. Starvation weight-loss curves (reserve capacity, needed for QPLAST behaviour modules).
4. Survival cohorts for life span.
