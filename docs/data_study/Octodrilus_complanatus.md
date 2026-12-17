# Data study: *Octodrilus complanatus* (Dugès, 1828)

Prepared 17 Dec 2026 for `entries/Octodrilus_complanatus/`. Records: `data/new_species/Octodrilus_complanatus_extracted.csv` (12 rows).

## 1. Taxonomy and ecology

| Item | Value | Source |
|---|---|---|
| Family | Lumbricidae | — |
| Ecological category | large anecic (deep-burrowing) species of grasslands and pastures; abundant in maize fields of NW Spain | MonrAira2007 |
| Distribution | southern Europe and North Africa | MonrAira2007 |
| Reproduction | amphimictic hermaphrodite; cocoons start 34 ± 3 d after mating; 1 hatchling per cocoon | MonrAira2007 |
| Seasonality | field adults in summer have undeveloped ovaries and empty spermathecae (reproductive arrest) | MonrAira2007 |

## 2. Search log

| Source | Query / action | Screened | Included |
|---|---|---|---|
| AdvanDEB knowledge base | "Hormogaster elisae Octodrilus Pontoscolex corethrurus life history"; `get_document` W2057402628 | 10 passages | 1 abstract (MonrAira2007) |
| Web search | "Octodrilus complanatus life cycle Monroy 2007 growth cocoons per year incubation 66 days Comptes Rendus Biologies" | 10 hits | 1 open-access full text |
| WebFetch | comptes-rendus.academie-sciences.fr PDF (text) | 1 | 1 |
| Cloud browser | same PDF, page 2, Fig. 1 screenshot at 4× | 1 | Fig. 1 digitised |

## 3. Extracted data (all MonrAira2007, 20 ± 2 °C, field soil + cow manure ad libitum, single worms)

| AmP label | Value | Unit | n | Location | Status | In entry |
|---|---|---|---|---|---|---|
| Ww0 | 92 ± 4 (6.9 × 4.8 mm) | mg | 30 | Results | verified | yes |
| ab | 66 ± 2 (50–70) | d | 30 | Results | verified | yes |
| hatching success | 55 | % | — | Results | verified | no |
| Wwb | 82 ± 3 (60–100) | mg | 30 | Results | verified | yes |
| tp | 150 | d | 30 | Results | verified | yes |
| Wwp | 6.1 ± 0.2 | g | 30 | Results | verified | yes |
| Wwi | 8.2 ± 0.2 (from 210 d) | g | 30 | Results | verified | yes |
| growth rate | 43.9 ± 1.8 before, 27.6 ± 2.8 after maturity | mg/d | 30 | Results | verified | no |
| Ri | 0.82 ± 0.14 cocoons/worm/week (abstract: 52/yr) | — | — | Results; abstract | verified, **internally inconsistent** | yes (0.82/wk) |
| tW | 16 points, 0–225 d every 15 d | g | 30 | Fig. 1 | digitised | yes |

Digitising Fig. 1: screenshot at 4× magnification; y ticks every 64 px per g, x positions at the
category centres; symbol centre = midpoint of the dark vertical run (symbol plus symmetric error bar).
Checks against the text: 0.99 vs 1.03 g at 75 d, 6.12 vs 6.1 g at 150 d, 8.14 vs 8.2 g at 210 d.
The 0 d symbol merges with the x axis; the text hatchling mass (82 mg) is used there.
Values: `data/new_species/digitised/MonrAira2007_Fig1_growth.csv`.

The text also says "5.1 ± 0.2 g of weight in 75 days" for the rapid phase, which conflicts with
the figure (5.1 g is reached at about 130 d); the figure was used.

## 4. Data gaps

- No life span, no temperature series, no respiration.
- Only one population and one food.

## 5. Recommended experiments

1. Growth and cocoon production at 10, 15 and 20 °C (the authors themselves call for this; the species' natural optimum is likely below 20 °C).
2. Survival cohort for life span (expected several years).
3. Cocoon incubation vs temperature.
