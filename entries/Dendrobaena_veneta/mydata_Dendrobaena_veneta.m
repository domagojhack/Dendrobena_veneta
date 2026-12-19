function [data, auxData, metaData, txtData, weights] = mydata_Dendrobaena_veneta
% AmP entry for Dendrobaena veneta (Rosa, 1886), the European nightcrawler.
% Rebuilt Dec 2026 from deb_matlab/mydata_Dendrobena_veneta.m (kept unchanged for reference).
% Changes against the old file are listed in entries/CHANGES.md.
% Data study: docs/data_study/Dendrobaena_veneta.md; extracted records: data/new_species/Dendrobaena_veneta_extracted.csv
%
% TODO before submission:
%  * maturation fraction vs age (ViljRein1991 Fig. 2, ViljRein1992 Fig. 2: hatched area charts) not digitised
%  * life span is still a guess; respiration (JO vs weight and T) not found for this species
%  * check database ids (CoL, ITIS, EoL, WoRMS, GBIF)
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
metaData.data_1     = {'t-Ww_T_f'; 't-N_T_f'; 'T-ab'; 'T-tp_f'; 'T-N_f'; 'T-JR_f'};

metaData.COMPLETE = 3.3; % using criteria of LikaKear2011 (Dec 2026: t-N curves at 4 temperatures and 2 foods added)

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
  comment.Wwb_25 = 'mean of 55 hatchlings, blotted, gut not voided; JageRein2006 give 23 mg (SD 5.2) for the day-old hatchlings of the same experiments';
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

% -- time - cumulative embryos per worm, Fayolle et al. 1997 (added Dec 2026) --
% Digitised from Figs 3 (paper sludge) and 4 (horse manure + peat) of the PDF in papers/ (rendered
% at 400 dpi; axis ticks pixel-mapped; error-bar caps used to locate means). Check values in the text:
% 189 d paper sludge 85/82/58/9 (text 85/82/58/9 cocoons/worm), horse manure 10 C 4.6 (text 4).
% Where two curves overlap (paper sludge 20 and 25 C at 104-166 d) the lines were traced on both
% sides of the time point and extrapolated; at 126 and 166 d the two were indistinguishable (same value).
% Cocoons x 1.02 hatchlings per hatched cocoon (Table 3) = embryos. Time is age since hatching.
data.tN_ps25 = [42 0; 62 5.5; 83 20.2; 104 34.2; 126 45.4; 145 59.4; 166 71.8; 189 85.9];
data.tN_ps20 = [42 0; 62 0.7; 83 15.0; 104 31.9; 126 45.4; 145 57.4; 166 71.8; 189 82.4];
data.tN_ps15 = [42 0; 62 0.7; 83  6.4; 104 18.0; 126 27.4; 145 38.4; 166 48.1; 189 58.4];
data.tN_ps10 = [42 0; 62 0;   83  0;   104  0;   126  0.6; 145  2.8; 166  6.3; 189  9.5];
data.tN_hm25 = [83 3.3; 104 11.0; 126 18.7; 145 29.4; 166 36.8; 189 46.1];
data.tN_hm20 = [83 0;   104  4.4; 126 11.2; 145 18.4; 166 24.7; 189 32.2];
data.tN_hm15 = [83 0;   104  2.8; 126  9.3; 145 16.5; 166 21.7; 189 30.9];
data.tN_hm10 = [83 0;   104  0;   126  0;   145  0;   166  2.4; 189  4.6];
nmsN = {'ps25','ps20','ps15','ps10','hm25','hm20','hm15','hm10'}; TTN = [25 20 15 10 25 20 15 10];
for i = 1:length(nmsN)
  nm = ['tN_', nmsN{i}];
  data.(nm)(:,2) = 1.02 * data.(nm)(:,2); % cocoons to embryos
  units.(nm) = {'d', '#'}; label.(nm) = {'time since birth', 'cumulative embryos per worm'};
  temp.(nm) = C2K(TTN(i)); units.temp.(nm) = 'K'; label.temp.(nm) = 'temperature';
  bibkey.(nm) = 'FayoMich1997';
  if i <= 4
    comment.(nm) = sprintf('paper sludge, %d C; digitised from Fig. 3; cocoons x 1.02', TTN(i));
  else
    comment.(nm) = sprintf('horse manure + peat, %d C; digitised from Fig. 4; cocoons x 1.02', TTN(i));
  end
end
comment.tN_hm20 = 'horse manure + peat, 20 C; Fig. 4 traced at 900 dpi (upper of the two middle lines); the symbols cannot be told apart, so the upper line is assigned to 20 C because worms matured earlier at 20 than at 15 C (83 vs 104 d)';
comment.tN_hm15 = 'horse manure + peat, 15 C; Fig. 4 traced at 900 dpi (lower of the two middle lines); assignment as for tN_hm20';

% -- time - cumulative embryos per clitellate worm, cattle manure (JageRein2006, Fig. 2) --
% Same experiment as ViljRein1992 (5 or 10 worms per container, 50 g manure per worm). Jager et al.
% re-expressed reproduction as cocoons per clitellate worm; read from the vector graphics of the
% PDF (exact symbol positions, every 5 d). Cocoons x 1.1 (25 C) or 1.2 (15 C) hatchlings per cocoon.
% The 10-worm sets start reproducing at a larger size and lower rate (density effect); they are
% kept for comparison only (weight 0), because the std model has no parameter for this effect.
data.tN_J5_25 = [40 0.0; 45 0.0; 50 0.0; 55 0.0; 60 0.0; 65 0.0; 70 1.1; 75 2.8; 80 3.5; 85 5.1; 90 6.5; 95 7.9; 100 9.1; 105 11.4; 110 14.1; 115 16.5; 120 19.0; 125 21.4; 130 23.7; 135 25.8; 140 28.4; 145 29.8; 150 31.1; 155 32.1; 160 33.9; 165 34.7; 170 35.4; 175 36.7; 180 37.9; 185 39.5; 190 40.7; 195 42.5; 200 44.7];
data.tN_J5_15 = [40 0.0; 45 0.0; 50 0.0; 55 0.0; 60 0.0; 65 0.0; 70 0.0; 75 0.0; 80 1.5; 85 2.6; 90 3.3; 95 4.1; 100 4.5; 105 5.2; 110 6.1; 115 6.9; 120 7.6; 125 8.5; 130 9.4; 135 10.6; 140 11.5; 145 12.4; 150 13.4; 155 14.2; 160 15.2; 165 16.4; 170 17.3; 175 18.4; 180 19.2; 185 20.8; 190 22.2; 195 23.3; 200 24.8];
data.tN_J10_25 = [40 0.0; 45 0.0; 50 0.0; 55 0.0; 60 0.0; 65 0.0; 70 0.0; 75 0.7; 80 1.4; 85 2.3; 90 3.1; 95 4.9; 100 6.1; 105 7.3; 110 9.1; 115 10.5; 120 11.7; 125 13.1; 130 14.5; 135 15.6; 140 16.6; 145 17.7; 150 19.1; 155 19.8; 160 20.7; 165 21.4; 170 22.1; 175 23.1];
data.tN_J10_15 = [40 0.0; 45 0.0; 50 0.0; 55 0.0; 60 0.0; 65 0.0; 70 0.0; 75 0.0; 80 0.0; 85 0.0; 90 0.0; 95 0.0; 100 0.2; 105 0.6; 110 1.0; 115 1.7; 120 2.4; 125 2.9; 130 3.4; 135 3.6; 140 3.8; 145 4.1; 150 4.7; 155 5.2; 160 6.1; 165 6.6; 170 7.3; 175 8.0; 180 9.4; 185 10.5; 190 11.7; 195 12.9; 200 14.2];
nmsJ = {'J5_25','J5_15','J10_25','J10_15'}; TTJ = [25 15 25 15]; hpc = [1.1 1.2 1.1 1.2];
for i = 1:length(nmsJ)
  nm = ['tN_', nmsJ{i}];
  data.(nm)(:,2) = hpc(i) * data.(nm)(:,2); % cocoons to embryos
  units.(nm) = {'d', '#'}; label.(nm) = {'time since birth', 'cumulative embryos per clitellate worm'};
  temp.(nm) = C2K(TTJ(i)); units.temp.(nm) = 'K'; label.temp.(nm) = 'temperature';
  bibkey.(nm) = 'JageRein2006';
  comment.(nm) = sprintf('cattle manure, %d C, %s worms per container; read from Fig. 2 (vector data); cocoons x %.1f', ...
    TTJ(i), nmsJ{i}(2:strfind(nmsJ{i},'_')-1), hpc(i));
end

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
weights.TN_ps = 0 * weights.TN_ps; % same data as the 189 d points of tN_ps10..25 (kept for comparison)
weights.tN_J10_25 = 0 * weights.tN_J10_25; % density effect: comparison only
weights.tN_J10_15 = 0 * weights.tN_J10_15;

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
set6 = {'tN_ps25', 'tN_ps20', 'tN_ps15', 'tN_ps10'}; subtitle6 = {'FayoMich1997: 25, 20, 15, 10 C, paper sludge'};
set7 = {'tN_hm25', 'tN_hm20', 'tN_hm15', 'tN_hm10'}; subtitle7 = {'FayoMich1997: 25, 20, 15, 10 C, horse manure'};
set8 = {'tN_J5_25', 'tN_J5_15', 'tN_J10_25', 'tN_J10_15'}; subtitle8 = {'JageRein2006: 25, 15 C at 5 worms; 25, 15 C at 10 worms (weight 0)'};
metaData.grp.sets = {set1, set2, set3, set4, set5, set6, set7, set8};
metaData.grp.subtitle = {subtitle1, subtitle2, subtitle3, subtitle4, subtitle5, subtitle6, subtitle7, subtitle8};

%% Discussion points
D1 = 'kap_R = 0.95/2, as for all hermaphrodites in the collection; reproduction data are embryos (hatchlings) per worm, not cocoons.';
D2 = 'Temperature is modelled with an upper boundary (T_H, T_AH): paper-sludge maturation and cocoon production level off between 20 and 25 C (FayoMich1997).';
D3 = 'Scaled functional responses are estimated per food: cattle manure (f_cm), paper sludge (f_ps), horse manure + peat (f_hm), artificial soil + horse manure (f_as).';
D4 = 'Weights include gut content; no gut-voided weights are available for this species.';
D5 = 'Life span is a guess; no data were found.';
D6 = 'JageRein2006 analysed the ViljRein1992 data with a DEB-based model and found that temperature scales growth and reproduction by the same factor, which supports a single Arrhenius temperature.';
D7 = 'JageRein2006 estimated T_A = 2810 K (5 worms per container) and 3870 K (10 worms) from growth and cumulative cocoons at 15 and 25 C; the within-study two-point values from incubation and maturation times are higher (4000-5400 K), so T_A is left free.';
D8 = 'At 10 worms per container reproduction started at a larger size (volumetric length 9.9 vs 8.6 mm) and the maximum rate was lower (0.31 vs 0.41 cocoons/d; JageRein2006); these sets are shown with weight 0.';
metaData.discussion = struct('D1', D1, 'D2', D2, 'D3', D3, 'D4', D4, 'D5', D5, 'D6', D6, 'D7', D7, 'D8', D8);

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
'pages = {1--6}, ' ...
'doi = {10.1016/j.soilbio.2005.04.009}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
