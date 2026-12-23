function [data, auxData, metaData, txtData, weights] = mydata_Lampito_mauritii
% AmP entry for Lampito mauritii Kinberg, 1867. Draft, Dec 2026 (round 3).
% Data study: docs/data_study/Lampito_mauritii.md; records: data/new_species/Lampito_mauritii_extracted.csv
%
% Conventions: birth = hatching; reproduction in embryos per worm per day (cocoons/d x hatchlings per
% cocoon; hatching success not included); fresh weights with gut content.
% Two sources: BhatChau2002 (Tripura, India; field-collected worms in clay pots of pasture soil,
% room temperature; cocoon data, Table 2) and TripBhar2004 (Jodhpur, India; mixed organic bedding,
% incubators; growth at 15-35 C, Fig. 4A; reproduction at 30 C, text p. 282).
%
% TODO before estimation/submission:
%  * hatchling mass not reported (Wwb missing); weight at puberty not reported
%  * TripBhar2004 incubation time is printed as "1.7 +- 8.2 d" (typo in the paper); the implied value
%    (157.3 - 89.3 = 68 d) disagrees with BhatChau2002 (15 d) and the J. Environ. Biol. 2007 abstract
%    (26.7 d); kept with weight 0
%  * growth curves start at one-week-old juveniles of 0.13 g, not at birth; the plateau weight falls with
%    temperature below 25 C (0.31 g at 15 C), which constant f cannot reproduce: 15 and 20 C sets weight 0.5
%  * 35 C set weight 0 (above the growth optimum; no T_H in this draft)
%  * the full text of the 2007 J. Environ. Biol. 28:803-812 life-cycle paper (360 d, 30 C, three
%    substrates) would add a full growth curve and reproduction to 360 d
%  * check database ids and ecoCodes against the AmP code lists; order follows AmP (Haplotaxida)

%% set metaData
metaData.phylum     = 'Annelida';
metaData.class      = 'Clitellata';
metaData.order      = 'Haplotaxida';
metaData.family     = 'Megascolecidae';
metaData.species    = 'Lampito_mauritii';
metaData.species_en = 'earthworm';

metaData.ecoCode.climate = {'Aw', 'BSh'};
metaData.ecoCode.ecozone = {'TO'};
metaData.ecoCode.habitat = {'0iTh'};
metaData.ecoCode.embryo  = {'Tt'};
metaData.ecoCode.migrate = {};
metaData.ecoCode.food    = {'biD'};
metaData.ecoCode.gender  = {'Hh'};
metaData.ecoCode.reprod  = {'O'};

metaData.T_typical  = C2K(28); % K, body temp
metaData.data_0     = {'ab'; 'tp'; 'Ww0'; 'Wwi'; 'Ri'};
metaData.data_1     = {'t-Ww_T'};
metaData.COMPLETE = 2.3; % using criteria of LikaKear2011

metaData.author   = {'Domagoj K. Hackenberger'};
metaData.date_subm = [2026 12 23];
metaData.email    = {'dhackenb@irb.hr'};
metaData.address  = {'Ruder Boskovic Institute, Zagreb, Croatia'};

%% set data
% zero-variate data
data.ab = 14.93;  units.ab = 'd';  label.ab = 'age at birth';  bibkey.ab = 'BhatChau2002';
  temp.ab = C2K(29.71);  units.temp.ab = 'K'; label.temp.ab = 'temperature';
  comment.ab = 'development time 14.93 +- 0.51 d (n = 31) on moist filter paper; mean room temperature during incubation 29.71 C (Table 2)';
data.ab2 = 157.3 - 89.3;  units.ab2 = 'd';  label.ab2 = 'age at birth';  bibkey.ab2 = 'TripBhar2004';
  temp.ab2 = C2K(25);  units.temp.ab2 = 'K'; label.temp.ab2 = 'temperature';
  comment.ab2 = 'derived: egg-to-adult 157.3 d minus hatching-to-maturity 89.3 d (p. 282); the printed incubation time (1.7 +- 8.2 d) is a typo; cocoons on moist cotton at 25 +- 2 C; weight 0';
data.tp = 89.3;  units.tp = 'd';  label.tp = 'time since birth at puberty';  bibkey.tp = 'TripBhar2004';
  temp.tp = C2K(30);  units.temp.tp = 'K'; label.temp.tp = 'temperature';
  comment.tp = 'sexual maturity within 89.3 +- 4.7 d (p. 282), reared at the optimum conditions found (30 C, 60% moisture, pH 7.5)';

data.Ww0 = 0.0206;  units.Ww0 = 'g';  label.Ww0 = 'initial wet weight (cocoon)';  bibkey.Ww0 = 'BhatChau2002';
  comment.Ww0 = 'fresh cocoon mass 20.6 +- 0.8 mg (n = 40), 1.67 hatchlings per cocoon (Table 2); predicted as 1.67 eggs';
data.Wwi = 0.993;  units.Wwi = 'g';  label.Wwi = 'ultimate wet weight';  bibkey.Wwi = 'TripBhar2004';
  comment.Wwi = 'maximum mean biomass 0.993 +- 0.063 g/worm at 30 C after 75 d (p. 279); stable to 90 d (Fig. 4A)';

data.Ri = 1.7/ 30 * 1.3;  units.Ri = '#/d';  label.Ri = 'reproduction rate';  bibkey.Ri = 'TripBhar2004';
  temp.Ri = C2K(30);  units.temp.Ri = 'K'; label.temp.Ri = 'temperature';
  comment.Ri = '1.7 +- 0.7 cocoons/worm/month x 1.3 +- 0.3 hatchlings per cocoon (p. 282); 6 adults per pot, 90 d; hatching success 80.7% not included';
data.Ri2 = 43/ 365 * 1.67;  units.Ri2 = '#/d';  label.Ri2 = 'reproduction rate';  bibkey.Ri2 = 'BhatChau2002';
  temp.Ri2 = C2K(28);  units.temp.Ri2 = 'K'; label.temp.Ri2 = 'temperature';
  comment.Ri2 = '43 cocoons/worm/yr x 1.67 hatchlings (Table 2); semi-continuous breeder, no cocoons in winter; room temperature (monthly mean maxima 19.6-32.4 C), 28 C assumed; weight 0';

% uni-variate data
% time - wet weight at 5 temperatures, TripBhar2004 Fig. 4A (Drive PDF rendered at 400 dpi, read against
% the gridlines). Text checks at 75 d: 0.313 (fig. 0.31), 0.583 (0.58), 0.905 (0.90), 0.993 (0.99),
% 0.751 (0.75). t = 0 is the start of the experiment with one-week-old juveniles (0.13 g); 5 worms per pot,
% 3 pots, mixed bedding, 65-70% moisture. Points at 15 d overlap; read to about +- 0.02 g.
data.tW15 = [0 0.13; 15 0.15; 30 0.20; 45 0.21; 60 0.24; 75 0.31; 90 0.28];
data.tW20 = [0 0.13; 15 0.22; 30 0.37; 45 0.44; 60 0.475; 75 0.58; 90 0.53];
data.tW25 = [0 0.13; 15 0.275; 30 0.36; 45 0.72; 60 0.775; 75 0.90; 90 0.895];
data.tW30 = [0 0.13; 15 0.30; 30 0.61; 45 0.82; 60 0.93; 75 0.99; 90 0.95];
data.tW35 = [0 0.13; 15 0.20; 30 0.47; 45 0.61; 60 0.68; 75 0.75; 90 0.75];
Ts = [15 20 25 30 35];
for i = 1:5
  nm = ['tW', num2str(Ts(i))];
  units.(nm) = {'d', 'g'}; label.(nm) = {'time since start (juveniles 1 wk old)', 'wet weight'};
  temp.(nm) = C2K(Ts(i)); units.temp.(nm) = 'K'; label.temp.(nm) = 'temperature';
  bibkey.(nm) = 'TripBhar2004';
  comment.(nm) = ['mean of 3 pots x 5 worms at ', num2str(Ts(i)), ' C; digitised from Fig. 4A'];
end

%% set weights for all real data
weights = setweights(data, []);
weights.ab2 = 0;
weights.Ri2 = 0;
weights.tW15 = 0.5 * weights.tW15;
weights.tW20 = 0.5 * weights.tW20;
weights.tW35 = 0 * weights.tW35;

%% set pseudodata and respective weights
[data, units, label, weights] = addpseudodata(data, units, label, weights);

%% pack auxData and txtData for output
auxData.temp = temp;
txtData.units = units;
txtData.label = label;
txtData.bibkey = bibkey;
txtData.comment = comment;

%% Group plots
set1 = {'tW30', 'tW25', 'tW20', 'tW15', 'tW35'}; subtitle1 = {'TripBhar2004 data at 30, 25, 20, 15, 35 C'};
metaData.grp.sets = {set1};
metaData.grp.subtitle = {subtitle1};

%% Discussion points
D1 = 'kap_R = 0.95/2: hermaphrodite; mating was not observed in culture (BhatChau2002), reproduction mode not studied, amphimixis assumed.';
D2 = 'The three sources disagree on incubation time (15 d at 29.7 C, BhatChau2002; 26.7 d at 30 C, J. Environ. Biol. 2007 abstract; about 68 d at 25 C implied by TripBhar2004) and on hatchlings per cocoon (1.67, 3.2 and 1.3).';
D3 = 'Growth peaks at 30 C and is lower at 35 C (TripBhar2004); an upper thermal boundary (T_H) is needed before the 35 C set can be used.';
metaData.discussion = struct('D1', D1, 'D2', D2, 'D3', D3);

%% Facts
F1 = 'Native peregrine Indian megascolecid of pastures and sewage-rich soils; top-soil endogeic, phytogeophagous; used in vermicomposting in India.';
metaData.bibkey.F1 = {'BhatChau2002', 'TripBhar2004'};
F2 = 'Semi-continuous breeder in Tripura: cocoons from March to November, peaks in April and July, none in winter.';
metaData.bibkey.F2 = 'BhatChau2002';
F3 = 'Optimum for growth in mixed bedding: 30 C, 60% moisture, pH 7.5.';
metaData.bibkey.F3 = 'TripBhar2004';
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
bibkey = 'BhatChau2002'; type = 'Article'; bib = [ ...
'author = {Bhattacharjee, G. and Chaudhuri, P. S.}, ' ...
'year = {2002}, ' ...
'title = {Cocoon production, morphology, hatching pattern and fecundity in seven tropical earthworm species -- a laboratory-based investigation}, ' ...
'journal = {Journal of Biosciences}, ' ...
'volume = {27}, ' ...
'pages = {283--294}, ' ...
'note = {DOI not verified}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'TripBhar2004'; type = 'Article'; bib = [ ...
'author = {Tripathi, G. and Bhardwaj, P.}, ' ...
'year = {2004}, ' ...
'title = {Comparative studies on biomass production, life cycles and composting efficiency of \emph{Eisenia fetida} ({S}avigny) and \emph{Lampito mauritii} ({K}inberg)}, ' ...
'journal = {Bioresource Technology}, ' ...
'volume = {92}, ' ...
'pages = {275--283}, ' ...
'doi = {10.1016/j.biortech.2003.09.005}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
