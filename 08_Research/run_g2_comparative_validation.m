function run_g2_comparative_validation()
    disp('=== PHASE 2 (G2): COMPARATIVE VALIDATION ACROSS VAMONOS DATASET ===');

if
  ~isfile('02_Data/VAMONOS/vamonos_cases_194.csv')
      error('VAMONOS dataset CSV not found');
end cases =
    readtable('02_Data/VAMONOS/vamonos_cases_194.csv', 'FileType', 'text');
geom = readtable('02_Data/geometry_metadata.csv');

nCases = height(cases);
weir_list = unique(geom.weir_id);

    for
      w = 1 : numel(weir_list) w_id = weir_list{w};
    w_cases = cases(strcmp(cases.weir_id, w_id), :);
    n_w = height(w_cases);

    errs = [];
    geom_idx = find(strcmp(geom.weir_id, w_id));
    if isempty (geom_idx)
      , continue;
    end P = geom.P_m(geom_idx);
    B = geom.B_m(geom_idx);

        for
          i = 1 : n_w q_str = string(w_cases.Q_m3s(i));
        hu_str = string(w_cases.Hu_exp_m(i));
        if strlength (q_str)
          == 0 || strlength(hu_str) == 0 || q_str == "free" ||
              hu_str == "free" continue;
        end Q = str2double(q_str);
        Hu_exp = str2double(hu_str);
        if isnan (Q)
          || isnan(Hu_exp), continue;
        end

            Hd_val = w_cases.Hd_bc_m(i);
        if isnumeric (Hd_val)
          , Hd = double(Hd_val);
        else
          , Hd = str2double(string(Hd_val));
        end if isnan (Hd), Hd = 0.05;
        end

            Cd = 0.4;
        try res = @(zU) baseline_garcia_alen_ibc(zU, Hd, P, B, Cd) - Q;
        zU_pred = fzero(res, [ P + 0.001, P + 1.5 ]);
        errs(end + 1) = (zU_pred - Hu_exp) * 1000;
        % mm catch continue;
        end end

            if ~isempty(errs) bias = mean(errs);
        mae = mean(abs(errs));
        rmse = sqrt(mean(errs.^ 2));
        fprintf(
            'Weir %s (n=%d): BIAS = %.2f mm | MAE = %.2f mm | RMSE = %.2f mm\n',
            w_id, numel(errs), bias, mae, rmse);
        else fprintf('Weir %s: No valid evaluated cases.\n', w_id);
        end end

            disp('G2 Comparative Validation COMPLETED.');
        end
