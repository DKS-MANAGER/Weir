function run_all_baselines_194()
    disp('=== RUNNING 194-TEST VAMONOS BASELINE EVALUATION ===');
if
  ~isfile('02_Data/VAMONOS/vamonos_cases_194.csv') error('CSV not found');
end cases =
    readtable('02_Data/VAMONOS/vamonos_cases_194.csv', 'FileType', 'text');
geom = readtable('02_Data/geometry_metadata.csv');
nCases = height(cases);
errs = nan(nCases, 1);
valid_count = 0;
    for
      i = 1 : nCases q_str = string(cases.Q_m3s(i));
    hu_str = string(cases.Hu_exp_m(i));
    if strlength (q_str)
      == 0 || strlength(hu_str) == 0 continue;
    end if q_str == "free" || hu_str == "free" continue;
    end Q = str2double(q_str);
    Hu_exp = str2double(hu_str);
    if isnan (Q)
      || isnan(Hu_exp) continue;
    end weir_id = char(cases.weir_id(i));
    geom_idx = find(strcmp(geom.weir_id, weir_id));
    if isempty (geom_idx)
      continue;
    end P = geom.P_m(geom_idx);
    B = geom.B_m(geom_idx);
    Hd_val = cases.Hd_bc_m(i);
    if isnumeric (Hd_val)
      Hd = double(Hd_val);
    else
      Hd = str2double(string(Hd_val));
    end if isnan (Hd) Hd = 0.05;
    end Cd = 0.4;
    try res = @(zU) baseline_garcia_alen_ibc(zU, Hd, P, B, Cd) - Q;
    zU_pred = fzero(res, [ P + 0.001, P + 1.5 ]);
    valid_count = valid_count + 1;
    errs(valid_count) = (zU_pred - Hu_exp) * 1000;
    catch continue;
    end end errs = errs(1 : valid_count);
    bias = mean(errs);
    mae = mean(abs(errs));
    rmse = sqrt(mean(errs.^ 2));
    fprintf('Processed %d valid test cases.\n', valid_count);
    fprintf('Baseline Error Metrics (Garcia-Alen):\n');
    fprintf('  BIAS : %.2f mm\n', bias);
    fprintf('  MAE  : %.2f mm\n', mae);
    fprintf('  RMSE : %.2f mm\n', rmse);
    if mae
      > 2.0 fprintf(
            '>>> GO DECISION: MAE (%.2f mm) exceeds threshold (2.0 mm). Proceed to WP4 Planform-Aware G-IBC development.\n',
            mae);
    else
      fprintf(
          '>>> NO-GO DECISION: Baseline models predict within acceptable tolerance.\n');
    end disp('194-Test VAMONOS Baseline Evaluation COMPLETED.');
    end
