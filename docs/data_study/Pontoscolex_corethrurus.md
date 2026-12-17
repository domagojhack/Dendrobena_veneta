# Data study: *Pontoscolex corethrurus* (Müller, 1857)

Prepared 17 Dec 2026. Stretch species: a minimal entry was created in `entries/Pontoscolex_corethrurus/`
because ab, tp, two weights and a reproduction rate exist in verifiable sources. Most values come
from abstracts and a review table, so the entry is a starting point. Records:
`data/new_species/Pontoscolex_corethrurus_extracted.csv` (16 rows).

## 1. Taxonomy and ecology

| Item | Value | Source |
|---|---|---|
| Family | Rhinodrilidae (formerly Glossoscolecidae); no Rhinodrilidae in AmP | — |
| Ecological category | endogeic, geophagous; peregrine and invasive in disturbed tropical soils | BaroLave1999 |
| Distribution | tropical American origin, now pantropical (climate code A) | BaroLave1999 |
| Reproduction | parthenogenetic; one hatchling per cocoon | BaroLave1999; BuchBrow2011 |
| Taxonomic caveat | cryptic species complex (lineages differ); record origin of every data set | Bart 2018 thesis (AdvanDEB passage) |
| Temperature | growth about twice as fast at 25 as at 20 °C; reproduction only above 23 °C (Lavelle et al. 1987, cited) | BaroLave1999 |

## 2. Search log

| Source | Query / action | Screened | Included |
|---|---|---|---|
| AdvanDEB knowledge base | "Pontoscolex corethrurus cocoon incubation growth artificial soil laboratory" | 10 passages | 3 abstracts (Zool. Res. 2008 moisture/temperature; rubber-plantation soils 2014; Bart 2018 thesis on cryptic species) |
| Web search | "Pontoscolex corethrurus life cycle tropical artificial soil Pedobiologia 2011 …"; "… cocoon production rate per adult per year incubation hatchlings laboratory Lavelle"; "… hatchling weight cocoon weight maturity weeks …" | 30 hits | 4 sources |
| WebFetch | dissem.in and Embrapa BDPA records of BuchBrow2011; Embrapa conference abstract (BuchBrow2010); AGRIS record; core.ac.uk text of BaroLave1999; HAL Sorbonne (blocked) | 6 | 3 |

## 3. Extracted data

| AmP label | Value | Unit | T (°C) | n | Source, location | Status | In entry |
|---|---|---|---|---|---|---|---|
| ab | 34 | d | 19.8 ± 4.1 | 96 cocoons | BuchBrow2011 abstract | abstract | yes |
| Wwb | 0.052 (1.9 cm) | g | 19.8 | — | BuchBrow2010 conference abstract | abstract | yes, weight 0.5 |
| tp | 8 months; all fed worms mature by week 44 | — | 19.8 | 24/treatment | BuchBrow2011 abstract | abstract | yes (243 d) |
| W at week 44 | 0.72 (10 g manure), 0.59–0.61 (5 g) | g | 19.8 | 24/treatment | BuchBrow2011 abstract | abstract | yes (Wwi 0.72) |
| fecundity | 27; 25; 67.5 | cocoons/adult/yr | n/r | — | BaroLave1999 Table 3.2b | text extraction; column clear | yes (67.5, T assumed 25, weight 0.5) |
| cocoon mass, incubation | 28.5–38.6 mg; 34–40 d | — | — | — | BaroLave1999 Table 3.2b | **column mapping uncertain** | no |
| adult weight (field) | 0.6–1.25 | g | field | — | BaroLave1999 Table 3.2a | text extraction | comment |
| generation time | 3.5–4 months (Mexico, India); 19 months at 22 °C mean annual T (Brazil) | — | field | — | BaroLave1999 | text extraction | discussion |

## 4. Still needed

- BuchBrow2011 full text: growth curves for 4 diets over 50 weeks (to digitise), cocoon production in tropical artificial soil.
- Lavelle et al. 1987 (original of the 67.5 cocoons/yr and of the temperature effect).
- Bhattacharjee & Chaudhuri 2002 (J. Biosci. 27:283–294): incubation and fecundity at 28–32 °C (abstract only).

## 5. Recommended experiments

Individually reared cohorts at 20, 25 and 28 °C in one soil, with genotyped (COI) founders:
growth to the plateau, age at clitellum, cocoon mass, incubation, cocoons per adult.
