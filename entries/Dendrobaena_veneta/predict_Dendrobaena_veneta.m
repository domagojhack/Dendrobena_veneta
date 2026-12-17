function [prdData, info] = predict_Dendrobaena_veneta(par, data, auxData)

  % unpack par, data, auxData
  cPar = parscomp_st(par); vars_pull(par);
  vars_pull(cPar);  vars_pull(data);  vars_pull(auxData);

  % customized filters for allowable parameters of the standard DEB model (std)
  filterChecks = T_H <= T_ref || f_cm > 1 || f_hm > 1 || f_as > 1;
  if filterChecks
    info = 0; prdData = []; return
  end

  % temperature correction with upper boundary
  pars_T = [T_A; T_H; T_AH];
  TC = @(T) tempcorr(T, T_ref, pars_T);

  % compound parameter vectors
  pars_tp = [g k l_T v_Hb v_Hp];
  pars_R  = [kap; kap_R; g; k_J; k_M; L_T; v; U_Hb; U_Hp];
  pars_tm = [g; l_T; h_a/ k_M^2; s_G];
  pg = [L_m; l_T; g; k; v_Hb; k_M; v; ome]; % for growth function

  %% zero-variate data

  % cattle manure, Viljoen et al.
  [tau_p, tau_b, l_p, l_b, info] = get_tp(pars_tp, f_cm);
  if ~info; prdData = []; return; end
  L_b = L_m * l_b; L_p = L_m * l_p; L_i = L_m * (f_cm - l_T);

  prdData.ab_25 = tau_b/ k_M/ TC(temp.ab_25);
  prdData.ab_15 = tau_b/ k_M/ TC(temp.ab_15);
  prdData.tp_25 = (tau_p - tau_b)/ k_M/ TC(temp.tp_25);
  prdData.tp_15 = (tau_p - tau_b)/ k_M/ TC(temp.tp_15);
  prdData.Li     = L_i/ del_M;
  prdData.Wwb_25 = L_b^3 * (1 + f_cm * ome);
  prdData.Wwp    = L_p^3 * (1 + f_cm * ome);
  prdData.Wwi    = L_i^3 * (1 + f_cm * ome);
  prdData.Ri_25  = TC(temp.Ri_25) * reprod_rate(L_i, f_cm, pars_R);
  prdData.Ri_15  = TC(temp.Ri_15) * reprod_rate(L_i, f_cm, pars_R);

  t_m = get_tm_s(pars_tm, f_cm, l_b);
  prdData.am = t_m/ k_M/ TC(temp.am);

  % artificial soil + horse manure, Kovacevic et al.
  L_b_as = L_m * get_lb([g k v_Hb], f_as);
  prdData.Wwb_20 = L_b_as^3 * (1 + f_as * ome);

  % egg (cocoon) weight, paper sludge, Fayolle et al.
  [U_E0, ~, info] = initial_scaled_reserve(f_ps, [V_Hb; g; k_J; k_M; v]);
  if ~info; prdData = []; return; end
  E_0 = U_E0 * p_Am;                    % J, initial reserve
  prdData.Ww0 = E_0 * w_E/ mu_E/ d_E;   % g, wet weight of egg

  %% uni-variate data

  % time - wet weight
  prdData.tW_V91    = Ww_vB(tW_V91(:,1),    f_cm, TC(temp.tW_V91), pg);
  prdData.tW_V92_25 = Ww_vB(tW_V92_25(:,1), f_cm, TC(temp.tW_V92_25), pg);
  prdData.tW_V92_15 = Ww_vB(tW_V92_15(:,1), f_cm, TC(temp.tW_V92_15), pg);
  prdData.tW_ps10 = Ww_vB(tW_ps10(:,1), f_ps, TC(temp.tW_ps10), pg);
  prdData.tW_ps15 = Ww_vB(tW_ps15(:,1), f_ps, TC(temp.tW_ps15), pg);
  prdData.tW_ps20 = Ww_vB(tW_ps20(:,1), f_ps, TC(temp.tW_ps20), pg);
  prdData.tW_ps25 = Ww_vB(tW_ps25(:,1), f_ps, TC(temp.tW_ps25), pg);
  prdData.tW_hm10 = Ww_vB(tW_hm10(:,1), f_hm, TC(temp.tW_hm10), pg);
  prdData.tW_hm15 = Ww_vB(tW_hm15(:,1), f_hm, TC(temp.tW_hm15), pg);
  prdData.tW_hm20 = Ww_vB(tW_hm20(:,1), f_hm, TC(temp.tW_hm20), pg);
  prdData.tW_hm25 = Ww_vB(tW_hm25(:,1), f_hm, TC(temp.tW_hm25), pg);
  prdData.tW_K23  = Ww_vB(tW_K23(:,1),  f_as, TC(temp.tW_K23), pg);
  % adults of known initial weight (comparison only)
  L_0 = (tW_P20(1,2)/ (1 + f_hs * ome))^(1/3);
  prdData.tW_P20  = Ww_vB(tW_P20(:,1), f_hs, TC(temp.tW_P20), pg, L_0);

  % temperature - age at birth (paper sludge mothers)
  [tau_p_ps, tau_b_ps] = get_tp(pars_tp, f_ps);
  prdData.Tab = tau_b_ps/ k_M ./ TC(Tab(:,1));

  % temperature - time since birth at puberty
  prdData.Ttp_ps = (tau_p_ps - tau_b_ps)/ k_M ./ TC(Ttp_ps(:,1));
  [tau_p_hm, tau_b_hm] = get_tp(pars_tp, f_hm);
  prdData.Ttp_hm = (tau_p_hm - tau_b_hm)/ k_M ./ TC(Ttp_hm(:,1));

  % temperature - cumulative embryos at 189 d since birth (paper sludge)
  t = (0:1:189)';
  N = zeros(size(TN_ps,1), 1);
  for i = 1:size(TN_ps,1)
    TC_i = TC(TN_ps(i,1));
    L = (Ww_vB(t, f_ps, TC_i, pg)/ (1 + f_ps * ome)).^(1/3);
    R = TC_i * reprod_rate(L, f_ps, pars_R);
    N(i) = trapz(t, R);
  end
  prdData.TN_ps = N;

  % temperature - reproduction rate in the 126-145 d interval
  t_R = 135; % d, middle of the interval
  R_ps = zeros(size(TR_ps,1), 1); R_hm = zeros(size(TR_hm,1), 1);
  for i = 1:size(TR_ps,1)
    TC_i = TC(TR_ps(i,1));
    L = (Ww_vB(t_R, f_ps, TC_i, pg)/ (1 + f_ps * ome))^(1/3);
    R_ps(i) = TC_i * reprod_rate(L, f_ps, pars_R);
  end
  for i = 1:size(TR_hm,1)
    TC_i = TC(TR_hm(i,1));
    L = (Ww_vB(t_R, f_hm, TC_i, pg)/ (1 + f_hm * ome))^(1/3);
    R_hm(i) = TC_i * reprod_rate(L, f_hm, pars_R);
  end
  prdData.TR_ps = R_ps;
  prdData.TR_hm = R_hm;

  % time - cumulative embryos per worm (FayoMich1997 Figs 3-4; JageRein2006 Fig. 2)
  prdData.tN_ps25 = N_cum(tN_ps25(:,1), f_ps, TC(temp.tN_ps25), pg, pars_R);
  prdData.tN_ps20 = N_cum(tN_ps20(:,1), f_ps, TC(temp.tN_ps20), pg, pars_R);
  prdData.tN_ps15 = N_cum(tN_ps15(:,1), f_ps, TC(temp.tN_ps15), pg, pars_R);
  prdData.tN_ps10 = N_cum(tN_ps10(:,1), f_ps, TC(temp.tN_ps10), pg, pars_R);
  prdData.tN_hm25 = N_cum(tN_hm25(:,1), f_hm, TC(temp.tN_hm25), pg, pars_R);
  prdData.tN_hm20 = N_cum(tN_hm20(:,1), f_hm, TC(temp.tN_hm20), pg, pars_R);
  prdData.tN_hm15 = N_cum(tN_hm15(:,1), f_hm, TC(temp.tN_hm15), pg, pars_R);
  prdData.tN_hm10 = N_cum(tN_hm10(:,1), f_hm, TC(temp.tN_hm10), pg, pars_R);
  prdData.tN_J5_25  = N_cum(tN_J5_25(:,1),  f_cm, TC(temp.tN_J5_25),  pg, pars_R);
  prdData.tN_J5_15  = N_cum(tN_J5_15(:,1),  f_cm, TC(temp.tN_J5_15),  pg, pars_R);
  prdData.tN_J10_25 = N_cum(tN_J10_25(:,1), f_cm, TC(temp.tN_J10_25), pg, pars_R);
  prdData.tN_J10_15 = N_cum(tN_J10_15(:,1), f_cm, TC(temp.tN_J10_15), pg, pars_R);

end

%% subfunction: cumulative embryo production from birth, growth along von Bertalanffy
function N = N_cum(t_data, f, TC_t, pg, pars_R)
  ome = pg(8);
  t = linspace(0, max(t_data), 500)';
  L = (Ww_vB(t, f, TC_t, pg)/ (1 + f * ome)).^(1/3);
  R = TC_t * reprod_rate(L, f, pars_R);
  N = interp1(t, cumtrapz(t, R), t_data);
end

%% subfunction: von Bertalanffy growth in wet weight from birth (or from L_0)
function Ww = Ww_vB(t, f, TC_t, pg, L_0)
  L_m = pg(1); l_T = pg(2); g = pg(3); k = pg(4); v_Hb = pg(5); k_M = pg(6); v = pg(7); ome = pg(8);
  L_inf = L_m * (f - l_T);
  if nargin < 5
    L_0 = L_m * get_lb([g k v_Hb], f);
  end
  rT_B = TC_t/ (3/ k_M + 3 * f * L_m/ v);   % 1/d, von Bertalanffy growth rate
  L_t = L_inf - (L_inf - L_0) * exp(- rT_B * t);
  Ww = L_t.^3 * (1 + f * ome);
end
