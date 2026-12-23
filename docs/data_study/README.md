# Earthworm data studies for new and revised AmP entries (Dec 2026)

One file per species in this folder; extracted records in `data/new_species/<Species>_extracted.csv`;
entries in `entries/<Species>/`. Nothing has been estimated: every entry was only evaluated once at
its start values (`tools/smoke_test.m`, all `info = 1`). Estimation is for the user's own servers.

Verification labels used throughout: **verified** (value read in the full text), **digitised** (read
from a figure we could see), **derived** (simple arithmetic on reported values), **abstract**,
**secondary** (cited from another work), **unverified**.

## 1. Comparison of key traits

Values as used in the entries (means). Temperatures differ between studies; compare rates only after
temperature correction. Ww0 is the whole cocoon; embryos per cocoon in brackets.

| Species | Family | Ecol. category | Reproduction | T (°C) | Ww0 (mg) | Wwb (mg) | Wwp (g) | Wwi (g) | ab (d) | tp (d) | am (d) | R (embryos/d) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| *Dendrobaena veneta* | Lumbricidae | epigeic | amphimictic | 25 (15–25) | 28.4 (1.02) | 23.9 | 1.10 | 2.31 | 42.1 (25 °C); 71 (15 °C) | 65 (25 °C) | no data | 0.31 (25 °C) |
| *Eudrilus eugeniae* | Eudrilidae | epigeic | amphimictic | 25 | 17.0 (2.7) | 6.2 | ≤ 2 | 4.13 | 16.6 | 45 | ~300 | 3.51 |
| *Aporrectodea trapezoides* | Lumbricidae | endogeic | parthenogenetic | 16 | 33 (1.67) | 14.7 | 1.005 | 3.31 | 41.9 | 153 | > 490 | 0.46 |
| *Octodrilus complanatus* | Lumbricidae | anecic | amphimictic | 20 | 92 (1) | 82 | 6.1 | 8.2 | 66 | 150 | no data | 0.117 |
| *Perionyx excavatus* | Megascolecidae | epigeic | amphimictic, uniparental possible | 25 | 2.9 (1) | no data | ~0.13 | 0.62 | 18.7 | 21 | no data | 1.1 (lifetime mean), 1.5–2.5 (adult) |
| *Hormogaster elisae* | Hormogastridae | endogeic | amphimictic | 15–18 | 120 (1) | 149 | 3.9 | 6.2 | 135 (15 °C); 90 (18 °C) | 484 | 1110 | 0.0058 |
| *Pontoscolex corethrurus* | Rhinodrilidae | endogeic | parthenogenetic | ~20 (R: 25 assumed) | 28–39 (1), mapping unverified | 52 | — | 0.72 | 34 | 243 | no data | 0.18 |
| *Lampito mauritii* (round 3) | Megascolecidae | top-soil endogeic | amphimixis assumed | 30 (ab 29.7) | 20.6 (1.67) | no data | no data | 0.99 | 14.9 (15–68 in other sources) | 89 | no data | 0.074 (30 °C) |
| *Allolobophora chlorotica* (round 3) | Lumbricidae | endogeic | amphimictic | 15 (5–20) | no data | 7 (digitised) | no data | > 0.41 | 59 (15 °C); 34–418 at 20–5 °C | 84 (15 °C) | no data | 0.049 (15 °C, secondary) |

## 2. Data sufficiency ranking

Round-3 species are slotted in by COMPLETE (ties share a rank). Screening of further species: `screening_round3.md`.

| Rank | Species | COMPLETE | Univariate data in entry | Main gap |
|---|---|---|---|---|
| 1 | *D. veneta* | 3.3 | 12 tW, 12 tN (4 T × 2 foods + 2 densities), Tab, Ttp × 2, TR × 2 | respiration, life span |
| 2 | *P. excavatus* | 2.5 | tW (batches, singles), tN (batches; singles weight 0) | Wwb, temperature |
| 3 | *O. complanatus* | 2.3 | tW (16 points, digitised) | temperature, life span |
| 4 | *A. trapezoides* | 2.3 | tW (4 phase means from text) | Fig. 1 growth curve, temperature |
| 5 | *E. eugeniae* | 2.0 | none (one derived weight at 50 d) | Figs 1–3 of ViljRein1989; ViljRein1992 temperature data |
| 6 | *H. elisae* | 2.0 | none (ab at 2 temperatures) | growth curve, rearing temperature |
| 4 | *L. mauritii* (round 3) | 2.3 | tW at 5 temperatures (digitised, 0–90 d from 1-wk juveniles) | Wwb; conflicting ab; J. Environ. Biol. 2007 full text |
| 6 | *A. chlorotica* (round 3) | 2.0 | Tab (4 T), TR (3 T, secondary), tW on 2 foods (digitised) | Ww0, Wwi; Butt 1997 primary text |
| 7 | *P. corethrurus* | 1.5 | none | full text of BuchBrow2011; primary reproduction data |

The quickest gains: digitising ViljRein1989 Figs 1–3 (open scan; needs a human to pass the
core.ac.uk check) and FernNovo2010 Fig. 1 (open copy on ucm.es) would each add a growth curve; the
Viljoen & Reinecke 1992 and Reinecke et al. 1992 temperature papers would add T_A, T_L, T_H for
*E. eugeniae* and *P. excavatus*.

## 3. What these data allow for a comparative DEB paper

- **Phylogenetic spread.** With the 9 AmP earthworms (6 Lumbricidae genera), the set adds four
  families of Crassiclitellata that AmP lacks (Eudrilidae, Megascolecidae, Hormogastridae,
  Rhinodrilidae), spanning both main clades (Lumbricoidea and Megascolecoidea/Eudriloidea).
- **Ecological categories.** Epigeic compost worms (*D. veneta*, *E. eugeniae*, *P. excavatus*,
  plus AmP *E. fetida*, *E. andrei*, *D. octaedra*), endogeic (*A. trapezoides*, *H. elisae*,
  *P. corethrurus*, AmP *A. caliginosa*, *O. cyaneum*) and anecic (*O. complanatus*, AmP *L. terrestris*,
  *A. longa*). The traits separate clearly: epigeics hatch in 17–42 d, mature in 3–9 weeks and lay
  0.3–3.5 embryos/d; endogeics and anecics take 34–135 d to hatch, 5–16 months to mature and lay
  0.006–0.5 embryos/d. This is the r–K gradient of the literature; once estimated, it can be read off DEB parameters
  (kap, [p_M], E_Hp, [E_G]).
- **Egg investment.** Among species with a verified cocoon mass, relative cocoon size (Ww0/Wwi) ranges
  from 0.4% (*E. eugeniae*, *P. excavatus*) to 2% (*H. elisae*); *P. corethrurus* may be far higher
  (hatchling 7% of adult mass) if its unverified cocoon mass of 28–39 mg holds; multi-embryo cocoons (*E. eugeniae* 2.7, *A. trapezoides* 1.67)
  need the egg-per-cocoon convention used here.
- **Reproduction mode.** Two obligate parthenogens (*A. trapezoides*, *P. corethrurus*; kap_R = 0.95)
  and one facultatively uniparental species (*P. excavatus*) allow a test of the kap_R convention
  (is the halving for hermaphrodites supported by the estimated reproduction rates?).
- **Temperature.** Usable temperature series exist for *D. veneta* (growth, maturation, incubation and
  cumulative cocoons at 10–25 °C; JageRein2006 T_A 2810–3870 K vs 4000–5400 K from incubation and
  maturation) and *H. elisae* (incubation only, about 11 000 K). AmP *A. caliginosa* and *L. terrestris*
  carry upper boundaries. A comparison of T_A and T_H between epigeic compost worms (tropical
  *E. eugeniae* with no survival < 12 °C vs temperate *D. veneta*) is possible once the 1992 South
  African temperature papers are read.
- **Ecological roles (QPLAST link).** Cast production (*H. elisae* 3.34 g dry casts per g per d),
  aestivation thresholds (*H. elisae*, *A. trapezoides*) and moisture optima (*D. veneta* 75%,
  *E. eugeniae* 80%) are not AmP data types but are the parameters a behaviour-DEB module needs.
- **Limits.** Most data sets are single studies at one temperature and one food; wet weights include
  gut content; densities and culture vessels differ; several values come from abstracts. A comparative
  paper should state these, weight the entries accordingly, and use the COMPLETE score as a covariate.

## 4. Sources that could not be accessed

| Source | Why it matters | Status |
|---|---|---|
| Viljoen & Reinecke 1989, Figs 1–3 (core.ac.uk scan) | *E. eugeniae* tW and cocoon curves | scan behind a human-verification page; text read |
| Fernández et al. 2010, Fig. 1 (ucm.es) | *A. trapezoides* tW, 490 d | timed out twice; docta.ucm.es copy restricted; text read |
| Viljoen & Reinecke 1992 (SBB 24:1345) | *E. eugeniae* T_A, T_L, T_H | abstract only |
| Reinecke, Viljoen & Saayman 1992 (SBB 24:1295) | *E. eugeniae*, *P. excavatus*, *E. fetida* temperature | abstract only |
| Edwards, Domínguez & Neuhauser 1998 (BFS 27:155) | *P. excavatus* growth and reproduction | not accessed |
| Domínguez, Edwards & Ashby 2001 (Pedobiologia 45:341) | *E. eugeniae* biology | not accessed (no abstract online) |
| Reinecke & Viljoen 1993 (EJSB 29:29) | *E. eugeniae* density | not accessed |
| Buch et al. 2011 (Pedobiologia 54S:S19) | *P. corethrurus* growth curves | abstract only |
| Lavelle et al. 1987; Bhattacharjee & Chaudhuri 2002 | *P. corethrurus* reproduction and temperature | secondary / abstract only |
| Edwards & Arancon 2022 book (user's Drive) | compilation tables | over the 10 MB connector limit |

## 5. Combined reference list

1. Barois I., Lavelle P., Brossard M., Tondoh J., Martinez M.A., Rossi J.P., Senapati B.K., Angeles A., Fragoso C., Jimenez J.J., Decaëns T., Lattaud C., Kanyonyo J., Blanchart E., Chapuis L., Brown G., Moreno A. (1999). Ecology of earthworm species with large environmental tolerance and/or extended distributions. In: Lavelle P., Brussaard L., Hendrix P. (eds) Earthworm Management in Tropical Agroecosystems. CABI, pp. 57–85. [verified, text extraction]
2. Bhattacharjee G., Chaudhuri P.S. (2002). Cocoon production, morphology, hatching pattern and fecundity in seven tropical earthworm species – a laboratory-based investigation. J. Biosci. 27:283–294. [verified full text, round 3; DOI not verified]
3. Buch A.C., Brown G.G. (2010). Life cycle and development of *Pontoscolex corethrurus* in tropical artificial soil. Abstract, 9th Int. Symp. Earthworm Ecology, Xalapa. [abstract]
4. Buch A.C., Brown G.G., Niva C.C., Sautter K.D. (2011). Life cycle of *Pontoscolex corethrurus* (Müller, 1857) in tropical artificial soil. Pedobiologia 54S:S19–S25. doi:10.1016/j.pedobi.2011.07.007. [abstract; author list from Embrapa record, initials only, may be incomplete]
5. Díaz Cosín D.J., Hernández P., Trigo D., Fernández R., Novo M. (2009). Algunos aspectos del ciclo biológico del endemismo ibérico *Hormogaster elisae* … en cultivos de laboratorio. Bol. R. Soc. Esp. Hist. Nat. Sec. Biol. 103:49–56. [verified]
6. Díaz Cosín D.J., Ruiz M.P., Ramajo M., Gutiérrez M. (2006). Is the aestivation of the earthworm *Hormogaster elisae* a paradiapause? Invertebr. Biol. 125:250–255. doi:10.1111/j.1744-7410.2006.00057.x. [verified]
7. Domínguez J., Edwards C.A., Ashby J.E. (2001). The biology and population dynamics of *Eudrilus eugeniae* in cattle waste solids. Pedobiologia 45:341–353. [citation only]
8. Edwards C.A., Domínguez J., Neuhauser E.F. (1998). Growth and reproduction of *Perionyx excavatus* as factors in organic waste management. Biol. Fertil. Soils 27:155–161. [citation only]
9. Fayolle L., Michaud H., Cluzeau D., Stawiecki J. (1997). Influence of temperature and food source on the life cycle of the earthworm *Dendrobaena veneta*. Soil Biol. Biochem. 29:747–750. doi:10.1016/S0038-0717(96)00023-5. [verified PDF]
10. Fernández R., Novo M., Gutiérrez M., Almodóvar A., Díaz Cosín D.J. (2010). Life cycle and reproductive traits of the earthworm *Aporrectodea trapezoides* (Dugès, 1828) in laboratory cultures. Pedobiologia 53:295–299. doi:10.1016/j.pedobi.2010.01.003. [verified, text]
11. Fernández R., Almodóvar A., Novo M., Simancas B., Díaz Cosín D.J. (2012). Adding complexity to the complex … *Aporrectodea caliginosa* species complex. Mol. Phylogenet. Evol. 64:368–379. [verified PDF]
12. Garnsey R.B. (1994). Seasonal activity and aestivation of lumbricid earthworms in the midlands of Tasmania. Aust. J. Soil Res. 32:1355–1367. [verified PDF]
13. Hallatt L., Reinecke A.J., Viljoen S.A. (1990). Life cycle of the oriental compost worm *Perionyx excavatus*. S. Afr. J. Zool. 25:41–45. doi:10.1080/02541858.1990.11448187. [verified, text]
14. Holmstrup M., Østergaard I.K., Nielsen A., Hansen B.T. (1991). The relationship between temperature and cocoon incubation time for some lumbricid earthworm species. Pedobiologia 35:179–184. [verified PDF; no target species]
15. Jager T., Reinecke S.A., Reinecke A.J. (2006). Using process-based modelling to analyse earthworm life cycles. Soil Biol. Biochem. 38:1–6. doi:10.1016/j.soilbio.2005.04.009. [verified PDF]
16. Lowe C.N., Butt K.R. (2005). Culture techniques for soil dwelling earthworms: a review. Pedobiologia 49:401–413. [verified PDF; no target-species data]
17. Monroy F., Aira M., Gago J.Á., Domínguez J. (2007). Life cycle of the earthworm *Octodrilus complanatus*. C. R. Biol. 330:389–391. doi:10.1016/j.crvi.2007.03.016. [verified, open access]
18. Muyima N.Y.O., Reinecke A.J., Viljoen-Reinecke S.A. (1994). Moisture requirements of *Dendrobaena veneta*. Soil Biol. Biochem. 26:973–976. [abstract]
19. Reinecke A.J., Hallatt L. (1989). Growth and cocoon production of *Perionyx excavatus*. Biol. Fertil. Soils 8:303–306. doi:10.1007/BF00263159. [abstract]
20. Reinecke A.J., Viljoen S.A. (1993). Effects of worm density on growth and cocoon production of the African nightcrawler *Eudrilus eugeniae*. Eur. J. Soil Biol. 29:29–34. [secondary citation]
21. Reinecke A.J., Viljoen S.A., Saayman R.J. (1992). The suitability of *Eudrilus eugeniae*, *Perionyx excavatus* and *Eisenia fetida* for vermicomposting in southern Africa in terms of their temperature requirements. Soil Biol. Biochem. 24:1295–1307. [abstract]
22. Viljoen S.A., Reinecke A.J. (1989). Life-cycle of the African nightcrawler, *Eudrilus eugeniae*. S. Afr. J. Zool. 24:27–32. [verified, text]
23. Viljoen S.A., Reinecke A.J. (1990). Moisture preferences, growth and reproduction of the African nightcrawler, *Eudrilus eugeniae*. S. Afr. J. Zool. 25:155–160. [verified, text]
24. Viljoen S.A., Reinecke A.J. (1992). The temperature requirements of the epigeic earthworm species *Eudrilus eugeniae* – a laboratory study. Soil Biol. Biochem. 24:1345–1350. [abstract]
25. Viljoen S.A., Reinecke A.J., Hartman L. (1991). Life-cycle of the European compost worm *Dendrobaena veneta*. S. Afr. J. Zool. 26:43–48. doi:10.1080/02541858.1991.11448229. [verified PDF]
26. Viljoen S.A., Reinecke A.J., Hartman L. (1992). The influence of temperature on the life-cycle of *Dendrobaena veneta*. Soil Biol. Biochem. 24:1341–1344. doi:10.1016/0038-0717(92)90115-E. [verified PDF]

27. Butt K.R. (1997). Reproduction and growth of the earthworm *Allolobophora chlorotica* (Savigny, 1826) in controlled environments. Pedobiologia 41:369–374. doi:10.1016/S0031-4056(24)00253-1. [secondary, via LoweButt2005]
28. Jensen K.S., Holmstrup M. (1997). Estimation of earthworm cocoon development time and its use in studies of in situ reproduction rates. Appl. Soil Ecol. 7:73–82. doi:10.1016/S0929-1393(97)00016-4. [verified PDF]
29. Phillipson J., Bolton P.J. (1976). The respiratory metabolism of selected Lumbricidae. Oecologia 22:135–152. [verified PDF, Drive]
30. Tripathi G., Bhardwaj P. (2004). Comparative studies on biomass production, life cycles and composting efficiency of *Eisenia fetida* and *Lampito mauritii*. Bioresour. Technol. 92:275–283. doi:10.1016/j.biortech.2003.09.005. [verified PDF]

Ref. 2 (BhatChau2002) is now verified in full text (round 3); refs 14 and 16 are used for *A. chlorotica*.

Plus the D. veneta sources already listed in `earthworm_amp_review/review.md` §7.
