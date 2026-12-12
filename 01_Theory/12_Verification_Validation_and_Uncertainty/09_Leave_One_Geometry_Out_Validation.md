# 09_Leave_One_Geometry_Out_Validation — LOWO Validation Protocol

## 1. Purpose and Relevance to This Research

Leave-One-Weir-Out (LOWO) validation tests whether a model calibrated on 8 weirs can predict the 9th held-out weir without retuning. This is the standard for establishing geometry transferability — essential for claiming a generalizable weir model.

## 2. Procedure

**Free-flow LOWO (Campaign 1, 89 tests, all 9 weirs):**
1. For each weir $w \in \{W1, \dots, W9\}$:
   a. Calibrate global parameter(s) $\boldsymbol{\beta}$ on all tests except weir $w$.
   b. Predict weir $w$ blindly using calibrated $\boldsymbol{\beta}$.
   c. Record Bias, MAE, RMSE for weir $w$.
2. Report all 9 weir results separately — never pool.

**Submerged LOWO (Campaign 2, 87 tests, W3/W4/W9 only):**
1. Train on 2 of {W3, W4, W9}, predict the 3rd.
2. Rotate through all 3 combinations.
3. Never claim submerged transferability beyond W3/W4/W9.

## 3. Acceptance Criteria

| Criterion | Threshold |
|---|---|
| Held-out weir MAE | ≤ 6 mm (combined uncertainty) |
| Consistency across folds | No single weir consistently fails |
| Physical plausibility | Predictions within observed range |

## 4. Connection to This Project

- `08_Research/geometry_transfer.m`: LOWO implementation (planned for Week 16–20).
- `baseline_matrix.csv`: Maps which models apply to which weirs.
- Week 16–20 (WP6): LOWO blind validation execution.

## 5. Key Takeaways

- LOWO tests geometry transferability — the key requirement for a general weir model.
- Report per-weir results, never pooled.
- Submerged LOWO limited to W3/W4/W9 (Campaign 2 scope).
- Calibration on 8 weirs, prediction on 1 held-out weir — no retuning.