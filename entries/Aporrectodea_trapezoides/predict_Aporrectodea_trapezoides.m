function [prdData, info] = predict_Aporrectodea_trapezoides(par, data, auxData)

  cPar = parscomp_st(par); vars_pull(par);
  vars_pull(cPar);  vars_pull(data);  vars_pull(auxData);

  TC = @(T) tempcorr(T, T_ref, T_A);

  pars_tp = [g k l_T v_Hb v_Hp];
  pars_R  = [kap; kap_R; g; k_J; k_M; L_T; v; U_Hb; U_Hp];
  pg = [L_m; l_T; g; k; v_Hb; k_M; v; ome];

  %% zero-variate data
  [tau_p, tau_b, l_p, l_b, info] = get_tp(pars_tp, f);
  if ~info; prdData = []; return; end
  L_b = L_m * l_b; L_p = L_m * l_p; L_i = L_m * (f - l_T);

  prdData.ab = tau_b/ k_M/ TC(temp.ab);
  prdData.tp = (tau_p - tau_b)/ k_M/ TC(temp.tp);
  t_m = get_tm_s([g; l_T; h_a/ k_M^2; s_G], f, l_b);
  prdData.am = t_m/ k_M/ TC(temp.am);

  [U_E0, ~, info] = initial_scaled_reserve(f, [V_Hb; g; k_J; k_M; v]);
  if ~info; prdData = []; return; end
  prdData.Ww0 = 1.67 * U_E0 * p_Am * w_E/ mu_E/ d_E; % g, cocoon = 1.67 eggs
  prdData.Wwb = L_b^3 * (1 + f * ome);
  prdData.Wwp = L_p^3 * (1 + f * ome);
  prdData.Wwi = L_i^3 * (1 + f * ome);
  prdData.Ri = TC(temp.Ri) * reprod_rate(L_i, f, pars_R);

  %% uni-variate data
  prdData.tW = Ww_vB(tW(:,1), f, TC(temp.tW), pg);

end

%% subfunction: von Bertalanffy growth in wet weight from birth
function Ww = Ww_vB(t, f, TC_t, pg)
  L_m = pg(1); l_T = pg(2); g = pg(3); k = pg(4); v_Hb = pg(5); k_M = pg(6); v = pg(7); ome = pg(8);
  L_inf = L_m * (f - l_T); L_0 = L_m * get_lb([g k v_Hb], f);
  rT_B = TC_t/ (3/ k_M + 3 * f * L_m/ v);
  L_t = L_inf - (L_inf - L_0) * exp(- rT_B * t);
  Ww = L_t.^3 * (1 + f * ome);
end
