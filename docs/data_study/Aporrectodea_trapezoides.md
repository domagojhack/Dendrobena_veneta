# Data study: *Aporrectodea trapezoides* (Dugès, 1828)

Prepared 17 Dec 2026 for `entries/Aporrectodea_trapezoides/`. Records: `data/new_species/Aporrectodea_trapezoides_extracted.csv` (21 rows).

## 1. Taxonomy and ecology

| Item | Value | Source |
|---|---|---|
| Family | Lumbricidae; *A. caliginosa* species complex (two lineages; most forms parthenogenetic) | FernAlmo2012 |
| Ecological category | endogeic | FernNovo2010 |
| Distribution | Mediterranean origin, peregrine: Europe, N Africa, the Americas, Australia (dominant in dry pastures of SE Australia and Tasmania) | FernNovo2010; Garn1994 |
| Reproduction | parthenogenetic: no sperm in spermathecae of 40 field adults; isolated worms laid viable cocoons all year | FernNovo2010 |
| Embryos per cocoon | 1.67 ± 0.59 (59% single, 38% twins) | FernNovo2010 |
| Dormancy | summer aestivation (5–25% of clitellate field worms) | FernNovo2010; Garn1994 |

## 2. Search log

| Source | Query / action | Screened | Included |
|---|---|---|---|
| AdvanDEB knowledge base | "Aporrectodea trapezoides parthenogenetic life cycle cocoon" | 10 passages | 0 with data (only reference-list hits) |
| Google Drive | full-text search "trapezoides" | about 50 PDFs | Fernández et al. 2012 (phylogeny), Garnsey 1994 (field phenology), Lowe & Butt 2005 (culture review, no data for this species), Holmstrup et al. 1991 (Tab for *A. caliginosa*, *A. rosea*, *A. chlorotica*, *D. octaedra*; not this species) |
| Web search | "Aporrectodea trapezoides temperature cocoon incubation growth laboratory Baker South Australia" | 10 hits | 1 primary (FernNovo2010, ucm.es copy), Baker et al. 1993 (abstract, no numbers) |
| WebFetch | ucm.es PDF of FernNovo2010 (text); docta.ucm.es record (restricted); CSIRO abstract | 3 | 1 |
| Cloud browser | ucm.es PDF for Fig. 1 | 2 attempts | **timed out** |

## 3. Extracted data (all FernNovo2010, 16 °C, field soil 25% moisture, dried cow manure 1%)

| AmP label | Value | Unit | n | Location | Status | In entry |
|---|---|---|---|---|---|---|
| Ww0 | 33 ± 8 | mg | 244 | Results | verified (text) | yes (1.67 eggs) |
| ab | 41.9 ± 9.6 (incl. +7 d correction for 15 d collection interval) | d | 147 | Results | verified | yes |
| Wwb | 14.7 ± 6 (1.1–32.7) | mg | 37 | Results | verified | yes |
| tW (phase means) | 0.101 at 60 d; 2.745 at 285 d; 3.307 from 345 d | g | 37 | Results | verified | yes (with Wwb at 0 d) |
| tp | 142–165 (midpoint 153.5) | d | 37 | Results | verified | yes |
| Wwp | 1.005 ± 0.172 | g | 37 | Results | verified | yes |
| Wwi | 3.307 ± 0.695 | g | 37 | Results | verified | yes |
| am | > 490 (100% survival) | d | 37 | Results | verified (lower bound) | yes, weight 0.1 |
| R, lab isolated | 4.16 ± 1.49 | cocoons/15 d | 20 | Results/Table 1 | verified | yes (× 1.67) |
| R, lab groups of 3 | 2.44 ± 1.71 | cocoons/15 d | 20 | Results | verified | no |
| R, field-origin isolated / grouped | 1.60 / 1.31 | cocoons/15 d | 20 / 60 | Results | verified | no |
| hatching success | 87 | % | 244 | Results | verified | no |

Note on the citation: Fernández et al. 2012 list FernNovo2010 as *Pedobiologia* 53: **255**–259; the
article PDF and the UCM repository give 295–299. The entry uses 295–299.

## 4. Figures still to digitise

- FernNovo2010 Fig. 1: mean weight every 15 d for 490 d (n = 37, ± SE). Open copy:
  www.ucm.es/data/cont/docs/581-2013-12-15-Fernandezetal2010.pdf (timed out from here).
- FernNovo2010 Fig. 2: instantaneous growth rate (derived from Fig. 1; not needed).

## 5. Data gaps

- No temperature series (T_A fixed at the *A. caliginosa* value, 7976 K). Holmstrup et al. 1991 give Tab for *A. caliginosa* only.
- No respiration; life span only as a lower bound.
- Reproduction is strongly density- and origin-dependent (lab-reared isolated worms lay 2.6× more than field-origin worms).

## 6. Recommended experiments

1. Cocoon incubation at 5, 10, 15, 20 °C (Tab) and growth at 2–3 temperatures.
2. Respiration of aestivating vs active worms.
3. Long-term survival (> 2 yr).
