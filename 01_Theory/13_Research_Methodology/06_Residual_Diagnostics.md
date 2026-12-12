# 06_Residual_Diagnostics — Residual Analysis and Systematic Bias Detection

## 1. Purpose and Relevance to This Research

Residual diagnostics identify systematic, geometry-dependent biases that would justify deriving a new closure. Random scatter within uncertainty does not justify a new model — only persistent, repeatable bias does.

## 2. Residual Types

| Residual | Definition | What It Reveals |
|---|---|---|
| Bias | mean(err) | Systematic over/under-prediction |
| MAE | mean(|err|) | Average miss distance |
| RMSE | sqrt(mean(err²)) | Penalizes large misses |
| Residual vs. Q | err vs. discharge | Discharge-dependent bias |
| Residual vs. geometry | err vs. weir ID | Geometry-specific bias |

## 3. Systematic Bias Criteria

A bias justifies a new closure only if ALL of the following hold:

1. **Persistent:** Present across multiple discharges (not just one test).
2. **Repeatable:** Present across multiple tests in the same geometry class.
3. **Exceeds uncertainty:** MAE > 6 mm (combined measurement + numerical).
4. **Geometry-dependent:** Specific to one or more weir classes (not all weirs equally).
5. **Physically explainable:** A plausible mechanism using pre-solve inputs only.

## 4. What Does NOT Justify a New Closure

- Random scatter within ±6 mm.
- Single outliers.
- Bias present on all weirs equally (suggests global parameter error, not geometry effect).
- Bias that depends on post-solve measurements (circular predictor — Trap 1).

## 5. Connection to This Project

- `08_Research/run_week4_5_baselines.m`: Computes residuals per weir/regime.
- `09_Results/tables/published_model_comparison.csv`: Residual output.
- Week 6 Gate: Go/No-Go based on residual analysis.

## 6. Key Takeaways

- Only systematic, geometry-dependent bias exceeding uncertainty justifies new closure.
- 5 criteria must ALL be met.
- Random scatter within uncertainty does not justify new model.