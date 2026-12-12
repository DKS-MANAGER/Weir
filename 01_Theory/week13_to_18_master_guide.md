# Complete Zero-to-Hero Study & Execution Workbook (Weeks 13–18)

> **Prerequisite:** You finished **Weeks 7–12** ([week7_to_12_master_guide.md](file:///F:/Weir/01_Theory/week7_to_12_master_guide.md)) and your new closure passes `test_limit_cases.m`.  
> **Goal of Weeks 13–18:** Prove that your MATLAB code is **numerically rock-solid (WP5)** and that your model predicts **unseen weir geometries without cheating (WP6)**.

---

## Weeks 13–16: Numerical Verification & Robustness (WP5)

### Concept 1: What Is Grid Independence & GCI? (1st-Year Explanation)
Your computer divides the `1.2 m` tank into tiny boxes of length `dx`.
- If `dx` is too big, the answer changes noticeably when you cut `dx` in half.
- **Grid Independence:** Keep halving `dx` (e.g., `0.020 m → 0.010 m → 0.005 m`) until the water-surface profile barely changes.
- **Grid Convergence Index (GCI):** A standard formula that turns the difference between your medium and fine grids into a numerical "error bar" (in mm):
  $$p = \frac{\ln(e_{12} / e_{23})}{\ln(2)}, \qquad \text{GCI}_{\text{fine}} = \frac{1.25\,e_{23}}{2^p - 1}$$
  where $e_{12}$ = RMSE difference between coarse & medium grids, and $e_{23}$ = RMSE difference between medium & fine grids.

*(Important: only trust `GCI` when $e_{23} < e_{12}$, meaning errors are actually shrinking as the grid gets finer!)*

---

### Concept 2: What Is CFL & Time-Step Sensitivity?
The **CFL number** controls how big a time step `dt` the solver takes:
$$\Delta t = \text{CFL} \cdot \frac{\Delta x}{\max(|V| + \sqrt{gh})}$$
- If `CFL > 1`, water jumps over an entire box in one step and the simulation blows up!
- We use `CFL = 0.4` and check `CFL = 0.2, 0.4, 0.5`. For a true steady-state solution, **all three must give the same water depth**.

---

### Code to Run in Weeks 13–16 (`07_Validation/test_wp5_suite.m`)
```matlab
function test_wp5_suite()
    setup_project();

    % 1. Basic & FVM verification (E0, E1, E2 + sharp-step lake-at-rest)
    analytical_validation();
    verify_gvf();
    verify_sv();

    % 2. Mesh-aligned full-profile grid convergence on Weir 4
    grid_independence();

    % 3. Limit-case & transition checks
    test_limit_cases();
    tanh_sensitivity();

    fprintf('=== WP5 VERIFICATION SUITE COMPLETE ===\n');
end
```

### Weeks 13–16 Pass Checklist
- [ ] Smooth-hump & sharp-step lake-at-rest error `< 1e-12 m` and `clip_vol == 0`.
- [ ] `flux_mass_err < 1e-3` on all steady FVM runs (separate from `outlet_q_err`).
- [ ] `CFL = 0.2, 0.4, 0.5` give identical steady depths to `< 0.1 mm`.
- [ ] Full-profile `L2` grid differences and `GCI` logged in `09_Results/tables/grid_independence.csv`.
- [ ] Every passive weir run has physically admissible head loss ($H_{\text{up}} \ge H_{\text{down}}$).

---

## Weeks 16–18: Calibration & Blind Geometry Transfer (WP6)

### Concept: Why Random Train/Test Splits Are "Cheating"!
Suppose you have 10 flow tests for `Weir 5 (Diag30)`.
- **BAD (Data Leakage):** Put 8 tests of `Weir 5` in training and 2 in testing. Your model already memorized `Weir 5`'s angle!
- **GOOD (Leave-One-Geometry-Out / LOWO):** Put **all 8 other weirs** in training, calibrate your model's physical parameters **without ever seeing `Weir 5`**, and then predict **all of `Weir 5` blind**.

### Keep Your Two Validation Domains Separate!
1. **Free-flow transferability (`Campaign 1`, 89 tests, all 9 weirs):** 9-fold LOWO — train on 8 geometries, predict the 9th.
2. **Submergence transferability (`Campaign 2`, 87 tests, Weirs 3, 4, 9 only):** 3-fold rotation — train on 2 geometries, predict the 3rd. *(Never claim submerged validation for all 9 weirs!)*

---

### Copy-Pasteable MATLAB Skeleton (`08_Research/geometry_transfer.m`)
```matlab
function geometry_transfer(T)
% GEOMETRY_TRANSFER Leave-One-Weir-Out (LOWO) calibration & blind validation.
%   T must be a table with columns: weir_id, Q_m3s, zD_m, zU_exp_m, P_m, B_m

    weirs = unique(T.weir_id);
    nW = numel(weirs);
    held_MAE_mm = zeros(nW, 1);

    for k = 1:nW
        w_test = weirs(k);
        idx_train = (T.weir_id ~= w_test);
        idx_test  = (T.weir_id == w_test);

        % 1. Calibrate ONE global parameter Cd_global on training weirs ONLY
        loss_fn = @(Cd) calc_rmse(T(idx_train, :), Cd);
        Cd_opt  = fminsearch(loss_fn, 1.90);

        % 2. Predict held-out weir BLIND (no peeking!)
        [~, errs_mm] = calc_rmse(T(idx_test, :), Cd_opt);
        held_MAE_mm(k) = mean(abs(errs_mm));

        fprintf('Held-out Weir %d | Train Cd=%.3f | Blind MAE=%.2f mm\n', ...
            w_test, Cd_opt, held_MAE_mm(k));
    end
end

function [rmse, errs_mm] = calc_rmse(Tsub, Cd)
    n = height(Tsub);
    errs_mm = zeros(n, 1);
    for i = 1:n
        res = @(zU) geometry_aware_closure(zU, Tsub.zD_m(i), 0.0, ...
                    Tsub.weir_id(i), Tsub.B_m(i), Tsub.P_m(i), Cd) - Tsub.Q_m3s(i);
        zU_pred = fzero(res, [Tsub.P_m(i) + 0.005, Tsub.P_m(i) + 1.0]);
        errs_mm(i) = (zU_pred - Tsub.zU_exp_m(i)) * 1000;
    end
    rmse = sqrt(mean(errs_mm.^2));
end
```

### Weeks 16–18 Done Check
- [ ] Every held-out weir's **Bias**, **MAE**, and **RMSE** is reported separately (never hide a bad weir inside an average!).
- [ ] Zero parameter retuning on the held-out weir.
- [ ] Combined uncertainty (measurement + numerical grid + boundary reconstruction) is plotted alongside your model errors.
- [ ] Git commit tagged before moving to Weeks 19–30 (optional CFD check, external validation with Tingey/Kabiri-Samani, and JHE manuscript writing).
