# 02_Existing_Model_Comparison — Published Model Inventory

## 1. Purpose and Relevance to This Research

Before deriving any new equation, all existing published models must be tested fairly on VAMONOS data. This document inventories the models, their applicability domains, and their governing equations.

## 2. Model Inventory (M0–M8)

| Model ID | Reference | Governing Equation | Applicable Weirs | Flow Regime | Status |
|---|---|---|---|---|---|
| M0 | Classical weir equation | $Q = C_d B H_u^{3/2}$ | W3 (sharp rectangular) | Free | Baseline |
| M1 | Borghei (2003, 2006) | Empirical $C_d(\theta)$ + submergence | W5–W7 | Free + submerged | External benchmark |
| M2 | Kabiri-Samani (2010) | Effective length + threshold | W5–W7 | Free + submerged | External benchmark |
| M3 | Wols (2006) | $V_n = V\cos\theta$, $L_c = B/\cos\theta$ | W5–W7 | Free | Published — not novel |
| M4 | Yildiz 2025 | Kindsvater-Carter + lateral correction | W1, W2 | Free | Published — not novel |
| M5 | Yildiz 2026 | Downstream momentum balance + $\psi$ | W1, W2 | Submerged | Published — not novel |
| M6 | Azimi (2013, 2014) | Finite-crest $C_d$ correlations | W4, W8, W9 | Free | External benchmark |
| M7 | Azimi (2013, 2014) | Ramp corrections | W4, W8, W9 | Free | External benchmark |
| M8a | García-Alén (2021) | Two-branch IBC ($r = 0.67$) | W1–W9 | Free + submerged | Primary baseline |
| M8b | García-Alén (2021) | 2D SWE topography | W1–W9 | Free + submerged | Numerical reference |

## 3. Applicability Rules

- **Never** apply a model outside its validated geometry domain (mark N/A).
- **Never** apply free-flow models to submerged tests.
- **Never** apply submerged models to free-flow tests.
- **Never** use Yildiz 2025/2026 on W3–W9 (compound weirs only).
- **Never** use Wols/Kabiri-Samani/Borghei on W1, W2, W4 (straight oblique only).

## 4. Mode B Comparison Protocol

For each test case (known $Q_{\text{exp}}$, $z_D$, geometry):
1. Solve implicitly for $z_U$ using `fzero`: $Q_{\text{model}}(z_U) - Q_{\text{exp}} = 0$.
2. Compute error: $\text{err\_mm} = (z_{U,\text{pred}} - z_{U,\text{exp}}) \times 1000$.
3. Group by weir ID and regime.
4. Compute Bias, MAE, RMSE per group.

**Trap 5:** Never compare Rating Mode ($Q$ from $H_u$) directly against Hydraulic Mode ($H_u$ from $Q$) without converting to the same predicted quantity.

## 5. Key Takeaways

- 11 models in inventory, 8 with distinct formulations.
- Each model has strict applicability limits.
- Week 6 Gate: if all MAE ≤ 6 mm, PIVOT to benchmark paper.