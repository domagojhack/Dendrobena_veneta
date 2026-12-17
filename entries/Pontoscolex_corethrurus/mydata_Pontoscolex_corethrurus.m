function [data, auxData, metaData, txtData, weights] = mydata_Pontoscolex_corethrurus
% AmP entry for Pontoscolex corethrurus (Mueller, 1857). MINIMAL DRAFT, Dec 2026.
% Data study: docs/data_study/Pontoscolex_corethrurus.md; records: data/new_species/Pontoscolex_corethrurus_extracted.csv
%
% Created because ab, tp, weights and a reproduction rate exist in verifiable sources, but most come
% from abstracts and a review table, not from full texts. Treat as a starting point.
%
% Conventions: birth = hatching; reproduction in embryos per worm per day (one hatchling per cocoon);
% fresh weights with gut content.
%
% TODO before estimation/submission:
%  * BuchBrow2011 (Pedobiologia 54S: S19-S25) full text: growth curves for 4 diets over 50 weeks,
%    hatchling mass, cocoon production; not accessible here (abstract and the 2010 conference abstract used)
%  * Ri comes from a review table (BaroLave1999 Table 3.2b, citing Lavelle et al. 1987); temperature not
%    given there, 25 C assumed (the review says reproduction needs > 23 C). Check Lavelle et al. 1987.
%  * cocoon mass (about 28-39 mg) and incubation (34-40 d) in BaroLave1999 Table 3.2b could not be tied
%    to their columns in the text extraction; not used
%  * P. corethrurus is a cryptic species complex: record the lineage/origin of any new data
%  * check database ids and ecoCodes; order follows AmP (Haplotaxida), current name Crassiclitellata

%% set metaData
metaData.phylum     = 'Annelida';
metaData.class      = 'Clitellata';
metaData.order      = 'Haplotaxida';
metaData.family     = 'Rhinodrilidae';
metaData.species    = 'Pontoscolex_corethrurus';
metaData.species_en = 'brown worm';

metaData.ecoCode.climate = {'A'};
metaData.ecoCode.ecozone = {'TN', 'TA', 'TO'};
metaData.ecoCode.habitat = {'0iTh', '0iTf'};
metaData.ecoCode.embryo  = {'Tt'};
metaData.ecoCode.migrate = {};
metaData.ecoCode.food    = {'biD'};
metaData.ecoCode.gender  = {'Hh'};
metaData.ecoCode.reprod  = {'O'};

metaData.T_typical  = C2K(25); % K, body temp
metaData.data_0     = {'ab'; 'tp'; 'Wwb'; 'Wwi'; 'Ri'};
metaData.data_1     = {};
metaData.COMPLETE = 1.5; % using criteria of LikaKear2011

metaData.author   = {'Domagoj K. Hackenberger'};
metaData.date_subm = [2026 12 17];
metaData.email    = {'dhackenb@irb.hr'};
metaData.address  = {'Ruder Boskovic Institute, Zagreb, Croatia'};

%% set data
% zero-variate data; BuchBrow2011: tropical artificial soil + horse manure, 19.8 +- 4.1 C (room)
data.ab = 34;  units.ab = 'd';  label.ab = 'age at birth';  bibkey.ab = 'BuchBrow2011';
  temp.ab = C2K(20);  units.temp.ab = 'K'; label.temp.ab = 'temperature';
  comment.ab = 'new (white, transparent) cocoons hatched after 34 d (abstract; BuchBrow2010 give 33-34 d for white cocoons)';
data.tp = 8 * 365/12;  units.tp = 'd';  label.tp = 'time since birth at puberty';  bibkey.tp = 'BuchBrow2011';
  temp.tp = C2K(20);  units.temp.tp = 'K'; label.temp.tp = 'temperature';
  comment.tp = 'adults (clitellate) at 8 months; all fed worms mature by week 44; cocoon production began 3 months later';

data.Wwb = 0.052;  units.Wwb = 'g';  label.Wwb = 'wet weight at birth';  bibkey.Wwb = 'BuchBrow2010';
  comment.Wwb = 'newly hatched worms 0.052 g, 1.9 cm (conference abstract of the same study)';
data.Wwi = 0.72;  units.Wwi = 'g';  label.Wwi = 'ultimate wet weight';  bibkey.Wwi = 'BuchBrow2011';
  comment.Wwi = 'mean weight at week 44 with 10 g horse manure per 120 g soil (0.59-0.61 g with 5 g); field adults 0.6-1.25 g (BaroLave1999 Table 3.2a)';

data.Ri = 67.5/365;  units.Ri = '#/d';  label.Ri = 'reproduction rate';  bibkey.Ri = 'BaroLave1999';
  temp.Ri = C2K(25);  units.temp.Ri = 'K'; label.temp.Ri = 'temperature';
  comment.Ri = '67.5 cocoons/adult/yr (Lavelle et al. 1987, cited in Table 3.2b; other rows 25 and 27 per yr); one hatchling per cocoon; temperature not given, 25 C assumed';

%% set weights for all real data
weights = setweights(data, []);
weights.Ri = 0.5 * weights.Ri;
weights.Wwb = 0.5 * weights.Wwb;

%% set pseudodata and respective weights
[data, units, label, weights] = addpseudodata(data, units, label, weights);

%% pack auxData and txtData for output
auxData.temp = temp;
txtData.units = units;
txtData.label = label;
txtData.bibkey = bibkey;
txtData.comment = comment;

%% Discussion points
D1 = 'Parthenogenetic (BaroLave1999; BuchBrow2011), so kap_R = 0.95, not halved.';
D2 = 'Growth is about twice as fast at 25 C as at 20 C and reproduction needs more than 23 C (Lavelle et al. 1987, cited in BaroLave1999); the life cycle took 12 months at about 20 C (BuchBrow2011) but 3.5-4 months in warm regions of Mexico and India.';
D3 = 'T_A is fixed at the A. caliginosa value; the 2:1 growth ratio between 25 and 20 C would imply a much higher T_A (about 10000 K) and should be checked in the original.';
metaData.discussion = struct('D1', D1, 'D2', D2, 'D3', D3);

%% Facts
F1 = 'Endogeic (geophagous) peregrine species of tropical American origin, now pantropical and invasive in disturbed soils; a cryptic species complex.';
metaData.bibkey.F1 = 'BaroLave1999';
metaData.facts = struct('F1', F1);

%% Links
metaData.links.id_CoL = ''; metaData.links.id_ITIS = ''; metaData.links.id_EoL = '';
metaData.links.id_Wiki = 'Pontoscolex_corethrurus'; metaData.links.id_ADW = ''; metaData.links.id_Taxo = '';
metaData.links.id_WoRMS = ''; metaData.links.id_GBIF = '';

%% References
bibkey = 'Wiki'; type = 'Misc'; bib = ...
'howpublished = {\url{https://en.wikipedia.org/wiki/Pontoscolex_corethrurus}}';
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
bibkey = 'BuchBrow2011'; type = 'Article'; bib = [ ...
'author = {Buch, A. C. and Brown, G. G. and Niva, C. C. and Sautter, K. D.}, ' ...
'year = {2011}, ' ...
'title = {Life cycle of \emph{Pontoscolex corethrurus} ({M}\"{u}ller, 1857) in tropical artificial soil}, ' ...
'journal = {Pedobiologia}, ' ...
'volume = {54S}, ' ...
'pages = {S19--S25}, ' ...
'doi = {10.1016/j.pedobi.2011.07.007}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'BuchBrow2010'; type = 'Misc'; bib = [ ...
'author = {Buch, A. C. and Brown, G. G.}, ' ...
'year = {2010}, ' ...
'title = {Life cycle and development of \emph{Pontoscolex corethrurus} ({M}\"{u}ller, 1857) in tropical artificial soil}, ' ...
'note = {Abstract, 9th International Symposium on Earthworm Ecology, Xalapa, Mexico}, ' ...
'howpublished = {\url{https://www.alice.cnptia.embrapa.br/alice/bitstream/doc/866740/1/abstractsisee9p57.pdf}}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'BaroLave1999'; type = 'Incollection'; bib = [ ...
'author = {Barois, I. and Lavelle, P. and Brossard, M. and Tondoh, J. and Martinez, M. A. and Rossi, J. P. and Senapati, B. K. and Angeles, A. and Fragoso, C. and Jimenez, J. J. and Deca\"{e}ns, T. and Lattaud, C. and Kanyonyo, J. and Blanchart, E. and Chapuis, L. and Brown, G. and Moreno, A.}, ' ...
'year = {1999}, ' ...
'title = {Ecology of earthworm species with large environmental tolerance and/or extended distributions}, ' ...
'booktitle = {Earthworm Management in Tropical Agroecosystems}, ' ...
'editor = {Lavelle, P. and Brussaard, L. and Hendrix, P.}, ' ...
'publisher = {CABI Publishing, Wallingford}, ' ...
'pages = {57--85}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
