# 08_Calibration_and_Validation_Splits — Calibration vs. Validation Data Splits

## 1. Purpose and Relevance to This Research

Calibration fits model parameters to data; validation tests on independent data. Mixing calibration and validation data causes data leakage and overoptimistic error estimates (Trap 4).

## 2. Split Strategy

| Split Type | Training Data | Validation Data | Purpose |
|---|---|---|---|
| **Leave-One-Weir-Out (LOWO)** | 8 weirs (Campaign 1) | 1 held-out weir | Test geometry transferability |
| **Campaign split** | Campaign 1 | Campaign 2 | Test regime transferability |
| **Random split** | Not used | Not used | **Never** — causes data leakage |

## 3. LOWO Procedure

1. Calibrate global parameter(s) $\boldsymbol{\beta}$ on 8 weirs via `fminsearch`.
2. Predict the 9th held-out weir blind (no parameter adjustment).
3. Rotate through all 9 weirs.
4. Report Bias, MAE, RMSE for each held-out weir separately.

## 4. Campaign 2 Submerged Split

- Train on 2 of W3/W4/W9, predict 3rd.
- Never claim submerged transferability for all 9 weirs (Campaign 2 only covers 3).

## 5. Key Takeaways

- Calibration ≠ validation — use independent data.
- LOWO is the correct split for geometry transferability.
- Never use random splits across tests of the same weir (data leakage).