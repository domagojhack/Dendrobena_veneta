function [data, auxData, metaData, txtData, weights] = mydata_Hormogaster_elisae
% AmP entry for Hormogaster elisae Alvarez, 1977. Draft, Dec 2026.
% Data study: docs/data_study/Hormogaster_elisae.md; records: data/new_species/Hormogaster_elisae_extracted.csv
%
% Conventions: birth = hatching; reproduction in embryos per worm per day (one hatchling per cocoon);
% fresh weights with gut content. Source DiazHern2009 (Table I): El Molar (Madrid) population,
% worms reared singly in 150 g sieved field soil at 20% moisture, soil changed every 15 d.
%
% TODO before estimation/submission:
%  * rearing temperature for tp, Wwp, Wwi and am is "laboratory temperature" (not stated); 18 C is
%    assumed (the incubator temperature used in the same laboratory). Ask the authors.
%  * no growth curve published; individual weights were recorded every 15 d (ask the authors)
%  * check database ids and ecoCodes; order follows AmP (Haplotaxida), current name Crassiclitellata

%% set metaData
metaData.phylum     = 'Annelida';
metaData.class      = 'Clitellata';
metaData.order      = 'Haplotaxida';
metaData.family     = 'Hormogastridae';
metaData.species    = 'Hormogaster_elisae';
metaData.species_en = 'Iberian giant earthworm';

metaData.ecoCode.climate = {'Csa', 'BSk'};
metaData.ecoCode.ecozone = {'TPa'};
metaData.ecoCode.habitat = {'0iTh'};
metaData.ecoCode.embryo  = {'Tt'};
metaData.ecoCode.migrate = {};
metaData.ecoCode.food    = {'biD'};
metaData.ecoCode.gender  = {'Hh'};
metaData.ecoCode.reprod  = {'O'};

metaData.T_typical  = C2K(15); % K, body temp
metaData.data_0     = {'ab_T'; 'tp'; 'am'; 'Ww0'; 'Wwb'; 'Wwp'; 'Wwi'; 'Ri'};
metaData.data_1     = {};
metaData.COMPLETE = 2; % using criteria of LikaKear2011

metaData.author   = {'Domagoj K. Hackenberger'};
metaData.date_subm = [2026 12 17];
metaData.email    = {'dhackenb@irb.hr'};
metaData.address  = {'Ruder Boskovic Institute, Zagreb, Croatia'};

%% set data
% zero-variate data
data.ab_15 = 134.89;  units.ab_15 = 'd';  label.ab_15 = 'age at birth';  bibkey.ab_15 = 'DiazHern2009';
  temp.ab_15 = C2K(15);  units.temp.ab_15 = 'K'; label.temp.ab_15 = 'temperature';
  comment.ab_15 = 'incubation 134.89 +- 25.71 d at 15 C (n = 22), field-collected cocoons on moist filter paper';
data.ab_18 = 89.56;  units.ab_18 = 'd';  label.ab_18 = 'age at birth';  bibkey.ab_18 = 'DiazHern2009';
  temp.ab_18 = C2K(18);  units.temp.ab_18 = 'K'; label.temp.ab_18 = 'temperature';
  comment.ab_18 = 'incubation 89.56 +- 7.09 d at 18 C (n = 69), laboratory-laid cocoons';
data.tp = 484;  units.tp = 'd';  label.tp = 'time since birth at puberty';  bibkey.tp = 'DiazHern2009';
  temp.tp = C2K(18);  units.temp.tp = 'K'; label.temp.tp = 'temperature';
  comment.tp = 'clitellum at 484 +- 107 d (n = 52, range 270-705); genital papillae at 356 d (2.7 g); laboratory temperature not stated, 18 C assumed';
data.am = 36.5 * 365/12;  units.am = 'd';  label.am = 'life span';  bibkey.am = 'DiazHern2009';
  temp.am = C2K(18);  units.temp.am = 'K'; label.temp.am = 'temperature';
  comment.am = 'mean life span 36.5 +- 12.9 months (n = 55; 30.1 months including early deaths; 86 months in other cultures); 18 C assumed';

data.Ww0 = 0.1203;  units.Ww0 = 'g';  label.Ww0 = 'initial wet weight (cocoon)';  bibkey.Ww0 = 'DiazHern2009';
  comment.Ww0 = 'cocoon mass 120.3 +- 33.4 mg (n = 435); one hatchling per cocoon (one twin in all cocoons); lower than hatchling mass, see discussion';
data.Wwb = 0.149;  units.Wwb = 'g';  label.Wwb = 'wet weight at birth';  bibkey.Wwb = 'DiazHern2009';
  comment.Wwb = 'hatchling mass 149 +- 38.3 mg (n = 157)';
data.Wwp = 3.9;  units.Wwp = 'g';  label.Wwp = 'wet weight at puberty';  bibkey.Wwp = 'DiazHern2009';
  comment.Wwp = 'weight at clitellum appearance 3.9 +- 0.7 g (n = 52)';
data.Wwi = 6.2;  units.Wwi = 'g';  label.Wwi = 'ultimate wet weight';  bibkey.Wwi = 'DiazHern2009';
  comment.Wwi = 'maximum weight per worm 6.2 +- 1.8 g (n = 55; range 1.0-10.4)';

data.Ri = 2.10/365;  units.Ri = '#/d';  label.Ri = 'reproduction rate';  bibkey.Ri = 'DiazHern2009';
  temp.Ri = C2K(15);  units.temp.Ri = 'K'; label.temp.Ri = 'temperature';
  comment.Ri = '2.10 cocoons/worm/yr in microcosms at 15 C and 15% moisture (experiment 2; 2.29 with added fine soil, 1.70 in controls; 0.9 in experiment 1 at 13 and 18 C); one embryo per cocoon';

%% set weights for all real data
weights = setweights(data, []);
weights.am = 0.5 * weights.am;
weights.Ww0 = 0.5 * weights.Ww0;

%% set pseudodata and respective weights
[data, units, label, weights] = addpseudodata(data, units, label, weights);

%% pack auxData and txtData for output
auxData.temp = temp;
txtData.units = units;
txtData.label = label;
txtData.bibkey = bibkey;
txtData.comment = comment;

%% Discussion points
D1 = 'kap_R = 0.95/2: amphimictic hermaphrodite.';
D2 = 'T_A is free: incubation at 15 and 18 C (135 vs 90 d) implies a two-point T_A of about 11000 K, high for an earthworm.';
D3 = 'Mean hatchling mass (149 mg) exceeds mean cocoon mass (120 mg); the cocoons were partly field-collected in other years than the hatchlings, and hatchlings may have been weighed after some feeding. Ww0 has half weight.';
D4 = 'The rearing temperature for growth, maturation and life span is not stated (laboratory temperature); 18 C is assumed.';
metaData.discussion = struct('D1', D1, 'D2', D2, 'D3', D3, 'D4', D4);

%% Facts
F1 = 'Large endogeic, oligohumic worm endemic to the centre of the Iberian Peninsula; most abundant in sandy soils poor in organic matter; 76% of field cocoons at 20-30 cm depth.';
metaData.bibkey.F1 = 'DiazHern2009';
F2 = 'Aestivates in summer in mucus-lined chambers at low soil moisture (10% dry mass), losing about 42% of body weight; recovers within about 2 weeks at 20% moisture.';
metaData.bibkey.F2 = 'DiazRuiz2006';
F3 = 'Clitellum develops mainly from October to March; field maturity at about 1.5 yr, followed by 2-3 reproductive years.';
metaData.bibkey.F3 = 'DiazHern2009';
metaData.facts = struct('F1', F1, 'F2', F2, 'F3', F3);

%% Links
metaData.links.id_CoL = ''; metaData.links.id_ITIS = ''; metaData.links.id_EoL = '';
metaData.links.id_Wiki = ''; metaData.links.id_ADW = ''; metaData.links.id_Taxo = '';
metaData.links.id_WoRMS = ''; metaData.links.id_GBIF = '';

%% References
bibkey = 'Kooy2010'; type = 'Book'; bib = [ ...
'author = {Kooijman, S.A.L.M.}, ' ...
'year = {2010}, ' ...
'title  = {Dynamic Energy Budget theory for metabolic organisation}, ' ...
'publisher = {Cambridge Univ. Press, Cambridge}, ' ...
'pages = {Table 4.2 (page 150), 8.1 (page 300)}, ' ...
'howpublished = {\url{../../../bib/Kooy2010.html}}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'DiazHern2009'; type = 'Article'; bib = [ ...
'author = {D\''{i}az Cos\''{i}n, D. J. and Hern\''{a}ndez, P. and Trigo, D. and Fern\''{a}ndez, R. and Novo, M.}, ' ...
'year = {2009}, ' ...
'title = {Algunos aspectos del ciclo biol\''{o}gico del endemismo ib\''{e}rico \emph{Hormogaster elisae} \''{A}lvarez, 1977 ({O}ligochaeta, {H}ormogastridae) en cultivos de laboratorio}, ' ...
'journal = {Boletin de la Real Sociedad Espanola de Historia Natural. Seccion Biologica}, ' ...
'volume = {103}, ' ...
'number = {1-4}, ' ...
'pages = {49--56}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'DiazRuiz2006'; type = 'Article'; bib = [ ...
'author = {D\''{i}az Cos\''{i}n, D. J. and Ruiz, M. P. and Ramajo, M. and Guti\''{e}rrez, M.}, ' ...
'year = {2006}, ' ...
'title = {Is the aestivation of the earthworm \emph{Hormogaster elisae} a paradiapause?}, ' ...
'journal = {Invertebrate Biology}, ' ...
'volume = {125}, ' ...
'number = {3}, ' ...
'pages = {250--255}, ' ...
'doi = {10.1111/j.1744-7410.2006.00057.x}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
