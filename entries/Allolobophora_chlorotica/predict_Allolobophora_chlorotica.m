function [prdData, info] = predict_Allolobophora_chlorotica(par, data, auxData)

  cPar = parscomp_st(par); vars_pull(par);
  vars_pull(cPar);  vars_pull(data);  vars_pull(auxData);

  TC = @(T) tempcorr(T, T_ref, T_A);

  pars_tp = [g k l_T v_Hb v_Hp];
  pars_R  = [kap; kap_R; g; k_J; k_M; L_T; v; U_Hb; U_Hp];
  pg = [L_m; l_T; g; k; v_Hb; k_M; v; ome];

  %% zero-variate data
  [tau_p, tau_b, l_p, l_b, info] = get_tp(pars_tp, f);
  if ~info; prdData = []; return; end
  L_b = L_m * l_b; L_i = L_m * (f - l_T);

  prdData.tp = (tau_p - tau_b)/ k_M/ TC(temp.tp);
  prdData.Wwb = L_b^3 * (1 + f * ome);

  %% uni-variate data
  prdData.Tab = tau_b/ k_M ./ TC(C2K(Tab(:,1)));
  R_i = reprod_rate(L_i, f, pars_R);
  prdData.TR = R_i * TC(C2K(TR(:,1)));

  prdData.tW = Ww_vB(tW(:,1), f, TC(temp.tW), pg);
  prdData.tW_u = Ww_vB(tW_u(:,1), f_u, TC(temp.tW_u), pg);

end

%% subfunction: von Bertalanffy growth in wet weight from birth at scaled functional response f
function Ww = Ww_vB(t, f, TC_t, pg)
  L_m = pg(1); l_T = pg(2); g = pg(3); k = pg(4); v_Hb = pg(5); k_M = pg(6); v = pg(7); ome = pg(8);
  L_inf = L_m * (f - l_T); L_0 = L_m * get_lb([g k v_Hb], f);
  rT_B = TC_t/ (3/ k_M + 3 * f * L_m/ v);
  L_t = L_inf - (L_inf - L_0) * exp(- rT_B * t);
  Ww = L_t.^3 * (1 + f * ome);
end
