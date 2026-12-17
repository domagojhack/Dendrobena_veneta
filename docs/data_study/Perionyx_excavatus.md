# Data study: *Perionyx excavatus* Perrier, 1872, oriental compost worm (blue worm)

Prepared 17 Dec 2026 for `entries/Perionyx_excavatus/`. Records: `data/new_species/Perionyx_excavatus_extracted.csv` (19 rows).

## 1. Taxonomy and ecology

| Item | Value | Source |
|---|---|---|
| Family | Megascolecidae (no Megascolecidae in AmP yet) | — |
| Ecological category | epigeic compost worm | HallRein1990 |
| Distribution | tropical and subtropical Asia; used in tropical vermiculture | HallRein1990 |
| Reproduction | hermaphrodite; mating not required: isolated worms lay viable cocoons (40% hatching vs 63% in batches), suggesting parthenogenesis or selfing and possibly a switch between modes | ReinHall1989; HallRein1990 |
| Embryos per cocoon | 1 as a rule (4 twins and 1 triplet in 300 cocoons) | HallRein1990 |
| Temperature | incubation time falls with temperature between 28 and 32 °C | BhatChau2002 (abstract) |

## 2. Search log

| Source | Query / action | Screened | Included |
|---|---|---|---|
| AdvanDEB knowledge base | "Perionyx excavatus growth reproduction temperature"; `get_document` W318557686 | 10 passages | 1 abstract (HallRein1990, DOI confirmed) |
| Web search | "Perionyx excavatus growth reproduction temperature life cycle cocoon incubation days weight maturity"; "Edwards Dominguez Neuhauser 1998 …"; "Reinecke Viljoen Saayman 1992 …"; "Bhattacharjee Chaudhuri 2002 …" | 40 hits | 4 records |
| WebFetch | core.ac.uk scan of HallRein1990 (text extraction of all 6 tables); Springer abstract of ReinHall1989; NIES abstract pages; BVS abstract of BhatChau2002 | 6 | 3 |

## 3. Extracted data (HallRein1990, cattle manure, 76–83% moisture, 25 °C)

| AmP label | Value | Unit | n | Location | Status | In entry |
|---|---|---|---|---|---|---|
| ab | 18.7 ± 0.26 (batches); 20.4 ± 1.34 (singles) | d | 300 cocoons | Table 4 | verified (text) | yes (batches) |
| fraction clitellate vs age | 19.1% at 17 d, 55.3% at 20 d, 91.5% at 28 d, 100% at 45 d | % | 47 | Table 1 | verified | no (could support tp) |
| tp | ~21 d (abstract); first cocoon 24 d | d | — | Abstract; Results | verified | yes (21) |
| tN, batches | 26 points, 19–200 d; 314.2 at 200 d | cocoons/worm | batches of 5 | Table 2 | verified | yes |
| tN, singles | 10 points, 29–110 d; 103.2 at 110 d | cocoons/worm | singles | Table 3 | verified | yes, weight 0 |
| tW, batches | 84.4 (20 d) … 539.8 mg (210 d), 6 ages | mg | 28–72 | Table 5 | verified | yes |
| tW, singles | 104.6 (29 d) … 622.2 mg (250 d), 7 ages | mg | 6–15 | Table 6 | verified | yes (f_s) |
| Ww0 | 2.3 mg (parents 20 d) to 3.3 mg (250 d); 2.9 mg at 130 d | mg | 4–134 | Tables 5–6 | verified | yes (2.9) |
| Wwi | 622.2 (singles, 250 d); 539.8 (batches, 210 d) | mg | 9; 28 | Tables 5–6 | verified | yes (622) |
| Wwb | regression on cocoon mass only | — | — | Fig. 1 | not accessible | no |

Table check: the tables come from a text extraction of the scan, not from an image. They are
internally consistent (each cumulative value is the previous one plus the interval count; the
"cocoons/worm/day" column equals cumulative count / age, e.g. 314.2/200 = 1.57). That column is a
lifetime average from hatching, not an adult rate; the adult rate implied by the increments is
1.5–2.5 cocoons/worm/d between 60 and 130 d. Compare against the scan once before submission.

## 4. Figures still to digitise

- HallRein1990 Fig. 1 (hatchling mass vs cocoon mass) → Wwb.
- Figs 2–3 (cocoon mass vs worm mass) are summarised by Tables 5–6.

## 5. Data gaps

- Temperature: Reinecke, Viljoen & Saayman 1992 (SBB 24:1295–1307) and Edwards, Domínguez & Neuhauser 1998 (BFS 27:155–161, growth and reproduction on organic wastes at several temperatures) not accessed.
- No life span, no respiration.

## 6. Recommended experiments

1. Hatchling mass of individually incubated cocoons (Wwb).
2. Growth and cocoon production at 15, 20, 25, 30 °C.
3. Paired vs isolated rearing with genotyping of offspring (reproduction mode and its effect on kap_R).
