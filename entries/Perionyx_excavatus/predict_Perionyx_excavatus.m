function [prdData, info] = predict_Perionyx_excavatus(par, data, auxData)

  cPar = parscomp_st(par); vars_pull(par);
  vars_pull(cPar);  vars_pull(data);  vars_pull(auxData);

  TC = @(T) tempcorr(T, T_ref, T_A);

  pars_tp = [g k l_T v_Hb v_Hp];
  pars_R  = [kap; kap_R; g; k_J; k_M; L_T; v; U_Hb; U_Hp];
  pg = [L_m; l_T; g; k; v_Hb; k_M; v; ome];

  %% zero-variate data (batches, f)
  [tau_p, tau_b, l_p, l_b, info] = get_tp(pars_tp, f);
  if ~info; prdData = []; return; end
  prdData.ab = tau_b/ k_M/ TC(temp.ab);
  prdData.tp = (tau_p - tau_b)/ k_M/ TC(temp.tp);

  [U_E0, ~, info] = initial_scaled_reserve(f, [V_Hb; g; k_J; k_M; v]);
  if ~info; prdData = []; return; end
  prdData.Ww0 = U_E0 * p_Am * w_E/ mu_E/ d_E; % g, one egg per cocoon
  L_i_s = L_m * (f_s - l_T);
  prdData.Wwi = L_i_s^3 * (1 + f_s * ome); % ultimate weight is from single worms

  %% uni-variate data
  prdData.tW_b = Ww_vB(tW_b(:,1), f,   TC(temp.tW_b), pg);
  prdData.tW_s = Ww_vB(tW_s(:,1), f_s, TC(temp.tW_s), pg);
  prdData.tN_b = N_cum(tN_b(:,1), f,   TC(temp.tN_b), pg, pars_R);
  prdData.tN_s = N_cum(tN_s(:,1), f_s, TC(temp.tN_s), pg, pars_R);

end

%% subfunction: von Bertalanffy growth in wet weight from birth
function Ww = Ww_vB(t, f, TC_t, pg)
  L_m = pg(1); l_T = pg(2); g = pg(3); k = pg(4); v_Hb = pg(5); k_M = pg(6); v = pg(7); ome = pg(8);
  L_inf = L_m * (f - l_T); L_0 = L_m * get_lb([g k v_Hb], f);
  rT_B = TC_t/ (3/ k_M + 3 * f * L_m/ v);
  L_t = L_inf - (L_inf - L_0) * exp(- rT_B * t);
  Ww = L_t.^3 * (1 + f * ome);
end

%% subfunction: cumulative embryo production from birth, growth along von Bertalanffy
function N = N_cum(t_data, f, TC_t, pg, pars_R)
  ome = pg(8);
  t = linspace(0, max(t_data), 500)';
  L = (Ww_vB(t, f, TC_t, pg)/ (1 + f * ome)).^(1/3);
  R = TC_t * reprod_rate(L, f, pars_R);
  N = interp1(t, cumtrapz(t, R), t_data);
end
