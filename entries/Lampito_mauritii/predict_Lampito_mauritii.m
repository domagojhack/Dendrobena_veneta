function [prdData, info] = predict_Lampito_mauritii(par, data, auxData)

  cPar = parscomp_st(par); vars_pull(par);
  vars_pull(cPar);  vars_pull(data);  vars_pull(auxData);

  TC = @(T) tempcorr(T, T_ref, T_A);

  pars_tp = [g k l_T v_Hb v_Hp];
  pars_R  = [kap; kap_R; g; k_J; k_M; L_T; v; U_Hb; U_Hp];
  pg = [L_m; l_T; g; k; v_Hb; k_M; v; ome];

  %% zero-variate data
  [tau_p, tau_b, l_p, l_b, info] = get_tp(pars_tp, f);
  if ~info; prdData = []; return; end
  L_i = L_m * (f - l_T);

  prdData.ab = tau_b/ k_M/ TC(temp.ab);
  prdData.ab2 = tau_b/ k_M/ TC(temp.ab2);
  prdData.tp = (tau_p - tau_b)/ k_M/ TC(temp.tp);

  [U_E0, ~, info] = initial_scaled_reserve(f, [V_Hb; g; k_J; k_M; v]);
  if ~info; prdData = []; return; end
  prdData.Ww0 = 1.67 * U_E0 * p_Am * w_E/ mu_E/ d_E; % g, cocoon = 1.67 eggs (BhatChau2002)
  prdData.Wwi = L_i^3 * (1 + f * ome);
  prdData.Ri = TC(temp.Ri) * reprod_rate(L_i, f, pars_R);
  prdData.Ri2 = TC(temp.Ri2) * reprod_rate(L_i, f, pars_R);

  %% uni-variate data: von Bertalanffy growth from the observed start weight
  nm = {'tW15', 'tW20', 'tW25', 'tW30', 'tW35'};
  for i = 1:numel(nm)
    d = data.(nm{i});
    L_0 = (d(1,2)/ (1 + f * ome))^(1/3);
    prdData.(nm{i}) = Ww_vB0(d(:,1), f, TC(temp.(nm{i})), pg, L_0);
  end

end

%% subfunction: von Bertalanffy growth in wet weight from structural length L_0 at t = 0
function Ww = Ww_vB0(t, f, TC_t, pg, L_0)
  L_m = pg(1); l_T = pg(2); k_M = pg(6); v = pg(7); ome = pg(8);
  L_inf = L_m * (f - l_T);
  rT_B = TC_t/ (3/ k_M + 3 * f * L_m/ v);
  L_t = L_inf - (L_inf - L_0) * exp(- rT_B * t);
  Ww = L_t.^3 * (1 + f * ome);
end
