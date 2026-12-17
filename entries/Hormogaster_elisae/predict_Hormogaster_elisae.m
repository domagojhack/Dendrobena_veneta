function [prdData, info] = predict_Hormogaster_elisae(par, data, auxData)

  cPar = parscomp_st(par); vars_pull(par);
  vars_pull(cPar);  vars_pull(data);  vars_pull(auxData);

  pars_tp = [g k l_T v_Hb v_Hp];
  [tau_p, tau_b, l_p, l_b, info] = get_tp(pars_tp, f);
  if ~info; prdData = []; return; end
  L_b = L_m * l_b; L_p = L_m * l_p; L_i = L_m * (f - l_T);

  prdData.ab_15 = tau_b/ k_M/ tempcorr(temp.ab_15, T_ref, T_A);
  prdData.ab_18 = tau_b/ k_M/ tempcorr(temp.ab_18, T_ref, T_A);
  prdData.tp = (tau_p - tau_b)/ k_M/ tempcorr(temp.tp, T_ref, T_A);
  t_m = get_tm_s([g; l_T; h_a/ k_M^2; s_G], f, l_b);
  prdData.am = t_m/ k_M/ tempcorr(temp.am, T_ref, T_A);
  [U_E0, ~, info] = initial_scaled_reserve(f, [V_Hb; g; k_J; k_M; v]);
  if ~info; prdData = []; return; end
  prdData.Ww0 = 1 * U_E0 * p_Am * w_E/ mu_E/ d_E; % g, cocoon = eggs per cocoon x egg
  prdData.Wwb = L_b^3 * (1 + f * ome);
  prdData.Wwp = L_p^3 * (1 + f * ome);
  prdData.Wwi = L_i^3 * (1 + f * ome);
  pars_R = [kap; kap_R; g; k_J; k_M; L_T; v; U_Hb; U_Hp];
  prdData.Ri = tempcorr(temp.Ri, T_ref, T_A) * reprod_rate(L_i, f, pars_R);

end
