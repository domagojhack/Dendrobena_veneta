#!/usr/bin/env python3
"""Generate first-draft AmP entries (std model, zero-variate data only) for earthworm species
that are not yet in AmP. Values come from earthworm_amp_review/data_extraction.csv (Dec 2026),
all marked 'verified (full text)' there. Growth curves still have to be digitised and added
by hand (see TODO lines in each mydata file).

Usage: python3 tools/make_new_entries.py   (writes entries/<Species>/*.m; overwrites drafts)
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "entries"

# reference start values (AmP Eisenia fetida, the entry the old D. veneta file was built from)
REF = dict(z=0.3431, v=0.01477, kap=0.5756, p_M=4740.8, E_G=4181.8, E_Hb=5.229, E_Hp=1055.0,
           h_a=1.629e-08, Wwb=0.015, Wwp=0.6, Wwi=2.4)

SPECIES = [
  dict(name="Eudrilus_eugeniae", en="African nightcrawler", family="Eudrilidae", order="Crassiclitellata",
       climate="'A'", ecozone="'TA'", habitat="'0iTh'", gender="'Hh'", kap_R="0.95/2", T=25,
       bib="ViljRein1989", T_A_free=0,
       zero=[  # label, value, unit, temperature (C) or None, description, comment
         ("ab", 16.6, "d", 25, "age at birth", "mean incubation time, cattle manure 75% moisture"),
         ("tp", 45, "d", 25, "time since birth at puberty", "about 45 d to clitellum"),
         ("am", 300, "d", 25, "life span", "about 300 d, with senescence"),
         ("Ww0", 0.0170, "g", None, "initial wet weight (cocoon)", "mean cocoon mass 17.0 mg; 2.7 hatchlings per cocoon"),
         ("Wwb", 0.0062, "g", None, "wet weight at birth", "mean hatchling mass 6.2 mg"),
         ("Wwi", 4.13, "g", None, "ultimate wet weight", "mean maximum; heaviest single worm 14.4 g"),
         ("Ri", 1.3 * 2.7, "#/d", 25, "maximum reproduction rate", "1.3 cocoons/worm/d x 2.7 hatchlings/cocoon (hatching success 84% not included); CHECK cocoon rate against the paper before submission"),
       ],
       eggs_per_cocoon=2.7,
       todo=["tW: digitise Fig. 1 (growth at 25 C) and Fig. 2 (growth vs density) of ViljRein1989",
             "tN: digitise Fig. 3 (cumulative cocoons) of ViljRein1989",
             "T data: ViljRein1992 (temperature requirements; abstract only so far) for T_L/T_H",
             "moisture: ViljRein1990 (optimum about 80%) as a fact"],
       refs=[("ViljRein1989", "Viljoen, S. A. and Reinecke, A. J.", 1989,
              "Life-cycle of the {A}frican nightcrawler, \\emph{Eudrilus eugeniae} ({O}ligochaeta)",
              "South African Journal of Zoology", "24", "27--32", "")]),
  dict(name="Aporrectodea_trapezoides", en="southern worm", family="Lumbricidae", order="Haplotaxida",
       climate="'Cs'", ecozone="'TPa'", habitat="'0iTh', '0iTf'", gender="'D'", kap_R="0.95", T=16,
       bib="FernNovo2010", T_A_free=0,
       zero=[
         ("ab", 41.9, "d", 16, "age at birth", "mean incubation time"),
         ("tp", 153, "d", 16, "time since birth at puberty", "about 153 d to clitellum"),
         ("am", 490, "d", 16, "life span", "lower bound: 100% survival at the end of the 490 d experiment; low weight"),
         ("Ww0", 0.033, "g", None, "initial wet weight (cocoon)", "mean cocoon mass 33 mg; 1.67 hatchlings per cocoon"),
         ("Wwb", 0.0147, "g", None, "wet weight at birth", "mean hatchling mass"),
         ("Wwp", 1.005, "g", None, "wet weight at puberty", "mean weight at clitellum"),
         ("Wwi", 3.3, "g", None, "ultimate wet weight", "maximum mean weight"),
         ("Ri", 4.06 / 15 * 1.67, "#/d", 16, "maximum reproduction rate", "4.06 cocoons per 15 d x 1.67 hatchlings/cocoon"),
       ],
       eggs_per_cocoon=1.67,
       todo=["tW: digitise Fig. 1 of FernNovo2010 (490 d growth curve)",
             "parthenogenetic, so kap_R = 0.95 (not halved); check ecoCode.gender/reprod codes against AmP code list"],
       refs=[("FernNovo2010", "Fern\\'{a}ndez, R. and Novo, M. and Guti\\'{e}rrez, M. and Almod\\'{o}var, A. and D\\'{i}az Cos\\'{i}n, D. J.", 2010,
              "Life cycle and reproductive traits of the earthworm \\emph{Aporrectodea trapezoides} ({D}ug\\`{e}s, 1828) in laboratory cultures",
              "Pedobiologia", "53", "295--299", "10.1016/j.pedobi.2010.01.003")]),
  dict(name="Octodrilus_complanatus", en="", family="Lumbricidae", order="Haplotaxida",
       climate="'Cs'", ecozone="'TPa'", habitat="'0iTh'", gender="'Hh'", kap_R="0.95/2", T=20,
       bib="MonrAira2007", T_A_free=0,
       zero=[
         ("ab", 66, "d", 20, "age at birth", "mean incubation time; hatching success 55%"),
         ("tp", 150, "d", 20, "time since birth at puberty", "time to clitellum"),
         ("Ww0", 0.092, "g", None, "initial wet weight (cocoon)", "mean cocoon mass; 1 hatchling per cocoon"),
         ("Wwb", 0.082, "g", None, "wet weight at birth", "mean hatchling mass"),
         ("Wwp", 6.1, "g", None, "wet weight at puberty", "mean weight at clitellum"),
         ("Wwi", 8.2, "g", None, "ultimate wet weight", "maximum mean weight"),
         ("Ri", 0.82 / 7, "#/d", 20, "maximum reproduction rate", "0.82 cocoons/worm/week x 1 hatchling/cocoon"),
       ],
       eggs_per_cocoon=1.0,
       todo=["tW: digitise Fig. 1 of MonrAira2007", "am: no data; add a guess or lifespan data"],
       refs=[("MonrAira2007", "Monroy, F. and Aira, M. and Gago, J. \\'{A}. and Dom\\'{i}nguez, J.", 2007,
              "Life cycle of the earthworm \\emph{Octodrilus complanatus} ({O}ligochaeta, {L}umbricidae)",
              "Comptes Rendus Biologies", "330", "389--391", "10.1016/j.crvi.2007.03.016")]),
  dict(name="Perionyx_excavatus", en="Indian blue worm", family="Megascolecidae", order="Crassiclitellata",
       climate="'A'", ecozone="'TO'", habitat="'0iTh'", gender="'Hh'", kap_R="0.95/2", T=25,
       bib="HallRein1990", T_A_free=0,
       zero=[
         ("ab", 18.7, "d", 25, "age at birth", "mean incubation time; hatching success 63%"),
         ("tp", 24.5, "d", 25, "time since birth at puberty", "clitellum at 21-28 d"),
         ("Ww0", 0.0027, "g", None, "initial wet weight (cocoon)", "cocoon mass 2.3-3.1 mg; usually 1 hatchling per cocoon"),
         ("Wwi", 0.54, "g", None, "ultimate wet weight", "mean weight reached about 540 mg by day 210"),
         ("Ri", 1.1, "#/d", 25, "maximum reproduction rate", "1.1 cocoons/worm/d in batch culture (0.57 for single worms) x 1 hatchling/cocoon"),
       ],
       eggs_per_cocoon=1.0,
       todo=["tW: enter Tables 5-6 of HallRein1990 (weights over 210 d)",
             "Wwb: read from Fig. 1 of HallRein1990",
             "T data: ReinVilj1992 (temperature requirements; abstract only so far)",
             "am: no data"],
       refs=[("HallRein1990", "Hallatt, L. and Reinecke, A. J. and Viljoen, S. A.", 1990,
              "Life cycle of the oriental compost worm \\emph{Perionyx excavatus} ({O}ligochaeta)",
              "South African Journal of Zoology", "25", "41--45", "")]),
  dict(name="Hormogaster_elisae", en="", family="Hormogastridae", order="Crassiclitellata",
       climate="'Cs'", ecozone="'TPa'", habitat="'0iTh'", gender="'Hh'", kap_R="0.95/2", T=15,
       bib="DiazHern2009", T_A_free=1,
       zero=[
         ("ab_15", 135, "d", 15, "age at birth", "mean incubation time at 15 C"),
         ("ab_18", 89.6, "d", 18, "age at birth", "mean incubation time at 18 C"),
         ("tp", 484, "d", 15, "time since birth at puberty", "time to clitellum; culture temperature to be checked (15 C assumed)"),
         ("am", 36.5 * 30.5, "d", 15, "life span", "mean 36.5 months (max 86); culture temperature to be checked"),
         ("Ww0", 0.120, "g", None, "initial wet weight (cocoon)", "mean cocoon mass"),
         ("Wwb", 0.149, "g", None, "wet weight at birth", "mean hatchling mass (above cocoon mass: check whether measured some days after hatching)"),
         ("Wwp", 3.9, "g", None, "wet weight at puberty", "mean weight at clitellum"),
         ("Wwi", 6.2, "g", None, "ultimate wet weight", "maximum mean weight"),
         ("Ri", 1.6 / 365, "#/d", 15, "maximum reproduction rate", "0.9-2.3 cocoons/worm/yr, midpoint used; hatchlings per cocoon to be checked"),
       ],
       eggs_per_cocoon=1.0,
       todo=["no growth curve published; ask the authors for raw data",
             "check the culture temperature for tp, am and Ri (15 C assumed)"],
       refs=[("DiazHern2009", "D\\'{i}az Cos\\'{i}n, D. J. and Hern\\'{a}ndez, P. and Trigo, D. and Fern\\'{a}ndez, R. and Novo, M.", 2009,
              "Ciclo de vida de \\emph{Hormogaster elisae} ({O}ligochaeta, {H}ormogastridae) en cultivos de laboratorio",
              "Boletin de la Real Sociedad Espanola de Historia Natural, Seccion Biologica", "103", "49--56", "")]),
]


def mfloat(x):
    return f"{x:.6g}"


def mydata(sp):
    n = sp["name"]
    L = []
    L.append(f"function [data, auxData, metaData, txtData, weights] = mydata_{n}")
    L.append(f"% DRAFT AmP entry generated by tools/make_new_entries.py (Dec 2026); zero-variate data only.")
    L.append(f"% Reproduction is in embryos per worm per day: cocoons/d x hatchlings per cocoon.")
    L.append("%")
    L.append("% TODO before estimation/submission:")
    for t in sp["todo"]:
        L.append(f"%  * {t}")
    L.append("%  * fill in metaData.links ids and check ecoCodes against the AmP code list")
    L.append("")
    L.append("%% set metaData")
    L.append("metaData.phylum     = 'Annelida';")
    L.append("metaData.class      = 'Clitellata';")
    L.append(f"metaData.order      = '{sp['order']}';")
    L.append(f"metaData.family     = '{sp['family']}';")
    L.append(f"metaData.species    = '{n}';")
    L.append(f"metaData.species_en = '{sp['en']}';")
    L.append("")
    L.append(f"metaData.ecoCode.climate = {{{sp['climate']}}};")
    L.append(f"metaData.ecoCode.ecozone = {{{sp['ecozone']}}};")
    L.append(f"metaData.ecoCode.habitat = {{{sp['habitat']}}};")
    L.append("metaData.ecoCode.embryo  = {'Tt'};")
    L.append("metaData.ecoCode.migrate = {};")
    L.append("metaData.ecoCode.food    = {'biD'};")
    L.append(f"metaData.ecoCode.gender  = {{{sp['gender']}}};")
    L.append("metaData.ecoCode.reprod  = {'O'};")
    L.append("")
    L.append(f"metaData.T_typical  = C2K({sp['T']}); % K, body temp")
    L.append("metaData.data_0     = {" + "; ".join("'" + b + "'" for b in dict.fromkeys(z[0].split('_')[0] for z in sp["zero"])) + "};")
    L.append("metaData.data_1     = {};")
    L.append("metaData.COMPLETE = 1.5; % using criteria of LikaKear2011")
    L.append("")
    L.append("metaData.author   = {'Domagoj K. Hackenberger'};")
    L.append("metaData.date_subm = [2026 12 17];")
    L.append("metaData.email    = {'dhackenb@irb.hr'};")
    L.append("metaData.address  = {'Ruder Boskovic Institute, Zagreb, Croatia'};")
    L.append("")
    L.append("%% set data")
    L.append("% zero-variate data")
    for lab, val, unit, T, desc, com in sp["zero"]:
        L.append(f"data.{lab} = {mfloat(val)};  units.{lab} = '{unit}';  label.{lab} = '{desc}';  bibkey.{lab} = '{sp['bib']}';")
        if T is not None:
            L.append(f"  temp.{lab} = C2K({T});  units.temp.{lab} = 'K'; label.temp.{lab} = 'temperature';")
        L.append(f"  comment.{lab} = '{com}';")
    L.append("")
    L.append("%% set weights for all real data")
    L.append("weights = setweights(data, []);")
    if any(z[0] == "am" for z in sp["zero"]):
        L.append("weights.am = 0.2 * weights.am;")
    L.append("")
    L.append("%% set pseudodata and respective weights")
    L.append("[data, units, label, weights] = addpseudodata(data, units, label, weights);")
    L.append("")
    L.append("%% pack auxData and txtData for output")
    L.append("auxData.temp = temp;")
    L.append("txtData.units = units;")
    L.append("txtData.label = label;")
    L.append("txtData.bibkey = bibkey;")
    L.append("txtData.comment = comment;")
    L.append("")
    L.append("%% Discussion points")
    L.append(f"D1 = 'kap_R = {sp['kap_R']}; {'parthenogenetic, so not halved' if sp['kap_R'] == '0.95' else 'halved as for all hermaphrodites in the collection'}.';")
    L.append("metaData.discussion = struct('D1', D1);")
    L.append("")
    L.append("%% Links")
    L.append("metaData.links.id_CoL = ''; metaData.links.id_ITIS = ''; metaData.links.id_EoL = '';")
    L.append(f"metaData.links.id_Wiki = '{n}'; metaData.links.id_ADW = ''; metaData.links.id_Taxo = '';")
    L.append("metaData.links.id_WoRMS = ''; metaData.links.id_GBIF = '';")
    L.append("")
    L.append("%% References")
    L.append("bibkey = 'Wiki'; type = 'Misc'; bib = ...")
    L.append(f"'howpublished = {{\\url{{https://en.wikipedia.org/wiki/{n}}}}}';")
    L.append("metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];")
    for key, au, yr, ti, jo, vol, pp, doi in sp["refs"]:
        L.append("%")
        L.append(f"bibkey = '{key}'; type = 'Article'; bib = [ ...")
        L.append(f"'author = {{{au}}}, ' ...")
        L.append(f"'year = {{{yr}}}, ' ...")
        L.append(f"'title = {{{ti}}}, ' ...")
        L.append(f"'journal = {{{jo}}}, ' ...")
        L.append(f"'volume = {{{vol}}}, ' ...")
        if doi:
            L.append(f"'pages = {{{pp}}}, ' ...")
            L.append(f"'doi = {{{doi}}}'];")
        else:
            L.append(f"'pages = {{{pp}}}'];")
        L.append("metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];")
    return "\n".join(L).replace("\\'", "\\''") + "\n"


def pars_init(sp):
    z = {v[0]: v[1] for v in sp["zero"]}
    Wwi = z.get("Wwi", REF["Wwi"])
    zoom = REF["z"] * (Wwi / REF["Wwi"]) ** (1 / 3)
    E_Hb = REF["E_Hb"] * z.get("Wwb", z.get("Ww0", REF["Wwb"]) * 0.5) / REF["Wwb"]
    E_Hp = REF["E_Hp"] * z.get("Wwp", 0.4 * Wwi) / REF["Wwp"]
    n = sp["name"]
    rows = [
        ("T_ref", "293.15", 0, "K", "Reference temperature"),
        ("z", mfloat(zoom), 1, "-", "zoom factor"),
        ("F_m", "6.5", 0, "l/d.cm^2", "{F_m}, max spec searching rate"),
        ("kap_X", "0.8", 0, "-", "digestion efficiency of food to reserve"),
        ("kap_P", "0.1", 0, "-", "faecation efficiency of food to faeces"),
        ("v", mfloat(REF["v"]), 1, "cm/d", "energy conductance"),
        ("kap", mfloat(REF["kap"]), 1, "-", "allocation fraction to soma"),
        ("kap_R", sp["kap_R"], 0, "-", "reproduction efficiency"),
        ("p_M", mfloat(REF["p_M"]), 1, "J/d.cm^3", "[p_M], vol-spec somatic maint"),
        ("p_T", "0", 0, "J/d.cm^2", "{p_T}, surf-spec somatic maint"),
        ("k_J", "0.002", 0, "1/d", "maturity maint rate coefficient"),
        ("E_G", mfloat(REF["E_G"]), 1, "J/cm^3", "[E_G], spec cost for structure"),
        ("E_Hb", mfloat(E_Hb), 1, "J", "maturity at birth"),
        ("E_Hp", mfloat(E_Hp), 1, "J", "maturity at puberty"),
        ("h_a", mfloat(REF["h_a"]), 1 if "am" in z else 0, "1/d^2", "Weibull aging acceleration"),
        ("s_G", "0.0001", 0, "-", "Gompertz stress coefficient"),
        ("T_A", "8000", sp["T_A_free"], "K", "Arrhenius temperature"),
        ("f", "1.0", 0, "-", "scaled functional response for 0-var data"),
    ]
    L = [f"function [par, metaPar, txtPar] = pars_init_{n}(metaData)", "",
         "metaPar.model = 'std';", "",
         "% start values: AmP Eisenia fetida, with z scaled by (Wwi/2.4 g)^(1/3) and E_Hb, E_Hp scaled by",
         "% weight at birth and puberty (generated by tools/make_new_entries.py)", ""]
    for nm, val, fr, un, lab in rows:
        L.append(f"par.{nm} = {val};  free.{nm} = {fr};  units.{nm} = '{un}';  label.{nm} = '{lab}';")
    L += ["", "%% set chemical parameters from Kooy2010",
          "[par, units, label, free] = addchem(par, units, label, free, metaData.phylum, metaData.class);",
          "", "%% Pack output:", "txtPar.units = units; txtPar.label = label; par.free = free;", ""]
    return "\n".join(L)


def predict(sp):
    n = sp["name"]
    labs = [z[0] for z in sp["zero"]]
    L = [f"function [prdData, info] = predict_{n}(par, data, auxData)", "",
         "  cPar = parscomp_st(par); vars_pull(par);",
         "  vars_pull(cPar);  vars_pull(data);  vars_pull(auxData);", "",
         "  pars_tp = [g k l_T v_Hb v_Hp];",
         "  [tau_p, tau_b, l_p, l_b, info] = get_tp(pars_tp, f);",
         "  if ~info; prdData = []; return; end",
         "  L_b = L_m * l_b; L_p = L_m * l_p; L_i = L_m * (f - l_T);", ""]
    for lab in labs:
        base = lab.split("_")[0]
        TC = f"tempcorr(temp.{lab}, T_ref, T_A)"
        if base == "ab":
            L.append(f"  prdData.{lab} = tau_b/ k_M/ {TC};")
        elif base == "tp":
            L.append(f"  prdData.{lab} = (tau_p - tau_b)/ k_M/ {TC};")
        elif base == "am":
            L.append("  t_m = get_tm_s([g; l_T; h_a/ k_M^2; s_G], f, l_b);")
            L.append(f"  prdData.{lab} = t_m/ k_M/ {TC};")
        elif base == "Ww0":
            L.append("  [U_E0, ~, info] = initial_scaled_reserve(f, [V_Hb; g; k_J; k_M; v]);")
            L.append("  if ~info; prdData = []; return; end")
            L.append(f"  prdData.{lab} = {mfloat(sp['eggs_per_cocoon'])} * U_E0 * p_Am * w_E/ mu_E/ d_E; % g, cocoon = eggs per cocoon x egg")
        elif base == "Wwb":
            L.append(f"  prdData.{lab} = L_b^3 * (1 + f * ome);")
        elif base == "Wwp":
            L.append(f"  prdData.{lab} = L_p^3 * (1 + f * ome);")
        elif base == "Wwi":
            L.append(f"  prdData.{lab} = L_i^3 * (1 + f * ome);")
        elif base == "Ri":
            L.append("  pars_R = [kap; kap_R; g; k_J; k_M; L_T; v; U_Hb; U_Hp];")
            L.append(f"  prdData.{lab} = {TC} * reprod_rate(L_i, f, pars_R);")
    L += ["", "end", ""]
    return "\n".join(L)


def run(sp):
    n = sp["name"]
    return f"""close all;
global pets
debtool = getenv('DEBTOOL_M'); if isempty(debtool); debtool = fullfile(getenv('HOME'), 'GitHub', 'DEBtool_M'); end
amptool = getenv('AMPTOOL');   if isempty(amptool); amptool = fullfile(getenv('HOME'), 'GitHub', 'AmPtool');   end
addpath(genpath(debtool)); addpath(genpath(amptool));

pets = {{'{n}'}};
check_my_pet(pets);
estim_options('default');
estim_options('max_step_number', 5e2);
estim_options('max_fun_evals', 5e3);
estim_options('pars_init_method', 2);
estim_options('method', 'nm');
estim_options('results_output', 3);
estim_pars;
"""


for sp in SPECIES:
    d = ROOT / sp["name"]
    d.mkdir(parents=True, exist_ok=True)
    (d / f"mydata_{sp['name']}.m").write_text(mydata(sp))
    (d / f"pars_init_{sp['name']}.m").write_text(pars_init(sp))
    (d / f"predict_{sp['name']}.m").write_text(predict(sp))
    (d / f"run_{sp['name']}.m").write_text(run(sp))
    print("wrote", d)
