function [par, metaPar, txtPar] = pars_init_Dendrobaena_veneta(metaData)

metaPar.model = 'std';

%% reference parameter (not to be changed)
par.T_ref = 293.15;   free.T_ref = 0;   units.T_ref = 'K';        label.T_ref = 'Reference temperature';

%% core primary parameters
% start values: last fit of the old entry (deb_matlab/results_Dendrobena_veneta.mat), except
% T_A (old fit 1484 K is implausibly low; within-study two-point estimates give 4000-5400 K) and
% kap_R (fixed at the hermaphrodite convention; the old fit had it free).
par.z = 0.3666;       free.z     = 1;   units.z = '-';            label.z = 'zoom factor';
par.F_m = 6.5;        free.F_m   = 0;   units.F_m = 'l/d.cm^2';   label.F_m = '{F_m}, max spec searching rate';
par.kap_X = 0.8;      free.kap_X = 0;   units.kap_X = '-';        label.kap_X = 'digestion efficiency of food to reserve';
par.kap_P = 0.1;      free.kap_P = 0;   units.kap_P = '-';        label.kap_P = 'faecation efficiency of food to faeces';
par.v = 0.0172;       free.v     = 1;   units.v = 'cm/d';         label.v = 'energy conductance';
par.kap = 0.80;       free.kap   = 1;   units.kap = '-';          label.kap = 'allocation fraction to soma';
par.kap_R = 0.95/2;   free.kap_R = 0;   units.kap_R = '-';        label.kap_R = 'reproduction efficiency';
par.p_M = 6618;       free.p_M   = 1;   units.p_M = 'J/d.cm^3';   label.p_M = '[p_M], vol-spec somatic maint';
par.p_T = 0;          free.p_T   = 0;   units.p_T = 'J/d.cm^2';   label.p_T = '{p_T}, surf-spec somatic maint';
par.k_J = 0.002;      free.k_J   = 0;   units.k_J = '1/d';        label.k_J = 'maturity maint rate coefficient';
par.E_G = 4030;       free.E_G   = 1;   units.E_G = 'J/cm^3';     label.E_G = '[E_G], spec cost for structure';
par.E_Hb = 3.647;     free.E_Hb  = 1;   units.E_Hb = 'J';         label.E_Hb = 'maturity at birth';
par.E_Hp = 1205;      free.E_Hp  = 1;   units.E_Hp = 'J';         label.E_Hp = 'maturity at puberty';
par.h_a = 1.28e-08;   free.h_a   = 1;   units.h_a = '1/d^2';      label.h_a = 'Weibull aging acceleration';
par.s_G = 0.0001;     free.s_G   = 0;   units.s_G = '-';          label.s_G = 'Gompertz stress coefficient';

%% other parameters
par.T_A  = 5000;      free.T_A   = 1;   units.T_A = 'K';          label.T_A = 'Arrhenius temperature';
par.T_H  = C2K(23);   free.T_H   = 1;   units.T_H = 'K';          label.T_H = 'upper boundary of thermal tolerance range';
par.T_AH = 30000;     free.T_AH  = 0;   units.T_AH = 'K';         label.T_AH = 'Arrhenius temperature above upper boundary';
par.del_M = 0.0469;   free.del_M = 1;   units.del_M = '-';        label.del_M = 'shape coefficient';
par.f_ps = 1.0;       free.f_ps  = 0;   units.f_ps = '-';         label.f_ps = 'scaled functional response, paper sludge (FayoMich1997), reference food';
par.f_cm = 0.95;      free.f_cm  = 1;   units.f_cm = '-';         label.f_cm = 'scaled functional response, cattle manure (ViljRein1991, 1992)';
par.f_hm = 0.85;      free.f_hm  = 1;   units.f_hm = '-';         label.f_hm = 'scaled functional response, horse manure + peat (FayoMich1997)';
par.f_as = 0.95;      free.f_as  = 1;   units.f_as = '-';         label.f_as = 'scaled functional response, artificial soil + horse manure (KovaStje2023)';
par.f_hs = 0.90;      free.f_hs  = 0;   units.f_hs = '-';         label.f_hs = 'scaled functional response, horticultural soil (PodoKost2020), comparison only';

%% set chemical parameters from Kooy2010
[par, units, label, free] = addchem(par, units, label, free, metaData.phylum, metaData.class);

%% Pack output:
txtPar.units = units; txtPar.label = label; par.free = free;
