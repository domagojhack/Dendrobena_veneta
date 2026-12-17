function [data, auxData, metaData, txtData, weights] = mydata_Dendrobaena_veneta
% AmP entry for Dendrobaena veneta (Rosa, 1886), the European nightcrawler.
% Rebuilt Dec 2026 from deb_matlab/mydata_Dendrobena_veneta.m (kept unchanged for reference).
% Changes against the old file are listed in entries/CHANGES.md.
%
% Conventions used in this entry
%  * birth = hatching from the cocoon; one cocoon can hold more than one embryo
%  * reproduction is expressed as embryos per individual per day:
%      cocoons/worm/d x mean hatchlings per hatched cocoon (hatching success NOT included)
%  * puberty = full clitellum (Fayolle1997) or first cocoon (Viljoen1991/1992), stated per data set
%  * all weights are fresh weights with gut content (worms were not gut-voided in any source)
%  * one scaled functional response per food/substrate, never one per temperature, so that
%    temperature effects are carried by the Arrhenius parameters only

%% set metaData
metaData.phylum     = 'Annelida';
metaData.class      = 'Clitellata';
metaData.order      = 'Haplotaxida';
metaData.family     = 'Lumbricidae';
metaData.species    = 'Dendrobaena_veneta';
metaData.species_en = 'European nightcrawler';

metaData.ecoCode.climate = {'Cfb'};
metaData.ecoCode.ecozone = {'TPa'};
metaData.ecoCode.habitat = {'0iTh', '0iTf'};
metaData.ecoCode.embryo  = {'Tt'};
metaData.ecoCode.migrate = {};
metaData.ecoCode.food    = {'biD'};
metaData.ecoCode.gender  = {'Hh'};
metaData.ecoCode.reprod  = {'O'};

metaData.T_typical  = C2K(18); % K, body temp
metaData.data_0     = {'ab_T'; 'tp_T'; 'am'; 'Li'; 'Ww0'; 'Wwb'; 'Wwp'; 'Wwi'; 'Ri_T'};
metaData.data_1     = {'t-Ww_T_f'; 'T-ab'; 'T-tp_f'; 'T-N_f'; 'T-JR_f'};

metaData.COMPLETE = 3; % using criteria of LikaKear2011

metaData.author   = {'Domagoj K. Hackenberger', 'Suncana Gecek'};
metaData.date_subm = [2026 12 17];
metaData.email    = {'dhackenb@irb.hr'};
metaData.address  = {'Ruder Boskovic Institute, Zagreb, Croatia'};

%% set data
% zero-variate data

% -- age at birth (incubation time) ----------------------------------------
data.ab_25 = 42.1;   units.ab_25 = 'd';    label.ab_25 = 'age at birth';   bibkey.ab_25 = 'ViljRein1991';
  temp.ab_25 = C2K(25);  units.temp.ab_25 = 'K'; label.temp.ab_25 = 'temperature';
  comment.ab_25 = 'mean incubation time, range 15-80 d, cattle manure culture; ViljRein1992 report 42 d for the same culture';
data.ab_15 = 71;     units.ab_15 = 'd';    label.ab_15 = 'age at birth';   bibkey.ab_15 = 'ViljRein1992';
  temp.ab_15 = C2K(15);  units.temp.ab_15 = 'K'; label.temp.ab_15 = 'temperature';
  comment.ab_15 = 'mean incubation time at 15 C';
% Excluded: ab_20 = 21 d (KovaStje2023): median hatching time of field-collected cocoons of
%   unknown age, so it underestimates the incubation time.

% -- time since birth at puberty ------------------------------------------
data.tp_25 = 65;     units.tp_25 = 'd';    label.tp_25 = 'time since birth at puberty'; bibkey.tp_25 = 'ViljRein1992';
  temp.tp_25 = C2K(25);  units.temp.tp_25 = 'K'; label.temp.tp_25 = 'temperature';
  comment.tp_25 = 'time to first cocoon = life cycle 107 d minus incubation 42 d; ViljRein1991 also report first cocoons on day 65';
data.tp_15 = 80;     units.tp_15 = 'd';    label.tp_15 = 'time since birth at puberty'; bibkey.tp_15 = 'ViljRein1992';
  temp.tp_15 = C2K(15);  units.temp.tp_15 = 'K'; label.temp.tp_15 = 'temperature';
  comment.tp_15 = 'time to first cocoon = life cycle 151 d minus incubation 71 d (results section; the abstract gives other numbers)';

% -- life span --------------------------------------------------------------
data.am = 4*365;     units.am = 'd';       label.am = 'life span';          bibkey.am = 'guess';
  temp.am = C2K(15);  units.temp.am = 'K'; label.temp.am = 'temperature';
  comment.am = 'no life-span data found for this species; value guessed and given low weight';

% -- lengths ------------------------------------------------------------------
data.Li = 11;        units.Li = 'cm';      label.Li = 'ultimate total length';  bibkey.Li = 'HackHack2019';
  comment.Li = 'maximum length of relaxed specimens; contractile body, so given low weight';

% -- weights ------------------------------------------------------------------
data.Ww0 = 0.0284;   units.Ww0 = 'g';      label.Ww0 = 'initial wet weight (cocoon)'; bibkey.Ww0 = 'FayoMich1997';
  comment.Ww0 = 'mean cocoon mass 27.2-29.6 mg (Table 3); 1.02 hatchlings per cocoon, so roughly one egg per cocoon; PodoKost2020 give 32 mg';
data.Wwb_25 = 0.0239; units.Wwb_25 = 'g';  label.Wwb_25 = 'wet weight at birth'; bibkey.Wwb_25 = 'ViljRein1991';
  temp.Wwb_25 = C2K(25);  units.temp.Wwb_25 = 'K'; label.temp.Wwb_25 = 'temperature';
  comment.Wwb_25 = 'mean of 55 hatchlings, blotted, gut not voided';
data.Wwb_20 = 0.010; units.Wwb_20 = 'g';   label.Wwb_20 = 'wet weight at birth'; bibkey.Wwb_20 = 'KovaStje2023';
  temp.Wwb_20 = C2K(20);  units.temp.Wwb_20 = 'K'; label.temp.Wwb_20 = 'temperature';
  comment.Wwb_20 = 'read from Fig. 2 (control); not given in the text, hence low weight';
data.Wwp = 1.095;    units.Wwp = 'g';      label.Wwp = 'wet weight at puberty'; bibkey.Wwp = 'ViljRein1991';
  comment.Wwp = 'mean weight at day 65 (first cocoons) from Fig. 1, 25 C, cattle manure';
data.Wwi = 2.31;     units.Wwi = 'g';      label.Wwi = 'ultimate wet weight';   bibkey.Wwi = 'ViljRein1991';
  comment.Wwi = 'highest mean weight in Fig. 1 (25 C, cattle manure); largest individual 3.64 g';

% -- reproduction (embryos/d = cocoons/d x hatchlings per cocoon) -----------
data.Ri_25 = 0.28 * 1.1;  units.Ri_25 = '#/d'; label.Ri_25 = 'mean reproduction rate'; bibkey.Ri_25 = 'ViljRein1992';
  temp.Ri_25 = C2K(25);  units.temp.Ri_25 = 'K'; label.temp.Ri_25 = 'temperature';
  comment.Ri_25 = '0.28 cocoons/worm/d over 200 d x 1.1 hatchlings/cocoon; same value in ViljRein1991; peak 0.40 cocoons/worm/d';
data.Ri_15 = 0.17 * 1.2;  units.Ri_15 = '#/d'; label.Ri_15 = 'mean reproduction rate'; bibkey.Ri_15 = 'ViljRein1992';
  temp.Ri_15 = C2K(15);  units.temp.Ri_15 = 'K'; label.temp.Ri_15 = 'temperature';
  comment.Ri_15 = '0.17 cocoons/worm/d x 1.2 hatchlings/cocoon (old entry had 17 by mistake)';
% Excluded: Ri_18 (PodoKost2020; no clear per-worm rate for D. veneta), Ri_20 (KovaStje2023; counts
%   hatched juveniles, so it mixes reproduction with hatching success), Ri_27 and Wwp2
%   (TefeAyel2024; only total cocoons over the trial and a maximum weight on brewery sludge).

%% uni-variate data

% -- time - wet weight, cattle manure (ViljRein1991, ViljRein1992) ----------
data.tW_V91 = [ ... % d, mg
    5   56.44;  10  96.88;  15 141.35;  20 205.86;  25 262.33;  30 363.00;  35 443.55;  40 560.22
   45  701.03;  50 797.63;  55 918.35;  60 1010.95; 65 1095.52; 70 1216.24; 75 1272.73; 80 1409.49
   85 1461.96;  90 1546.56; 95 1635.18; 100 1723.78; 105 1772.21; 110 1844.76; 115 1893.22; 120 1997.88
  125 2038.32; 130 2042.63; 135 2038.88; 140 2071.32; 145 2131.84; 150 2144.16; 155 2112.37; 160 2156.79
  165 2205.26; 170 2213.59; 175 2250.01; 180 2274.40; 185 2294.79; 190 2311.10; 195 2295.41; 200 2311.72];
data.tW_V91(:,2) = data.tW_V91(:,2)/ 1000; % convert mg to g
units.tW_V91 = {'d', 'g'}; label.tW_V91 = {'time since birth', 'wet weight'};
temp.tW_V91 = C2K(25); units.temp.tW_V91 = 'K'; label.temp.tW_V91 = 'temperature';
bibkey.tW_V91 = 'ViljRein1991'; comment.tW_V91 = 'cattle manure, 80% moisture; digitised from Fig. 1';

data.tW_V92_25 = [ ... % d, mg
    5   31.47;  10  83.53;  15 135.60;  20 216.71;  25 274.58;  30 344.04;  35 436.77;  40 564.27
   45  726.62;  50 813.52;  55 888.80;  60 1016.32; 65 1050.98; 70 1178.49; 75 1253.77; 80 1369.70
   85 1357.91;  90 1473.84; 95 1601.36; 100 1653.43; 105 1693.87; 110 1757.58; 115 1844.47; 120 1942.97
  125 2006.64; 130 2064.53; 135 2012.16; 140 2006.19; 145 2040.84; 150 1976.85; 155 1976.66; 160 2034.55
  165 2109.83; 170 2196.74; 175 2260.42; 180 2242.84; 185 2225.26; 190 2265.74; 195 2306.21; 200 2218.99];
data.tW_V92_25(:,2) = data.tW_V92_25(:,2)/ 1000;
units.tW_V92_25 = {'d', 'g'}; label.tW_V92_25 = {'time since birth', 'wet weight'};
temp.tW_V92_25 = C2K(25); units.temp.tW_V92_25 = 'K'; label.temp.tW_V92_25 = 'temperature';
bibkey.tW_V92_25 = 'ViljRein1992'; comment.tW_V92_25 = 'cattle manure, 25 C; digitised from Fig. 1';

data.tW_V92_15 = [ ... % d, mg
    5   37.24;  10  71.92;  15  89.17;  20 147.05;  25 181.71;  30 239.58;  35 326.46;  40 384.36
   45  453.84;  50 523.33;  55 633.44;  60 668.10;  65 813.06;  70 882.53;  75 969.41;  80 1009.87
   85 1027.15;  90 1114.02; 95 1154.48; 100 1148.53; 105 1223.83; 110 1229.46; 115 1264.14; 120 1263.97
  125 1263.80; 130 1252.07; 135 1309.93; 140 1373.61; 145 1414.09; 150 1413.91; 155 1390.56; 160 1465.86
  165 1448.28; 170 1488.74; 175 1488.57; 180 1563.89; 185 1563.73; 190 1604.19; 195 1621.46; 200 1685.15];
data.tW_V92_15(:,2) = data.tW_V92_15(:,2)/ 1000;
units.tW_V92_15 = {'d', 'g'}; label.tW_V92_15 = {'time since birth', 'wet weight'};
temp.tW_V92_15 = C2K(15); units.temp.tW_V92_15 = 'K'; label.temp.tW_V92_15 = 'temperature';
bibkey.tW_V92_15 = 'ViljRein1992'; comment.tW_V92_15 = 'cattle manure, 15 C; digitised from Fig. 1';

% -- time - wet weight, Fayolle et al. 1997 ---------------------------------
% paper sludge (Fig. 1) at 10, 15, 20, 25 C
data.tW_ps10 = [0 0.02; 10 0.06; 20 0.11; 30 0.18; 40 0.28; 50 0.40; 60 0.58; 80 0.98; 100 1.56; 120 2.12; 140 2.26; 160 2.30; 190 2.35];
data.tW_ps15 = [0 0.03; 10 0.11; 20 0.27; 30 0.44; 40 0.70; 60 1.65; 80 2.01; 100 2.22; 120 2.34; 140 2.50; 160 2.71; 190 2.72];
data.tW_ps20 = [0 0.04; 10 0.14; 20 0.31; 30 0.64; 40 0.84; 60 1.97; 80 2.28; 100 2.43; 120 2.71; 140 2.73; 160 2.74; 190 2.76];
data.tW_ps25 = [0 0.04; 10 0.18; 20 0.45; 30 0.87; 40 0.88; 60 1.96; 80 2.35; 100 2.64; 120 2.60; 140 2.63; 160 2.80; 190 2.78];
% horse manure + peat 1:1 (Fig. 2) at 10, 15, 20, 25 C
data.tW_hm10 = [0 0.03; 10 0.05; 20 0.06; 30 0.10; 40 0.16; 50 0.21; 60 0.29; 80 0.50; 100 0.89; 120 1.31; 140 1.64; 160 1.89; 190 1.97];
data.tW_hm15 = [0 0.03; 10 0.07; 20 0.11; 30 0.20; 40 0.29; 60 0.57; 80 1.03; 100 1.50; 120 1.78; 140 1.78; 160 1.88; 190 2.02];
data.tW_hm20 = [0 0.03; 10 0.07; 20 0.11; 30 0.22; 40 0.29; 60 0.69; 80 1.16; 100 1.53; 120 1.79; 140 2.03; 160 2.13; 190 1.82];
data.tW_hm25 = [0 0.03; 10 0.09; 20 0.14; 30 0.33; 40 0.43; 60 0.89; 80 1.24; 100 1.57; 120 1.81; 140 1.90; 160 2.04; 190 2.11];
nms = {'ps10','ps15','ps20','ps25','hm10','hm15','hm20','hm25'};
TT  = [10 15 20 25 10 15 20 25];
for i = 1:length(nms)
  nm = ['tW_', nms{i}];
  units.(nm) = {'d', 'g'}; label.(nm) = {'time since birth', 'wet weight'};
  temp.(nm) = C2K(TT(i)); units.temp.(nm) = 'K'; label.temp.(nm) = 'temperature';
  bibkey.(nm) = 'FayoMich1997';
  if i <= 4
    comment.(nm) = sprintf('paper sludge, %d C; 7 containers x 5 worms; digitised from Fig. 1', TT(i));
  else
    comment.(nm) = sprintf('horse manure + peat, %d C; 7 containers x 5 worms; digitised from Fig. 2', TT(i));
  end
end

% -- time - wet weight, artificial soil + horse manure (KovaStje2023) --------
data.tW_K23 = [0 0.01; 14 0.25; 28 0.51; 42 1.20; 63 1.80; 84 1.78; 105 1.89; 126 2.00; 197 2.29];
units.tW_K23 = {'d', 'g'}; label.tW_K23 = {'time since birth', 'wet weight'};
temp.tW_K23 = C2K(20); units.temp.tW_K23 = 'K'; label.temp.tW_K23 = 'temperature';
bibkey.tW_K23 = 'KovaStje2023'; comment.tW_K23 = 'OECD artificial soil fed horse manure, control group; digitised from Fig. 3';

% -- time - wet weight of adults in a population culture (PodoKost2020) -----
% Mature worms of unknown age in a dense culture; weight drops after 250 d. Shown for comparison
% only (weight 0), not used in estimation.
data.tW_P20 = [0 0.93; 28 1.42; 56 1.72; 84 2.14; 112 2.48; 140 2.67; 168 2.86; 196 2.97; 224 2.97; 252 2.98; 280 2.72; 308 2.65; 336 2.61; 364 2.28];
units.tW_P20 = {'d', 'g'}; label.tW_P20 = {'time', 'wet weight'};
temp.tW_P20 = C2K(18); units.temp.tW_P20 = 'K'; label.temp.tW_P20 = 'temperature';
bibkey.tW_P20 = 'PodoKost2020'; comment.tW_P20 = 'horticultural soil + kitchen waste, population culture; for comparison only';

% -- temperature - age at birth (FayoMich1997, Table 3) ----------------------
data.Tab = [15 51.5; 20 36; 25 36];
data.Tab(:,1) = C2K(data.Tab(:,1));
units.Tab = {'K', 'd'}; label.Tab = {'temperature', 'age at birth'};
bibkey.Tab = 'FayoMich1997';
comment.Tab = 'time to 50% hatching in brown peat; 51-52 d at 15 C; >90 d at 10 C (censored, not used)';

% -- temperature - time since birth at puberty (FayoMich1997, full clitellum) -
data.Ttp_ps = [10 104; 15 62; 20 62; 25 62];
data.Ttp_ps(:,1) = C2K(data.Ttp_ps(:,1));
units.Ttp_ps = {'K', 'd'}; label.Ttp_ps = {'temperature', 'time since birth at puberty'};
bibkey.Ttp_ps = 'FayoMich1997'; comment.Ttp_ps = 'paper sludge; full clitellum; observation interval about 20 d';
data.Ttp_hm = [10 145; 15 104; 20 83; 25 62];
data.Ttp_hm(:,1) = C2K(data.Ttp_hm(:,1));
units.Ttp_hm = {'K', 'd'}; label.Ttp_hm = {'temperature', 'time since birth at puberty'};
bibkey.Ttp_hm = 'FayoMich1997'; comment.Ttp_hm = 'horse manure + peat; full clitellum; observation interval about 20 d';

% -- temperature - cumulative embryo production at 189 d (FayoMich1997) -------
data.TN_ps = [10 9; 15 58; 20 82; 25 85];
data.TN_ps(:,1) = C2K(data.TN_ps(:,1));
data.TN_ps(:,2) = 1.02 * data.TN_ps(:,2); % cocoons to embryos
units.TN_ps = {'K', '#'}; label.TN_ps = {'temperature', 'cumulative embryos per worm at 189 d'};
bibkey.TN_ps = 'FayoMich1997'; comment.TN_ps = 'paper sludge; cocoons per worm by day 189 from hatching x 1.02 hatchlings/cocoon';

% -- temperature - reproduction rate at 126-145 d (FayoMich1997, Table 2) -----
data.TR_ps = [15 0.57; 20 0.68; 25 0.74];
data.TR_ps(:,1) = C2K(data.TR_ps(:,1)); data.TR_ps(:,2) = 1.02 * data.TR_ps(:,2);
units.TR_ps = {'K', '#/d'}; label.TR_ps = {'temperature', 'reproduction rate at 126-145 d'};
bibkey.TR_ps = 'FayoMich1997'; comment.TR_ps = 'paper sludge; mean cocoons/worm/d in the 126-145 d interval x 1.02';
data.TR_hm = [15 0.37; 20 0.35; 25 0.51];
data.TR_hm(:,1) = C2K(data.TR_hm(:,1)); data.TR_hm(:,2) = 1.02 * data.TR_hm(:,2);
units.TR_hm = {'K', '#/d'}; label.TR_hm = {'temperature', 'reproduction rate at 126-145 d'};
bibkey.TR_hm = 'FayoMich1997'; comment.TR_hm = 'horse manure + peat; checked against Table 2 (25 C is 0.51, old entry had 0.57)';

%% set weights for all real data
weights = setweights(data, []);
weights.am = 0.1 * weights.am;
weights.Li = 0.2 * weights.Li;
weights.Wwb_20 = 0.5 * weights.Wwb_20;
weights.tW_P20 = 0 * weights.tW_P20;
for i = 1:length(nms)
  weights.(['tW_', nms{i}]) = 2 * weights.(['tW_', nms{i}]);
end
weights.Tab = 2 * weights.Tab;
weights.Ttp_ps = 2 * weights.Ttp_ps;
weights.Ttp_hm = 2 * weights.Ttp_hm;
weights.TN_ps = 2 * weights.TN_ps;

%% set pseudodata and respective weights
[data, units, label, weights] = addpseudodata(data, units, label, weights);

%% pack auxData and txtData for output
auxData.temp = temp;
txtData.units = units;
txtData.label = label;
txtData.bibkey = bibkey;
txtData.comment = comment;

%% Group plots
set1 = {'tW_V92_25', 'tW_V91', 'tW_V92_15'}; subtitle1 = {'ViljRein1991, 1992: 25, 25, 15 C, cattle manure'};
set2 = {'tW_ps25', 'tW_ps20', 'tW_ps15', 'tW_ps10'}; subtitle2 = {'FayoMich1997: 25, 20, 15, 10 C, paper sludge'};
set3 = {'tW_hm25', 'tW_hm20', 'tW_hm15', 'tW_hm10'}; subtitle3 = {'FayoMich1997: 25, 20, 15, 10 C, horse manure'};
set4 = {'Ttp_ps', 'Ttp_hm'}; subtitle4 = {'FayoMich1997: paper sludge, horse manure'};
set5 = {'TR_ps', 'TR_hm'}; subtitle5 = {'FayoMich1997: paper sludge, horse manure'};
metaData.grp.sets = {set1, set2, set3, set4, set5};
metaData.grp.subtitle = {subtitle1, subtitle2, subtitle3, subtitle4, subtitle5};

%% Discussion points
D1 = 'kap_R = 0.95/2, as for all hermaphrodites in the collection; reproduction data are embryos (hatchlings) per worm, not cocoons.';
D2 = 'Temperature is modelled with an upper boundary (T_H, T_AH): paper-sludge maturation and cocoon production level off between 20 and 25 C (FayoMich1997).';
D3 = 'Scaled functional responses are estimated per food: cattle manure (f_cm), paper sludge (f_ps), horse manure + peat (f_hm), artificial soil + horse manure (f_as).';
D4 = 'Weights include gut content; no gut-voided weights are available for this species.';
D5 = 'Life span is a guess; no data were found.';
D6 = 'JageRein2006 analysed the ViljRein1992 data with a DEB-based model and found that temperature scales growth and reproduction by the same factor, which supports a single Arrhenius temperature.';
metaData.discussion = struct('D1', D1, 'D2', D2, 'D3', D3, 'D4', D4, 'D5', D5, 'D6', D6);

%% Facts
F1 = 'Obligately amphimictic hermaphrodite; copulation is needed for cocoon production.';
metaData.bibkey.F1 = 'ViljRein1991';
F2 = 'Most cocoons give one hatchling (1.02-1.2 per hatched cocoon); hatching success varies from 20% to 100% between studies.';
metaData.bibkey.F2 = {'ViljRein1991', 'ViljRein1992', 'FayoMich1997'};
F3 = 'Epigeic to epi-endogeic; prefers about 75% substrate moisture.';
metaData.bibkey.F3 = 'MuyiRein1994';
metaData.facts = struct('F1', F1, 'F2', F2, 'F3', F3);

%% Links
% TODO before submission: check every id below; the old entry's ids were not verified.
metaData.links.id_CoL = '';
metaData.links.id_ITIS = '';
metaData.links.id_EoL = '';
metaData.links.id_Wiki = 'Dendrobaena_veneta';
metaData.links.id_ADW = '';
metaData.links.id_Taxo = '';
metaData.links.id_WoRMS = '';
metaData.links.id_GBIF = '';

%% References
bibkey = 'Wiki'; type = 'Misc'; bib = ...
'howpublished = {\url{https://en.wikipedia.org/wiki/Dendrobaena_veneta}}';
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'Kooy2010'; type = 'Book'; bib = [ ...
'author = {Kooijman, S.A.L.M.}, ' ...
'year = {2010}, ' ...
'title  = {Dynamic Energy Budget theory for metabolic organisation}, ' ...
'publisher = {Cambridge Univ. Press, Cambridge}, ' ...
'pages = {Table 4.2 (page 150), 8.1 (page 300)}, ' ...
'howpublished = {\url{../../../bib/Kooy2010.html}}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'ViljRein1991'; type = 'Article'; bib = [ ...
'author = {Viljoen, S. A. and Reinecke, A. J. and Hartman, L.}, ' ...
'year = {1991}, ' ...
'title = {Life-cycle of the {E}uropean compost worm \emph{Dendrobaena veneta} ({O}ligochaeta)}, ' ...
'journal = {South African Journal of Zoology}, ' ...
'volume = {26}, ' ...
'number = {1}, ' ...
'pages = {43--48}, ' ...
'doi = {10.1080/02541858.1991.11448229}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'ViljRein1992'; type = 'Article'; bib = [ ...
'author = {Viljoen, S. A. and Reinecke, A. J. and Hartman, L.}, ' ...
'year = {1992}, ' ...
'title = {The influence of temperature on the life-cycle of \emph{Dendrobaena veneta} ({O}ligochaeta)}, ' ...
'journal = {Soil Biology and Biochemistry}, ' ...
'volume = {24}, ' ...
'number = {12}, ' ...
'pages = {1341--1344}, ' ...
'doi = {10.1016/0038-0717(92)90115-E}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'FayoMich1997'; type = 'Article'; bib = [ ...
'author = {Fayolle, L. and Michaud, H. and Cluzeau, D. and Stawiecki, J.}, ' ...
'year = {1997}, ' ...
'title = {Influence of temperature and food source on the life cycle of the earthworm \emph{Dendrobaena veneta} ({O}ligochaeta)}, ' ...
'journal = {Soil Biology and Biochemistry}, ' ...
'volume = {29}, ' ...
'number = {3/4}, ' ...
'pages = {747--750}, ' ...
'doi = {10.1016/S0038-0717(96)00023-5}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'KovaStje2023'; type = 'Article'; bib = [ ...
'author = {Kova\v{c}evi\''{c}, M. and Stjepanovi\''{c}, N. and Zeli\''{c}, L. and Lon\v{c}ari\''{c}, \v{Z}.}, ' ...
'year = {2023}, ' ...
'title = {Effects of Tebuconazole on the Earthworm \emph{Dendrobaena veneta}: Full Life Cycle Approach}, ' ...
'journal = {Agriculture}, ' ...
'volume = {13}, ' ...
'pages = {2119}, ' ...
'doi = {10.3390/agriculture13112119}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'PodoKost2020'; type = 'Article'; bib = [ ...
'author = {Podolak, A. and Kostecka, J. and Mazur-P\k{a}czka, A. and Garczy\''{n}ska, M. and P\k{a}czka, G. and Szura, R.}, ' ...
'year = {2020}, ' ...
'title = {Life Cycle of the \emph{Eisenia fetida} and \emph{Dendrobaena veneta} Earthworms ({O}ligohaeta, {L}umbricidae)}, ' ...
'journal = {Journal of Ecological Engineering}, ' ...
'volume = {21}, ' ...
'number = {1}, ' ...
'pages = {40--45}, ' ...
'doi = {10.12911/22998993/113410}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'HackHack2019'; type = 'Article'; bib = [ ...
'author = {Hackenberger, D. K. and Hackenberger, D. K. and \DJ{}er\dj{}, T. and Hackenberger, B. K.}, ' ...
'year = {2019}, ' ...
'title = {{ErIK} - a software-based identification key for earthworm species of {C}roatia}, ' ...
'journal = {Zootaxa}, ' ...
'volume = {4613}, ' ...
'number = {3}, ' ...
'doi = {10.11646/zootaxa.4613.3.11}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'MuyiRein1994'; type = 'Article'; bib = [ ...
'author = {Muyima, N. Y. O. and Reinecke, A. J. and Viljoen-Reinecke, S. A.}, ' ...
'year = {1994}, ' ...
'title = {Moisture requirements of \emph{Dendrobaena veneta} ({O}ligochaeta), a candidate for vermicomposting}, ' ...
'journal = {Soil Biology and Biochemistry}, ' ...
'volume = {26}, ' ...
'pages = {973--976}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'JageRein2006'; type = 'Article'; bib = [ ...
'author = {Jager, T. and Reinecke, S. A. and Reinecke, A. J.}, ' ...
'year = {2006}, ' ...
'title = {Using process-based modelling to analyse earthworm life cycles}, ' ...
'journal = {Soil Biology and Biochemistry}, ' ...
'volume = {38}, ' ...
'pages = {1--6}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
