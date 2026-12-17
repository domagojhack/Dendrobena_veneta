close all;
global pets

% DEBtool_M and AmPtool locations: set DEBTOOL_M / AMPTOOL in the environment, or edit the defaults
debtool = getenv('DEBTOOL_M'); if isempty(debtool); debtool = fullfile(getenv('HOME'), 'GitHub', 'DEBtool_M'); end
amptool = getenv('AMPTOOL');   if isempty(amptool); amptool = fullfile(getenv('HOME'), 'GitHub', 'AmPtool');   end
addpath(genpath(debtool)); addpath(genpath(amptool));

pets = {'Dendrobaena_veneta'};
check_my_pet(pets);

estim_options('default');
estim_options('max_step_number', 5e2);
estim_options('max_fun_evals', 5e3);

% 'pars_init_method' 2: start from pars_init file; set to 1 to continue from results_*.mat
n_runs = str2double(getenv('N_RUNS')); if isnan(n_runs); n_runs = 1; end
estim_options('pars_init_method', 2);
estim_options('method', 'nm');
estim_options('results_output', 3); % write results_*.mat and html, no figures shown
for i = 1:n_runs
  fprintf('Estimation run %d of %d\n', i, n_runs);
  estim_pars;
  estim_options('pars_init_method', 1); % continue from the previous run
end
