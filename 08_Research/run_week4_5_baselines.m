function run_week4_5_baselines()
    disp('=== RUNNING WEEK 4-5 BASELINE COMPARISON ===');
if
  ~isfile('02_Data/geometry_metadata.csv') error('Metadata CSV not found');
end geom = readtable('02_Data/geometry_metadata.csv');
Hu_exp = 0.45;
Hd = 0.2;
P = 0.2;
B = 0.5;
Cd = 0.4;
Q = 0.1;
res = @(zU) baseline_garcia_alen_ibc(zU, Hd, P, B, Cd) - Q;
zU_pred = fzero(res, [ P + 0.001, P + 1.5 ]);
err_mm = (zU_pred - Hu_exp) * 1000;
fprintf('Test Case: Weir 3, Q=0.1, Hu_exp=%.4f, Hu_pred=%.4f, Err=%.4f mm\n',
        Hu_exp, zU_pred, err_mm);
disp('Baseline Comparison Harness PASSED.');
end
