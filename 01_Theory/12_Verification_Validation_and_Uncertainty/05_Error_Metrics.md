# 05_Error_Metrics — Error Metrics for Model Validation

## 1. Purpose and Relevance to This Research

Standardized error metrics (Bias, MAE, RMSE) are used to compare published models against VAMONOS data and to make the Week 6 Go/No-Go decision.

## 2. Governing Equations

**Error for test $k$:**
$$\text{err}_k = (z_{U,\text{pred}} - z_{U,\text{exp}}) \times 1000 \quad [\text{mm}]$$

**Bias (mean error):**
$$\text{Bias} = \frac{1}{N}\sum_{k=1}^N \text{err}_k$$

Positive bias = model predicts too high; negative = too low.

**MAE (mean absolute error):**
$$\text{MAE} = \frac{1}{N}\sum_{k=1}^N |\text{err}_k|$$

**RMSE (root mean square error):**
$$\text{RMSE} = \sqrt{\frac{1}{N}\sum_{k=1}^N \text{err}_k^2}$$

## 3. Computation Grouping

Errors are computed **per weir and per regime** (free vs. submerged), never pooled across all weirs together. This reveals geometry-specific systematic biases.

## 4. Week 6 Go/No-Go Threshold

**Combined uncertainty threshold:** 6 mm
- Measurement uncertainty: ~5 mm (Campaign 3, García-Alén 2021)
- Numerical uncertainty: ~1 mm (solver tolerance)
- Combined: ~6 mm

**Decision rule:**
- All MAE ≤ 6 mm → PIVOT (publish benchmark paper).
- Any weir class with persistent MAE > 6 mm across multiple Q → GO (derive new closure).

## 5. Connection to This Project

- `08_Research/run_week4_5_baselines.m`: Computes Bias, MAE, RMSE per weir/regime.
- `09_Results/tables/published_model_comparison.csv`: Output table.
- `MASTER_PLAN_WEEK1_TO_32.md`: Week 6 decision gate.

## 6. Key Takeaways

- Bias, MAE, RMSE computed per weir per regime.
- Threshold: 6 mm combined uncertainty.
- Never pool errors across different weir geometries.