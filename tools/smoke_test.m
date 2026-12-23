% smoke_test.m -- evaluate every entry once at its start values (no estimation).
% Usage (Octave or MATLAB): set DEBTOOL_M, optionally SHIM (Octave wrappers, put last on the path),
% then run from the repository root:  octave-cli tools/smoke_test.m
% Prints info and the mean relative error of every data set; weight-0 sets are marked '(w0)'.
debtool = getenv('DEBTOOL_M'); if isempty(debtool); debtool = '/home/claude/DEBtool_M'; end
addpath(genpath(fullfile(debtool, 'lib'))); addpath(fullfile(debtool, 'animal'));
shim = getenv('SHIM'); if ~isempty(shim); addpath(shim); end
root = pwd;
sps = getenv('SPECIES');
if isempty(sps)
  sps = {'Dendrobaena_veneta','Eudrilus_eugeniae','Aporrectodea_trapezoides','Octodrilus_complanatus', ...
         'Perionyx_excavatus','Hormogaster_elisae','Pontoscolex_corethrurus', ...
         'Lampito_mauritii','Allolobophora_chlorotica'};
else
  sps = strsplit(sps, ',');
end
for j = 1:numel(sps)
  sp = sps{j}; cd(fullfile(root, 'entries', sp));
  [data, auxData, metaData, txtData, weights] = feval(['mydata_' sp]);
  par = feval(['pars_init_' sp], metaData);
  [prd, info] = feval(['predict_' sp], par, data, auxData);
  printf('\n== %s  info = %d\n', sp, info);
  if ~info; continue; end
  f = fieldnames(prd); re_all = [];
  for i = 1:numel(f)
    d = data.(f{i}); p = prd.(f{i}); w = weights.(f{i});
    if size(d,2) > 1; d = d(:,2); end
    ok = d ~= 0; re = mean(abs(p(ok) - d(ok)) ./ abs(d(ok)));
    tag = ''; if all(w(:) == 0); tag = '(w0)'; else; re_all(end+1) = re; end
    if numel(d) == 1
      printf('  %-10s pred %10.4g  data %10.4g  RE %6.3f %s\n', f{i}, p, d, re, tag);
    else
      printf('  %-10s n=%3d  mean RE %6.3f %s\n', f{i}, numel(d), re, tag);
    end
  end
  printf('  MRE over weighted sets: %.3f\n', mean(re_all));
  cd(root);
end
