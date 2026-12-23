close all;
global pets
debtool = getenv('DEBTOOL_M'); if isempty(debtool); debtool = fullfile(getenv('HOME'), 'GitHub', 'DEBtool_M'); end
amptool = getenv('AMPTOOL');   if isempty(amptool); amptool = fullfile(getenv('HOME'), 'GitHub', 'AmPtool');   end
addpath(genpath(debtool)); addpath(genpath(amptool));

pets = {'Allolobophora_chlorotica'};
check_my_pet(pets);
estim_options('default');
estim_options('max_step_number', 5e2);
estim_options('max_fun_evals', 5e3);
estim_options('pars_init_method', 2);
estim_options('method', 'nm');
estim_options('results_output', 3);
estim_pars;
