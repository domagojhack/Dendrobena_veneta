function [data, auxData, metaData, txtData, weights] = mydata_Perionyx_excavatus
% AmP entry for Perionyx excavatus Perrier, 1872, the oriental compost worm (blue worm). Draft, Dec 2026.
% Data study: docs/data_study/Perionyx_excavatus.md; records: data/new_species/Perionyx_excavatus_extracted.csv
%
% Conventions: birth = hatching; reproduction in embryos per worm (one hatchling per cocoon as a
% rule: 4 twins and 1 triplet among 300 cocoons, so cocoons = embryos); fresh weights with gut content.
% All data: HallRein1990, cattle manure (500 um), 76-83% moisture, 25 C, batches of 5 worms in 50 g
% substrate or single worms in 10 g.
%
% TODO before estimation/submission:
%  * Wwb: only as a regression on cocoon mass in HallRein1990 Fig. 1 (figure not accessible here)
%  * the tables were transcribed from a text extraction of the open scan (core.ac.uk/download/478465065.pdf),
%    which this workspace could not open as an image; their internal sums check out (cumulative =
%    sum of interval counts; rate column = cumulative/age) but compare against the scan once
%  * temperature: ReinVilj1992 (SBB 24:1295-1307) and EdwaDomi1998 (BFS 27:155-161) have growth and
%    reproduction at several temperatures; full texts not accessed
%  * check database ids and ecoCodes; order follows AmP (Haplotaxida), current name Crassiclitellata

%% set metaData
metaData.phylum     = 'Annelida';
metaData.class      = 'Clitellata';
metaData.order      = 'Haplotaxida';
metaData.family     = 'Megascolecidae';
metaData.species    = 'Perionyx_excavatus';
metaData.species_en = 'blue worm';

metaData.ecoCode.climate = {'A', 'Cwa'};
metaData.ecoCode.ecozone = {'TO', 'TA'};
metaData.ecoCode.habitat = {'0iTh'};
metaData.ecoCode.embryo  = {'Tt'};
metaData.ecoCode.migrate = {};
metaData.ecoCode.food    = {'biD'};
metaData.ecoCode.gender  = {'Hh'};
metaData.ecoCode.reprod  = {'O'};

metaData.T_typical  = C2K(25); % K, body temp
metaData.data_0     = {'ab'; 'tp'; 'Ww0'; 'Wwi'};
metaData.data_1     = {'t-Ww_f'; 't-N_f'};
metaData.COMPLETE = 2.5; % using criteria of LikaKear2011

metaData.author   = {'Domagoj K. Hackenberger'};
metaData.date_subm = [2026 12 17];
metaData.email    = {'dhackenb@irb.hr'};
metaData.address  = {'Ruder Boskovic Institute, Zagreb, Croatia'};

%% set data
% zero-variate data
data.ab = 18.7;  units.ab = 'd';  label.ab = 'age at birth';  bibkey.ab = 'HallRein1990';
  temp.ab = C2K(25);  units.temp.ab = 'K'; label.temp.ab = 'temperature';
  comment.ab = 'incubation 18.7 +- 0.26 d for cocoons of worms kept in batches (20.4 d for single worms), Table 4';
data.tp = 21;  units.tp = 'd';  label.tp = 'time since birth at puberty';  bibkey.tp = 'HallRein1990';
  temp.tp = C2K(25);  units.temp.tp = 'K'; label.temp.tp = 'temperature';
  comment.tp = 'maturation at about 21 d (abstract); Table 1: 55% clitellate at 20 d, 92% at 28 d; first cocoons at 24 d';

data.Ww0 = 0.0029;  units.Ww0 = 'g';  label.Ww0 = 'initial wet weight (cocoon)';  bibkey.Ww0 = 'HallRein1990';
  comment.Ww0 = 'cocoons of 130 d old worms 2.9 +- 0.03 mg (n = 134, Table 5); cocoon mass rises with parent mass from 2.3 to 3.3 mg (Tables 5-6)';
data.Wwi = 0.622;  units.Wwi = 'g';  label.Wwi = 'ultimate wet weight';  bibkey.Wwi = 'HallRein1990';
  comment.Wwi = 'single worms at 250 d, 622.2 mg (n = 9, Table 6); worms in batches 539.8 mg at 210 d';

% uni-variate data
% time - wet weight (Tables 5 and 6), mg converted to g
data.tW_b = [20 84.4; 25 125.7; 30 130.4; 35 157.4; 130 381.7; 210 539.8];
data.tW_b(:,2) = data.tW_b(:,2)/ 1000;
units.tW_b = {'d', 'g'}; label.tW_b = {'time since birth', 'wet weight'};
temp.tW_b = C2K(25); units.temp.tW_b = 'K'; label.temp.tW_b = 'temperature';
bibkey.tW_b = 'HallRein1990'; comment.tW_b = 'batches of 5 worms in 50 g manure; Table 5 (n = 28-72 worms per age)';
data.tW_s = [29 104.6; 35 124.8; 44 160.4; 60 225.8; 140 431.6; 150 417.3; 250 622.2];
data.tW_s(:,2) = data.tW_s(:,2)/ 1000;
units.tW_s = {'d', 'g'}; label.tW_s = {'time since birth', 'wet weight'};
temp.tW_s = C2K(25); units.temp.tW_s = 'K'; label.temp.tW_s = 'temperature';
bibkey.tW_s = 'HallRein1990'; comment.tW_s = 'single worms in 10 g manure; Table 6 (n = 6-15 worms per age)';

% time - cumulative cocoons (= embryos) per worm (Tables 2 and 3)
data.tN_b = [19 0.3; 20 0.8; 22 2.0; 25 4.1; 27 6.4; 28 8.8; 30 13.8; 35 20.0; 40 26.0; 45 34.4; 50 45.6; ...
  60 73.3; 70 97.3; 80 122.4; 90 138.0; 100 153.6; 110 169.8; 120 191.5; 130 212.9; 140 230.7; 150 247.5; ...
  160 262.6; 170 276.6; 180 289.2; 190 299.5; 200 314.2];
units.tN_b = {'d', '#'}; label.tN_b = {'time since birth', 'cumulative embryos per worm'};
temp.tN_b = C2K(25); units.temp.tN_b = 'K'; label.temp.tN_b = 'temperature';
bibkey.tN_b = 'HallRein1990'; comment.tN_b = 'worms in batches of 5 (mating possible); Table 2 cumulative mean cocoons; mean 1.1 +- 0.12 cocoons/worm/d over 200 d';
data.tN_s = [29 0.6; 35 5.0; 44 14.2; 50 20.8; 60 38.7; 70 50.2; 80 60.9; 90 73.7; 100 86.5; 110 103.2];
units.tN_s = {'d', '#'}; label.tN_s = {'time since birth', 'cumulative embryos per worm'};
temp.tN_s = C2K(25); units.temp.tN_s = 'K'; label.temp.tN_s = 'temperature';
bibkey.tN_s = 'HallRein1990'; comment.tN_s = 'single worms without mating partner; Table 3; 0.57 +- 0.10 cocoons/worm/d over 110 d; comparison only';

%% set weights for all real data
weights = setweights(data, []);
weights.tN_s = 0 * weights.tN_s; % isolated worms: uniparental reproduction at about half the rate

%% set pseudodata and respective weights
[data, units, label, weights] = addpseudodata(data, units, label, weights);

%% pack auxData and txtData for output
auxData.temp = temp;
txtData.units = units;
txtData.label = label;
txtData.bibkey = bibkey;
txtData.comment = comment;

%% Group plots
set1 = {'tW_s', 'tW_b'}; subtitle1 = {'HallRein1990: single worms, batches of 5'};
set2 = {'tN_b', 'tN_s'}; subtitle2 = {'HallRein1990: batches of 5, single worms (weight 0)'};
metaData.grp.sets = {set1, set2};
metaData.grp.subtitle = {subtitle1, subtitle2};

%% Discussion points
D1 = 'kap_R = 0.95/2 as for amphimictic hermaphrodites. Isolated worms also lay viable cocoons (40% hatching vs 63% in batches), probably by parthenogenesis or selfing (ReinHall1989, HallRein1990); their cumulative cocoons are shown with weight 0.';
D2 = 'Single worms grew larger than worms in batches; they get their own scaled functional response f_s (batches: f = 1).';
D3 = 'Cocoon mass increases with parent mass (2.3 mg at 84 mg body mass to 3.3 mg at 622 mg); Ww0 uses cocoons of 130 d old adults.';
D4 = 'No temperature data were accessible; T_A is fixed at 8000 K.';
metaData.discussion = struct('D1', D1, 'D2', D2, 'D3', D3, 'D4', D4);

%% Facts
F1 = 'Epigeic, surface-dwelling compost worm of tropical and subtropical Asia; widely used in tropical vermiculture.';
metaData.bibkey.F1 = 'HallRein1990';
F2 = 'Matures very early (about 3 weeks) and keeps a high cocoon rate, but grows more slowly than other compost worms.';
metaData.bibkey.F2 = 'ReinHall1989';
metaData.facts = struct('F1', F1, 'F2', F2);

%% Links
metaData.links.id_CoL = ''; metaData.links.id_ITIS = ''; metaData.links.id_EoL = '';
metaData.links.id_Wiki = 'Perionyx_excavatus'; metaData.links.id_ADW = ''; metaData.links.id_Taxo = '';
metaData.links.id_WoRMS = ''; metaData.links.id_GBIF = '';

%% References
bibkey = 'Wiki'; type = 'Misc'; bib = ...
'howpublished = {\url{https://en.wikipedia.org/wiki/Perionyx_excavatus}}';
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
bibkey = 'HallRein1990'; type = 'Article'; bib = [ ...
'author = {Hallatt, L. and Reinecke, A. J. and Viljoen, S. A.}, ' ...
'year = {1990}, ' ...
'title = {Life cycle of the oriental compost worm \emph{Perionyx excavatus} ({O}ligochaeta)}, ' ...
'journal = {South African Journal of Zoology}, ' ...
'volume = {25}, ' ...
'number = {1}, ' ...
'pages = {41--45}, ' ...
'doi = {10.1080/02541858.1990.11448187}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
%
bibkey = 'ReinHall1989'; type = 'Article'; bib = [ ...
'author = {Reinecke, A. J. and Hallatt, L.}, ' ...
'year = {1989}, ' ...
'title = {Growth and cocoon production of \emph{Perionyx excavatus} ({O}ligochaeta)}, ' ...
'journal = {Biology and Fertility of Soils}, ' ...
'volume = {8}, ' ...
'pages = {303--306}, ' ...
'doi = {10.1007/BF00263159}'];
metaData.biblist.(bibkey) = ['''@', type, '{', bibkey, ', ' bib, '}'';'];
