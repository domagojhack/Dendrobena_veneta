% Export each entry (data, weights, temperatures, start parameters, and DEBtool predictions at the
% start parameters) to JSON for the Python estimator in sciom/qplast-deb-earthworms.
% Usage (repo root): OUT=<dir> SHIM=/tmp/shim octave-cli tools/export_json.m
debtool = getenv('DEBTOOL_M'); if isempty(debtool); debtool = '/home/claude/DEBtool_M'; end
addpath(genpath(fullfile(debtool,'lib'))); addpath(fullfile(debtool,'animal'));
shim = getenv('SHIM'); if ~isempty(shim); addpath(shim); end
out = getenv('OUT'); root = pwd;
d = dir(fullfile(root,'entries')); sps = {d([d.isdir]).name}; sps = sps(~startsWith(sps,'.'));
global pets; 
for j = 1:numel(sps)
  sp = sps{j}; cd(fullfile(root,'entries',sp)); pets = {sp};
  [data, auxData, metaData, txtData, weights] = feval(['mydata_' sp]);
  [par, metaPar] = feval(['pars_init_' sp], metaData);
  [prd, info] = feval(['predict_' sp], par, data, auxData);
  E = struct(); E.species = sp; E.model = metaPar.model; E.info = info;
  free = par.free; par = rmfield(par,'free'); E.par = par; E.free = free;
  E.temp = auxData.temp; E.weights = weights; E.data = data; E.prd_ref = prd;
  E.units = txtData.units; E.label = txtData.label; E.bibkey = txtData.bibkey;
  E.metaData = struct('phylum',metaData.phylum,'class',metaData.class,'order',metaData.order,'family',metaData.family);
  fid = fopen(fullfile(out,[sp '.json']),'w'); fprintf(fid,'%s', jsonencode(E)); fclose(fid);
  printf('%s info=%d\n', sp, info);
end
cd(root);
