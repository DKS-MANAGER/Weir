# 07_Parameter_Sensitivity — Parameter Sensitivity Analysis

## 1. Purpose and Relevance to This Research

Parameter sensitivity analysis quantifies how model outputs change with input parameter variations. It identifies which parameters most affect predictions and where calibration is most critical.

## 2. Parameters to Test

| Parameter | Range | Effect |
|---|---|---|
| $C_d$ | ±10% | Direct discharge scaling |
| Manning $n$ | 0.010–0.015 | Friction slope in GVF |
| CFL | 0.2–0.5 | Temporal stability |
| $\Delta x$ | 0.020–0.0025 | Spatial resolution |
| $r$ threshold | 0.60–0.75 | Free/submerged transition |

## 3. Connection to This Project

- `08_Research/sensitivity_analysis.m`: Parameter sensitivity.
- `08_Research/tanh_sensitivity.m`: Tanh blend parameter sensitivity.
- `09_Results/tables/manning_sensitivity.csv`: Manning sensitivity results.
- `09_Results/tables/submergence_comparison.csv`: Submergence sensitivity.

## 4. Key Takeaways

- $C_d$ is the most sensitive parameter for weir discharge.
- CFL and $\Delta x\) affect numerical accuracy, not physics.
- Sensitivity analysis identifies calibration priorities.