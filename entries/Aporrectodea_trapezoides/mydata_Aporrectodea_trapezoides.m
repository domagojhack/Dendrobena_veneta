function [data, auxData, metaData, txtData, weights] = mydata_Aporrectodea_trapezoides
% AmP entry for Aporrectodea trapezoides (Duges, 1828). Draft, Dec 2026.
% Data study: docs/data_study/Aporrectodea_trapezoides.md; records: data/new_species/Aporrectodea_trapezoides_extracted.csv
%
% Conventions: birth = hatching; reproduction in embryos per worm per day = cocoons/d x mean
% hatchlings per hatched cocoon (hatching success not included); fresh weights with gut content.
% All data: FernNovo2010, El Molar (Madrid) population, 16 C, darkness, field soil at 25% moisture,
% dried cow manure at 1% of soil mass.
%
% TODO before estimation/submission:
%  * FernNovo2010 Fig. 1 (mean weight every 15 d for 490 d, n = 37) not digitised: the open copy on
%    ucm.es timed out from this workspace and the docta.ucm.es copy is restricted. The tW set below
%    uses the four phase means given in the text; replace it with the full figure.
%  * no temperature data for this species (T_A fixed at the A. caliginosa value)
%  * check database ids and ecoCodes against the AmP code lists (parthenogenesis: copy the codes of
%    the AmP Octolasion cyaneum entry); order follows AmP (Haplotaxida), current name Crassiclitellata

%% set metaData
metaData.phylum     = 'Annelida';
metaData.class      = 'Clitellata';
metaData.order      = 'Haplotaxida';
metaData.family     = 'Lumbricidae';
metaData.species    = 'Aporrectodea_trapezoides';
metaData.species_en = 'southern worm';

metaData.ecoCode.climate = {'Cs', 'Cf'};
metaData.ecoCode.ecozone = {'TPa', 'TA', 'TN'};
metaData.ecoCode.habitat = {'0iTh', '0iTf'};
metaData.ecoCode.embryo  = {'Tt'};
metaData.ecoCode.migrate = {};
metaData.ecoCode.food    = {'biD'};
metaData.ecoCode.gender  = {'Hh'};
metaData.ecoCode.reprod  = {'O'};

metaData.T_typical  = C2K(16); % K, body temp
metaData.data_0     = {'ab'; 'tp'; 'am'; 'Ww0'; 'Wwb'; 'Wwp'; 'Wwi'; 'Ri'};
metaData.data_1     = {'t-Ww'};
metaData.COMPLETE = 2.3; % using criteria of LikaKear2011

metaData.author   = {'Domagoj K. Hackenberger'};
metaData.date_subm = [2026 12 17];
metaData.email    = {'dhackenb@irb.hr'};
metaData.address  = {'Ruder Boskovic Institute, Zagreb, Croatia'};

%% set data
% zero-variate data
data.ab = 41.9;  units.ab = 'd';  label.ab = 'age at birth';  bibkey.ab = 'FernNovo2010';
  temp.ab = C2K(16);  units.temp.ab = 'K'; label.temp.ab = 'temperature';
  comment.ab = 'incubation 41.9 +- 9.6 d on filter paper (147 field-laid cocoons; includes the authors'' +7 d correction for laying within the 15 d collection interval)';
data.tp = 153.5;  units.tp = 'd';  label.tp = 'time since birth at puberty';  bibkey.tp = 'FernNovo2010';
  temp.tp = C2K(16);  units.temp.tp = 'K'; label.temp.tp = 'temperature';
  comment.tp = 'maturity (clitellum) reached between 142 and 165 d; midpoint used';
data.am = 490;  units.am = 'd';  label.am = 'life span';  bibkey.am = 'FernNovo2010';
  temp.am = C2K(16);  units.temp.am = 'K'; label.temp.am = 'temperature';
  comment.am = 'lower bound only: 100% survival to the end of the 490 d experiment; low weight';

data.Ww0 = 0.033;  units.Ww0 = 'g';  label.Ww0 = 'initial wet weight (cocoon)';  bibkey.Ww0 = 'FernNovo2010';
  comment.Ww0 = 'cocoon mass 33 +- 8 mg; 1.67 hatchlings per hatched cocoon, so predicted as 1.67 eggs';
data.Wwb = 0.0147;  units.Wwb = 'g';  label.Wwb = 'wet weight at birth';  bibkey.Wwb = 'FernNovo2010';
  comment.Wwb = 'hatchling mass 14.7 +- 6 mg (range 1.1-32.7 mg; singletons and twins pooled)';
data.Wwp = 1.005;  units.Wwp = 'g';  label.Wwp = 'wet weight at puberty';  bibkey.Wwp = 'FernNovo2010';
  comment.Wwp = 'weight at maturity 1.005 +- 0.172 g';
data.Wwi = 3.307;  units.Wwi = 'g';  label.Wwi = 'ultimate wet weight';  bibkey.Wwi = 'FernNovo2010';
  comment.Wwi = 'mean weight in the stationary phase (from 345 d) 3.307 +- 0.695 g';

data.Ri = 4.16/15 * 1.67;  units.Ri = '#/d';  label.Ri = 'reproduction rate';  bibkey.Ri = 'FernNovo2010';
  temp.Ri = C2K(16);  units.temp.Ri = 'K'; label.temp.Ri = 'temperature';
  comment.Ri = 'laboratory-reared worms kept singly: 4.16 +- 1.49 cocoons per 15 d (4.06 +- 1.26 in the growth experiment; 2.44 in groups of 3) x 1.67 hatchlings per hatched cocoon';

% uni-variate data
% time - wet weight: phase means given in the text (the full curve is in Fig. 1, not yet digitised)
data.tW = [0 0.0147; 60 0.101; 285 2.745; 345 3.307];
units.tW = {'d', 'g'}; label.tW = {'time since birth', 'wet weight'};
temp.tW = C2K(16); units.temp.tW = 'K'; label.temp.tW = 'temperature';
bibkey.tW = 'FernNovo2010';
comment.tW = 'single worms in 250 g soil, n = 37; weights at hatching, end of slow phase (60 d), end of exponential phase (285 d) and start of stationary phase (345 d) as given in the text';

%% set weights for all real data
weights = setweights(data, []);
weights.am = 0.1 * weights.am;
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
D1 = 'Obligately parthenogenetic in the studied population (no sperm in spermathecae of 40 field adults; isolated worms laid viable cocoons), so kap_R = 0.95, not halved.';
D2 = 'Cocoons hold 1.67 embryos on average (59% singletons, 38% twins), so cocoon mass is predicted as 1.67 egg masses and reproduction is in embryos/d.';
D3 = 'T_A is fixed at the A. caliginosa value (7976 K): the two belong to the same species complex and no temperature data exist for A. trapezoides.';
D4 = 'Life span is only a lower bound (all worms alive after 490 d) and has low weight.';
metaData.discussion = struct('D1', D1, 'D2', D2, 'D3', D3, 'D4', D4);

%% Facts
F1 = 'Endogeic, peregrine species of Mediterranean origin, now cosmopolitan in pastures and arable land (e.g. dominant in southern Australia).';
metaData.bibkey.F1 = {'FernNovo2010', 'Garn1994'};
F2 = 'Part of the Aporrectodea caliginosa species complex; most populations are parthenogenetic clones, with sporadic sexual forms.';
metaData.bibkey.F2 = 'FernAlmo2012';
F3 = 'Aestivates in summer: 5-25% of clitellate field worms after summer, rarely in the laboratory.';
metaData.bibkey.F3 = 'FernNovo2010';
metaData.facts = struct('F1', F1, 'F2', F2, 'F3', F3);

%% Links
metaData.links.id_CoL = ''; metaData.links.id_ITIS = ''; metaData.links.id_EoL = '';
metaData.links.id_Wiki = 'Aporrectodea_trapezoides'; metaData.links.id_ADW = ''; metaData.links.id_Taxo = '';
metaData.links.id_WoRMS = ''; metaData.links.id_GBIF = '';

%% References
bibkey = 'Wiki'; type = 'Misc'; bib = ...
'howpublished = {\url{https://en.wikipedia.org/wiki/Aporrectodea_trapezoides}}';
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
bibkey = 'FernNovo2010'; type = 'Article'; bib = [ ...
'author = {Fern\''{a}ndez, R. and Novo, M. and Guti\''{e}rrez, M. and Almod\''{o}var, A. and D\''{i}az Cos\''{i}n, D. J.}, ' ...
'year = {2010}, ' ...
'title = {Life cycle and reproductive traits of the earthworm \emph{Aporrectodea trapezoides} ({D}ug\`{e}s, 1828) in laboratory cultures}, ' ...
'journal = {Pedobiologia}, ' ...
'volume = {53}, ' ...
'number = {5}, ' ...
'pages = {295--299}, ' ...
'doi = {10.1016/j.pedobi.2010.01.003}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'FernAlmo2012'; type = 'Article'; bib = [ ...
'author = {Fern\''{a}ndez, R. and Almod\''{o}var, A. and Novo, M. and Simancas, B. and D\''{i}az Cos\''{i}n, D. J.}, ' ...
'year = {2012}, ' ...
'title = {Adding complexity to the complex: New insights into the phylogeny, diversification and origin of parthenogenesis in the \emph{Aporrectodea caliginosa} species complex ({O}ligochaeta, {L}umbricidae)}, ' ...
'journal = {Molecular Phylogenetics and Evolution}, ' ...
'volume = {64}, ' ...
'pages = {368--379}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'Garn1994'; type = 'Article'; bib = [ ...
'author = {Garnsey, R. B.}, ' ...
'year = {1994}, ' ...
'title = {Seasonal activity and aestivation of lumbricid earthworms in the midlands of {T}asmania}, ' ...
'journal = {Australian Journal of Soil Research}, ' ...
'volume = {32}, ' ...
'pages = {1355--1367}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
