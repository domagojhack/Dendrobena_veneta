function [data, auxData, metaData, txtData, weights] = mydata_Eudrilus_eugeniae
% AmP entry for Eudrilus eugeniae (Kinberg, 1867), the African nightcrawler. Draft, Dec 2026.
% Data study: docs/data_study/Eudrilus_eugeniae.md; records: data/new_species/Eudrilus_eugeniae_extracted.csv
%
% Conventions: birth = hatching; reproduction in embryos per worm per day = cocoons/d x mean
% hatchlings per hatched cocoon (hatching success not included); fresh weights with gut content.
%
% TODO before estimation/submission:
%  * ViljRein1989 Figs 1-3 (growth at 25 C; growth singly vs in groups; cocoons per worm per day)
%    could not be digitised: the open scan (core.ac.uk/download/478464994.pdf) sits behind a
%    human-verification page that this workspace may not pass. Digitise them by hand.
%  * ViljRein1992 (temperature requirements, SBB 24:1345-1350) and ReinVilj1993 (density, EJSB 29:29-34)
%    and DomiEdwa2001 (Pedobiologia 45:341-353): full texts not accessed; they hold tW at several
%    temperatures and densities.
%  * check database ids and ecoCodes against the AmP code lists

%% set metaData
metaData.phylum     = 'Annelida';
metaData.class      = 'Clitellata';
metaData.order      = 'Haplotaxida';
metaData.family     = 'Eudrilidae';
metaData.species    = 'Eudrilus_eugeniae';
metaData.species_en = 'African nightcrawler';

metaData.ecoCode.climate = {'A'};
metaData.ecoCode.ecozone = {'TA'};
metaData.ecoCode.habitat = {'0iTh'};
metaData.ecoCode.embryo  = {'Tt'};
metaData.ecoCode.migrate = {};
metaData.ecoCode.food    = {'biD'};
metaData.ecoCode.gender  = {'Hh'};
metaData.ecoCode.reprod  = {'O'};

metaData.T_typical  = C2K(25); % K, body temp
metaData.data_0     = {'ab'; 'tp'; 'am'; 'Ww0'; 'Wwb'; 'Ww50'; 'Wwi'; 'Ri'};
metaData.data_1     = {};
metaData.COMPLETE = 2; % using criteria of LikaKear2011

metaData.author   = {'Domagoj K. Hackenberger'};
metaData.date_subm = [2026 12 17];
metaData.email    = {'dhackenb@irb.hr'};
metaData.address  = {'Ruder Boskovic Institute, Zagreb, Croatia'};

%% set data
% zero-variate data; all ViljRein1989: cattle manure, 70-80% moisture, 25 C
data.ab = 16.6;  units.ab = 'd';  label.ab = 'age at birth';  bibkey.ab = 'ViljRein1989';
  temp.ab = C2K(25);  units.temp.ab = 'K'; label.temp.ab = 'temperature';
  comment.ab = 'mean incubation time 16.6 +- 0.38 d (range 9-27, n = 88 cocoons)';
data.tp = 45;  units.tp = 'd';  label.tp = 'time since birth at puberty';  bibkey.tp = 'ViljRein1989';
  temp.tp = C2K(25);  units.temp.tp = 'K'; label.temp.tp = 'temperature';
  comment.tp = 'fully developed clitellum at about 45 d (40-50 d in the abstract); clitellum first visible at 25-30 d';
data.am = 300;  units.am = 'd';  label.am = 'life span';  bibkey.am = 'ViljRein1989';
  temp.am = C2K(25);  units.temp.am = 'K'; label.temp.am = 'temperature';
  comment.am = 'about 300 d: weight loss and cocoon production stopped after 270-300 d (senescence); not a survival curve';

data.Ww0 = 0.01699;  units.Ww0 = 'g';  label.Ww0 = 'initial wet weight (cocoon)';  bibkey.Ww0 = 'ViljRein1989';
  comment.Ww0 = 'mean cocoon mass 16.99 +- 0.36 mg (n = 210); 2.7 hatchlings per hatched cocoon, so predicted as 2.7 eggs';
data.Wwb = 0.0062;  units.Wwb = 'g';  label.Wwb = 'wet weight at birth';  bibkey.Wwb = 'ViljRein1989';
  comment.Wwb = 'mean hatchling mass 6.2 +- 0.35 mg (n = 95)';
data.Ww50 = 0.0062 + 50 * 0.0343;  units.Ww50 = 'g';  label.Ww50 = 'wet weight at 50 d';  bibkey.Ww50 = 'ViljRein1989';
  temp.Ww50 = C2K(25);  units.temp.Ww50 = 'K'; label.temp.Ww50 = 'temperature';
  comment.Ww50 = 'derived: hatchling mass + 50 d x mean growth rate 34.3 mg/d over the first 50 d (text); not read from Fig. 1';
data.Wwi = 4.134;  units.Wwi = 'g';  label.Wwi = 'ultimate wet weight';  bibkey.Wwi = 'ViljRein1989';
  comment.Wwi = 'highest mean mass 4133.6 +- 118.3 mg at 250 d; singly reared worms 4294.8 mg at 185 d; heaviest individual 14.43 g';

data.Ri = 1.3 * 2.7;  units.Ri = '#/d';  label.Ri = 'mean reproduction rate';  bibkey.Ri = 'ViljRein1989';
  temp.Ri = C2K(25);  units.temp.Ri = 'K'; label.temp.Ri = 'temperature';
  comment.Ri = 'mean 1.3 +- 0.1 cocoons/worm/d over the reproductive period (peak 1.65 at 75 d) x 2.7 hatchlings per hatched cocoon; hatching success 84% not included';

%% set weights for all real data
weights = setweights(data, []);
weights.am = 0.2 * weights.am;
weights.Ww50 = 0.5 * weights.Ww50;

%% set pseudodata and respective weights
[data, units, label, weights] = addpseudodata(data, units, label, weights);

%% pack auxData and txtData for output
auxData.temp = temp;
txtData.units = units;
txtData.label = label;
txtData.bibkey = bibkey;
txtData.comment = comment;

%% Discussion points
D1 = 'kap_R = 0.95/2: obligately amphimictic hermaphrodite; isolated worms lay infertile cocoons (ViljRein1989).';
D2 = 'Cocoons contain several embryos (mean 2.7 per hatched cocoon, up to 5), so cocoon mass is predicted as 2.7 egg masses and reproduction is in embryos/d.';
D3 = 'No survival below 12 C and death within 50 d at 30 C and above; growth peaked at 29 C, maturation and cocoon production at 22-25 C (ViljRein1992, abstract). These bounds are not used as data; T_A is fixed at the typical value.';
D4 = 'Ww50 is derived from a mean growth rate given in the text, because the growth figure could not be digitised; it has half weight.';
metaData.discussion = struct('D1', D1, 'D2', D2, 'D3', D3, 'D4', D4);

%% Facts
F1 = 'Epigeic compost worm of West African origin, used world-wide in tropical vermiculture.';
metaData.bibkey.F1 = 'ViljRein1989';
F2 = 'Preferred substrate moisture about 80% (clitellate worms at 80-82%, juveniles at 77.5-79%).';
metaData.bibkey.F2 = 'ViljRein1990';
F3 = 'Growth in groups of 5-10 worms per container was slower (8.8 vs 14.9 mg/d) and ended lower (2.14 vs 4.29 g at 185 d) than in singly reared worms.';
metaData.bibkey.F3 = 'ViljRein1989';
metaData.facts = struct('F1', F1, 'F2', F2, 'F3', F3);

%% Links
metaData.links.id_CoL = ''; metaData.links.id_ITIS = ''; metaData.links.id_EoL = '';
metaData.links.id_Wiki = 'Eudrilus_eugeniae'; metaData.links.id_ADW = ''; metaData.links.id_Taxo = '';
metaData.links.id_WoRMS = ''; metaData.links.id_GBIF = '';

%% References
bibkey = 'Wiki'; type = 'Misc'; bib = ...
'howpublished = {\url{https://en.wikipedia.org/wiki/Eudrilus_eugeniae}}';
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
bibkey = 'ViljRein1989'; type = 'Article'; bib = [ ...
'author = {Viljoen, S. A. and Reinecke, A. J.}, ' ...
'year = {1989}, ' ...
'title = {Life-cycle of the {A}frican nightcrawler, \emph{Eudrilus eugeniae} ({O}ligochaeta)}, ' ...
'journal = {South African Journal of Zoology}, ' ...
'volume = {24}, ' ...
'number = {1}, ' ...
'pages = {27--32}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'ViljRein1990'; type = 'Article'; bib = [ ...
'author = {Viljoen, S. A. and Reinecke, A. J.}, ' ...
'year = {1990}, ' ...
'title = {Moisture preferences, growth and reproduction of the {A}frican nightcrawler, \emph{Eudrilus eugeniae} ({O}ligochaeta)}, ' ...
'journal = {South African Journal of Zoology}, ' ...
'volume = {25}, ' ...
'number = {3}, ' ...
'pages = {155--160}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'ViljRein1992'; type = 'Article'; bib = [ ...
'author = {Viljoen, S. A. and Reinecke, A. J.}, ' ...
'year = {1992}, ' ...
'title = {The temperature requirements of the epigeic earthworm species \emph{Eudrilus eugeniae} ({O}ligochaeta) -- a laboratory study}, ' ...
'journal = {Soil Biology and Biochemistry}, ' ...
'volume = {24}, ' ...
'number = {12}, ' ...
'pages = {1345--1350}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
