# Data study: *Eudrilus eugeniae* (Kinberg, 1867), African nightcrawler

Prepared 17 Dec 2026 for `entries/Eudrilus_eugeniae/`. Records: `data/new_species/Eudrilus_eugeniae_extracted.csv` (24 rows).

## 1. Taxonomy and ecology

| Item | Value | Source |
|---|---|---|
| Family | Eudrilidae (no Eudrilidae in AmP yet) | — |
| Ecological category | epigeic compost worm | ViljRein1989 |
| Distribution | West African origin; cultured throughout the tropics; climate code A | ViljRein1989; ViljRein1992 |
| Reproduction | obligately amphimictic hermaphrodite: isolated worms lay infertile cocoons; cocoons laid within 24 h of copulation | ViljRein1989 |
| Embryos per cocoon | 2.7 ± 0.14 per hatched cocoon (2.14 over all incubated cocoons; max 5) | ViljRein1989 |
| Temperature range | no survival < 12 °C; all dead within 50 d at ≥ 30 °C; growth fastest at 29 °C; maturation and cocoon output best at 22–25 °C | ViljRein1992 (abstract) |
| Moisture | clitellate worms at 80–82%, juveniles at 77.5–79% moisture | ViljRein1990 |

## 2. Search log

| Source | Query / action | Screened | Included |
|---|---|---|---|
| AdvanDEB knowledge base | "Eudrilus eugeniae life cycle growth cocoon" | 10 passages | 0 with data (abstract records only) |
| Google Drive | full-text search for "Eudrilus" in PDFs | about 50 PDFs | 0 primary; Edwards & Arancon 2022 book (over the 10 MB connector limit, not read) |
| Web search | "Eudrilus eugeniae Domínguez Edwards Ashby 2001 …"; "Viljoen Reinecke 1992 temperature requirements …"; "Eudrilus eugeniae growth temperature 20 25 30 °C …"; "Reinecke Viljoen Saayman 1992 …" | 40 hits | 5 records |
| WebFetch | core.ac.uk scans of ViljRein1989 and ViljRein1990 (text extraction); NIES Japan abstract pages; BVS abstract; Rothamsted repository record | 8 pages | 4 sources |
| Cloud browser | core.ac.uk scan of ViljRein1989, to see Figs 1–3 | 1 | **blocked**: human-verification page (not attempted) |

## 3. Extracted data

| AmP label | Value | Unit | T | n | Source, location | Status | In entry |
|---|---|---|---|---|---|---|---|
| ab | 16.6 ± 0.38 (9–27) | d | 25 | 88 | ViljRein1989, Results, Fig. 4 | verified (text) | yes |
| tp | ~45 (40–50); clitellum first at 25–30 d | d | 25 | — | ViljRein1989 | verified | yes |
| am | ~300 (weight loss, cocoons stop after 270–300 d) | d | 25 | — | ViljRein1989 | verified | yes, weight 0.2 |
| Ww0 | 16.99 ± 0.36 | mg | 25 | 210 | ViljRein1989 | verified | yes (2.7 eggs) |
| Wwb | 6.2 ± 0.35 | mg | 25 | 95 | ViljRein1989 | verified | yes |
| Ww50 | 6.2 + 50 × 34.3 = 1721 (derived) | mg | 25 | — | ViljRein1989 (mean growth 0–50 d) | derived from text | yes, weight 0.5 |
| Wwi | 4133.6 ± 118.3 at 250 d | mg | 25 | — | ViljRein1989 | verified | yes |
| Wwi singles / groups | 4294.8 / 2136.4 at 185 d | mg | 25 | — | ViljRein1989 | verified | fact |
| Ri | 1.3 ± 0.1 cocoons/d (peak 1.65) × 2.7 | embryos/d | 25 | — | ViljRein1989 | verified | yes (3.51) |
| hatching success | 84 | % | 25 | 88 | ViljRein1989 | verified | no |
| growth and cocoons vs T | cocoons only at 30 °C (0.9/wk) and 22.7–27.3 °C (1.5/wk) in 16 wk; maturity at about 1 g | mixed | 25–40 | — | J. Environ. Biol. 22:213–217 (2001), abstract | **authors not shown; abstract inconsistent** | no |

The draft's TODO "check cocoon rate" is resolved: 1.3 cocoons/worm/d is the mean in the text, 1.26 the fitted line, 1.65 the peak.

## 4. Figures still to digitise

- ViljRein1989 Fig. 1 (mean weight vs age, 0–275 d, 25 °C), Fig. 2 (singly vs group-reared, 0–220 d), Fig. 3 (cocoons/worm/d vs age, 70–300 d). Open scan: core.ac.uk/download/478464994.pdf.
- ViljRein1990 Figs 3–5 (growth and cocoons at different moistures).

## 5. Data gaps

- Full texts not reached: ViljRein1992 (growth at several temperatures — the best source for T_A, T_L, T_H), Reinecke & Viljoen 1993 (Eur. J. Soil Biol. 29:29–34, density), Domínguez, Edwards & Ashby 2001 (Pedobiologia 45:341–353, population dynamics).
- No respiration or feeding data.

## 6. Recommended experiments

1. Growth and cocoon production from hatching at 18, 22, 25, 28 and 31 °C on one manure (T_A, T_L, T_H).
2. Individual tW to the plateau (the entry now rests on one derived weight at 50 d).
3. Respiration vs weight at 25 °C.
