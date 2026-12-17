function [data, auxData, metaData, txtData, weights] = mydata_Octodrilus_complanatus
% AmP entry for Octodrilus complanatus (Duges, 1828). Draft, Dec 2026.
% Data study: docs/data_study/Octodrilus_complanatus.md; records: data/new_species/Octodrilus_complanatus_extracted.csv
%
% Conventions: birth = hatching; reproduction in embryos per worm per day (one embryo per cocoon);
% fresh weights with gut content. All data: MonrAira2007, Galician maize-field population,
% field soil with cow manure ad libitum, 20 +- 2 C, worms reared singly in 250 ml vessels.
%
% TODO before estimation/submission:
%  * life span: no data (not included)
%  * no temperature data (T_A fixed at the A. longa value)
%  * check database ids and ecoCodes against the AmP code lists; order follows AmP (Haplotaxida)

%% set metaData
metaData.phylum     = 'Annelida';
metaData.class      = 'Clitellata';
metaData.order      = 'Haplotaxida';
metaData.family     = 'Lumbricidae';
metaData.species    = 'Octodrilus_complanatus';
metaData.species_en = 'earthworm';

metaData.ecoCode.climate = {'Cs', 'Cf'};
metaData.ecoCode.ecozone = {'TPa'};
metaData.ecoCode.habitat = {'0iTh'};
metaData.ecoCode.embryo  = {'Tt'};
metaData.ecoCode.migrate = {};
metaData.ecoCode.food    = {'biD'};
metaData.ecoCode.gender  = {'Hh'};
metaData.ecoCode.reprod  = {'O'};

metaData.T_typical  = C2K(15); % K, body temp
metaData.data_0     = {'ab'; 'tp'; 'Ww0'; 'Wwb'; 'Wwp'; 'Wwi'; 'Ri'};
metaData.data_1     = {'t-Ww'};
metaData.COMPLETE = 2.3; % using criteria of LikaKear2011

metaData.author   = {'Domagoj K. Hackenberger'};
metaData.date_subm = [2026 12 17];
metaData.email    = {'dhackenb@irb.hr'};
metaData.address  = {'Ruder Boskovic Institute, Zagreb, Croatia'};

%% set data
% zero-variate data
data.ab = 66;  units.ab = 'd';  label.ab = 'age at birth';  bibkey.ab = 'MonrAira2007';
  temp.ab = C2K(20);  units.temp.ab = 'K'; label.temp.ab = 'temperature';
  comment.ab = 'incubation 66 +- 2 d (range 50-70, n = 30)';
data.tp = 150;  units.tp = 'd';  label.tp = 'time since birth at puberty';  bibkey.tp = 'MonrAira2007';
  temp.tp = C2K(20);  units.temp.tp = 'K'; label.temp.tp = 'temperature';
  comment.tp = 'fully developed clitellum at 150 d (mean)';

data.Ww0 = 0.092;  units.Ww0 = 'g';  label.Ww0 = 'initial wet weight (cocoon)';  bibkey.Ww0 = 'MonrAira2007';
  comment.Ww0 = 'cocoon mass 92 +- 4 mg (6.9 x 4.8 mm); one hatchling per cocoon';
data.Wwb = 0.082;  units.Wwb = 'g';  label.Wwb = 'wet weight at birth';  bibkey.Wwb = 'MonrAira2007';
  comment.Wwb = 'hatchling mass 82 +- 3 mg (range 60-100, n = 30)';
data.Wwp = 6.1;  units.Wwp = 'g';  label.Wwp = 'wet weight at puberty';  bibkey.Wwp = 'MonrAira2007';
  comment.Wwp = 'mean weight at sexual maturity (150 d) 6.1 +- 0.2 g';
data.Wwi = 8.2;  units.Wwi = 'g';  label.Wwi = 'ultimate wet weight';  bibkey.Wwi = 'MonrAira2007';
  comment.Wwi = 'stationary phase from 210 d, 8.2 +- 0.2 g';

data.Ri = 0.82/7;  units.Ri = '#/d';  label.Ri = 'reproduction rate';  bibkey.Ri = 'MonrAira2007';
  temp.Ri = C2K(20);  units.temp.Ri = 'K'; label.temp.Ri = 'temperature';
  comment.Ri = '0.82 +- 0.14 cocoons/worm/week after mating (results); the abstract gives 52 cocoons/worm/yr (0.14/d), which does not match; one embryo per cocoon; hatchability 55% not included';

% uni-variate data
% time - wet weight, MonrAira2007 Fig. 1 (open access PDF; read from a 4x screenshot of the figure,
% ticks pixel-mapped, symbol centre = midpoint of symbol plus symmetric error bar). Text checks:
% 1.03 g at 75 d (fig. 0.99), 6.1 g at 150 d (6.12), 8.2 g from 210 d (8.14). The 0 d symbol merges
% with the axis, so the hatchling mass from the text (82 mg) is used there.
data.tW = [0 0.082; 15 0.17; 30 0.25; 45 0.40; 60 0.53; 75 0.99; 90 2.04; 105 3.18; 120 4.57; 135 5.49; 150 6.12; 165 7.11; 180 7.50; 195 8.04; 210 8.14; 225 8.23];
units.tW = {'d', 'g'}; label.tW = {'time since birth', 'wet weight'};
temp.tW = C2K(20); units.temp.tW = 'K'; label.temp.tW = 'temperature';
bibkey.tW = 'MonrAira2007';
comment.tW = 'singly reared worms, field soil + cow manure ad libitum, means of n = 30; digitised from Fig. 1';

%% set weights for all real data
weights = setweights(data, []);
weights.tW = 2 * weights.tW;

%% set pseudodata and respective weights
[data, units, label, weights] = addpseudodata(data, units, label, weights);

%% pack auxData and txtData for output
auxData.temp = temp;
txtData.units = units;
txtData.label = label;
txtData.bibkey = bibkey;
txtData.comment = comment;

%% Discussion points
D1 = 'kap_R = 0.95/2: amphimictic hermaphrodite (cocoon production started 34 +- 3 d after mating).';
D2 = 'The growth curve is sigmoid in weight with a slow first 60 d (0.5 g at 60 d); von Bertalanffy growth in length may underpredict the early weights.';
D3 = 'The cocoon rate in the results (0.82 per week) and in the abstract (52 per year) disagree; the results value is used.';
metaData.discussion = struct('D1', D1, 'D2', D2, 'D3', D3);

%% Facts
F1 = 'Large anecic to endo-anecic species of grasslands and pastures in southern Europe and North Africa; abundant in maize fields of NW Spain.';
metaData.bibkey.F1 = 'MonrAira2007';
F2 = 'Field adults show reproductive arrest in summer (undeveloped ovaries, empty spermathecae).';
metaData.bibkey.F2 = 'MonrAira2007';
metaData.facts = struct('F1', F1, 'F2', F2);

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
bibkey = 'MonrAira2007'; type = 'Article'; bib = [ ...
'author = {Monroy, F. and Aira, M. and Gago, J. \''{A}. and Dom\''{i}nguez, J.}, ' ...
'year = {2007}, ' ...
'title = {Life cycle of the earthworm \emph{Octodrilus complanatus} ({O}ligochaeta, {L}umbricidae)}, ' ...
'journal = {Comptes Rendus Biologies}, ' ...
'volume = {330}, ' ...
'pages = {389--391}, ' ...
'doi = {10.1016/j.crvi.2007.03.016}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
