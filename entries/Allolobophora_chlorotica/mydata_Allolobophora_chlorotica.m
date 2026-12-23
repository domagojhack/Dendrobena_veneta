function [data, auxData, metaData, txtData, weights] = mydata_Allolobophora_chlorotica
% AmP entry for Allolobophora chlorotica (Savigny, 1826), green earthworm. Draft, Dec 2026 (round 3).
% Data study: docs/data_study/Allolobophora_chlorotica.md; records: data/new_species/Allolobophora_chlorotica_extracted.csv
%
% Conventions: birth = hatching; reproduction in embryos per worm per day; fresh weights with gut content.
% Sources: HolmOste1991 (Danish population; cocoon incubation at 5-20 C, Table 1, verified PDF);
% LoweButt2005 (review; Fig. 3 growth of hatchlings at 15 C adapted from Lowe & Butt 2003, digitised;
% maturation and Butt 1997 cocoon rates in the text, i.e. secondary for those values).
%
% TODO before estimation/submission:
%  * primary sources not read: Butt 1997 (Pedobiologia 41:369-374, open access on ScienceDirect, PDF not
%    served to the automated browser) and Lowe & Butt 2003 (Pedobiologia 47:574-577); read them to check
%    the cocoon rates, embryos per cocoon (1 assumed here) and adult mass
%  * no Ww0, Wwp, Wwi or life span; Pedersen & Bjerre 1991 (Pedobiologia 35:35-39) has cocoon and
%    hatchling masses of lumbricids and may cover this species
%  * populations differ (Danish cocoons vs British growth and reproduction); the green and pink morphs
%    may be separate species (Lowe & Butt 2008) -- the entry mixes data of unknown morph
%  * check database ids and ecoCodes against the AmP code lists; order follows AmP (Haplotaxida)

%% set metaData
metaData.phylum     = 'Annelida';
metaData.class      = 'Clitellata';
metaData.order      = 'Haplotaxida';
metaData.family     = 'Lumbricidae';
metaData.species    = 'Allolobophora_chlorotica';
metaData.species_en = 'green earthworm';

metaData.ecoCode.climate = {'Cfb', 'Dfb'};
metaData.ecoCode.ecozone = {'TPa'};
metaData.ecoCode.habitat = {'0iTh'};
metaData.ecoCode.embryo  = {'Tt'};
metaData.ecoCode.migrate = {};
metaData.ecoCode.food    = {'biD'};
metaData.ecoCode.gender  = {'Hh'};
metaData.ecoCode.reprod  = {'O'};

metaData.T_typical  = C2K(10); % K, body temp
metaData.data_0     = {'Wwb'; 'tp'};
metaData.data_1     = {'T-ab'; 'T-R'; 't-Ww_f'};
metaData.COMPLETE = 2.0; % using criteria of LikaKear2011

metaData.author   = {'Domagoj K. Hackenberger'};
metaData.date_subm = [2026 12 23];
metaData.email    = {'dhackenb@irb.hr'};
metaData.address  = {'Ruder Boskovic Institute, Zagreb, Croatia'};

%% set data
% zero-variate data
data.tp = 84;  units.tp = 'd';  label.tp = 'time since birth at puberty';  bibkey.tp = 'LoweButt2005';
  temp.tp = C2K(15);  units.temp.tp = 'K'; label.temp.tp = 'temperature';
  comment.tp = 'milled cattle solids, 15 C: first clitellate worms after 10 wk, all mature after 14 wk (text p. 410, from Lowe & Butt 2003); midpoint 12 wk used';
data.Wwb = 0.007;  units.Wwb = 'g';  label.Wwb = 'wet weight at birth';  bibkey.Wwb = 'LoweButt2005';
  comment.Wwb = 'hatchling mass at the start of the growth trial, digitised from Fig. 3 (all series start at 6-7 mg); +- 0.003 g';

% uni-variate data
% temperature - incubation time, HolmOste1991 Table 1 (corrected incubation time I_cor; cocoons from
% cultures at 15 C on loam + cow dung, incubated on wet filter paper; 5 C value: cocoons moved to 20 C after
% about 200 d, I_cor computed by the authors)
data.Tab = [ 5 418; 10 178; 15 59; 20 34];
units.Tab = {'C', 'd'}; label.Tab = {'temperature', 'age at birth'};
bibkey.Tab = 'HolmOste1991';
comment.Tab = 'n = 63, 69, 40, 222 at 5, 10, 15, 20 C';

% temperature - reproduction rate, Butt 1997 as summarised in LoweButt2005 (p. 405): adults kept 12 months at
% 10, 15 and 20 C produced 9.9, 17.8 and 27.3 cocoons/worm/yr; one embryo per cocoon assumed (unverified)
data.TR = [10 9.9/365; 15 17.8/365; 20 27.3/365];
units.TR = {'C', '#/d'}; label.TR = {'temperature', 'reproduction rate'};
bibkey.TR = 'Butt1997';
comment.TR = 'secondary (LoweButt2005 text); adult survival over 12 months 73, 93 and 15%';

% time - wet weight, LoweButt2005 Fig. 3 (adapted from Lowe & Butt 2003): hatchlings in monoculture in 1 l of
% soil at 15 +- 1 C with milled (< 1 mm, f = 1) or unmilled separated cattle solids (f_u). Drive PDF rendered
% at 400 dpi, symbol centres pixel-mapped against the axis ticks (0.1 g = 296 px). Open-circle series (milled)
% at 18 wk is partly hidden behind the square symbol: read +- 0.01 g.
data.tW = [0 0.007; 42 0.090; 70 0.261; 98 0.347; 126 0.411];
units.tW = {'d', 'g'}; label.tW = {'time since birth', 'wet weight'};
temp.tW = C2K(15); units.temp.tW = 'K'; label.temp.tW = 'temperature';
bibkey.tW = 'LoweButt2005';
comment.tW = 'monoculture, milled cattle solids; digitised from Fig. 3 (open circles)';
data.tW_u = [0 0.007; 42 0.040; 70 0.063; 98 0.086; 126 0.144];
units.tW_u = {'d', 'g'}; label.tW_u = {'time since birth', 'wet weight'};
temp.tW_u = C2K(15); units.temp.tW_u = 'K'; label.temp.tW_u = 'temperature';
bibkey.tW_u = 'LoweButt2005';
comment.tW_u = 'monoculture, unmilled cattle solids; digitised from Fig. 3 (closed circles); f_u';

%% set weights for all real data
weights = setweights(data, []);
weights.TR = 0.5 * weights.TR;

%% set pseudodata and respective weights
[data, units, label, weights] = addpseudodata(data, units, label, weights);

%% pack auxData and txtData for output
auxData.temp = temp;
txtData.units = units;
txtData.label = label;
txtData.bibkey = bibkey;
txtData.comment = comment;

%% Group plots
set1 = {'tW', 'tW_u'}; subtitle1 = {'LoweButt2005 data for milled, unmilled food'};
metaData.grp.sets = {set1};
metaData.grp.subtitle = {subtitle1};

%% Discussion points
D1 = 'kap_R = 0.95/2: obligately zygogenetic (amphimictic) hermaphrodite (JensHolm1997).';
D2 = 'Food particle size changes growth strongly: at 18 wk worms on milled food weighed about 0.41 g, on unmilled food 0.14 g; one scaled functional response per food.';
D3 = 'Reproduction rates are the 12-month means of adults of unknown size; predicted at ultimate length.';
D4 = 'At 5 C cocoons develop but hatch only after transfer to a higher temperature (HolmOste1991); the 5 C incubation time may need a lower thermal boundary (T_L).';
metaData.discussion = struct('D1', D1, 'D2', D2, 'D3', D3, 'D4', D4);

%% Facts
F1 = 'Small endogeic lumbricid of moist arable and grassland soils in Europe, introduced elsewhere; green and pink morphs (green in wet, pink in drier soils) that may be separate species.';
metaData.bibkey.F1 = 'LoweButt2005';
F2 = 'Trade-off between cocoon output and survival at constant temperature: highest output at 20 C, highest survival at 15 C.';
metaData.bibkey.F2 = 'Butt1997';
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
bibkey = 'HolmOste1991'; type = 'Article'; bib = [ ...
'author = {Holmstrup, M. and {\O}stergaard, I. K. and Nielsen, A. and Hansen, B. T.}, ' ...
'year = {1991}, ' ...
'title = {The relationship between temperature and cocoon incubation time for some lumbricid earthworm species}, ' ...
'journal = {Pedobiologia}, ' ...
'volume = {35}, ' ...
'pages = {179--184}, ' ...
'doi = {10.1016/S0031-4056(24)00057-X}, ' ...
'note = {DOI derived from the ScienceDirect PII S003140562400057X; to verify}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'LoweButt2005'; type = 'Article'; bib = [ ...
'author = {Lowe, C. N. and Butt, K. R.}, ' ...
'year = {2005}, ' ...
'title = {Culture techniques for soil dwelling earthworms: a review}, ' ...
'journal = {Pedobiologia}, ' ...
'volume = {49}, ' ...
'pages = {401--413}, ' ...
'doi = {10.1016/j.pedobi.2005.04.005}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'Butt1997'; type = 'Article'; bib = [ ...
'author = {Butt, K. R.}, ' ...
'year = {1997}, ' ...
'title = {Reproduction and growth of the earthworm \emph{Allolobophora chlorotica} ({S}avigny, 1826) in controlled environments}, ' ...
'journal = {Pedobiologia}, ' ...
'volume = {41}, ' ...
'pages = {369--374}, ' ...
'doi = {10.1016/S0031-4056(24)00253-1}, ' ...
'note = {not read; values via LoweButt2005}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'JensHolm1997'; type = 'Article'; bib = [ ...
'author = {Jensen, K. S. and Holmstrup, M.}, ' ...
'year = {1997}, ' ...
'title = {Estimation of earthworm cocoon development time and its use in studies of in situ reproduction rates}, ' ...
'journal = {Applied Soil Ecology}, ' ...
'volume = {7}, ' ...
'pages = {73--82}, ' ...
'doi = {10.1016/S0929-1393(97)00016-4}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
