# 07_Discharge_Coefficients — Weir Discharge Coefficients

## 1. Purpose and Relevance to This Research

The discharge coefficient $C_d$ encapsulates all non-ideal effects (contraction, viscosity, surface tension, curvature, separation). VAMONOS weir-specific $C_d$ values are from García-Alén et al. (2021) Table 2. This document compiles all $C_d$ values and their units — critical because García-Alén's $C_d$ is dimensional ($\text{m}^{1/2}/\text{s}$), not dimensionless.

## 2. Physical Background

$$Q = C_{\text{dim}} B H_u^{3/2}$$

where $C_{\text{dim}}$ has units $\text{m}^{1/2}/\text{s}$. The dimensionless coefficient relates as:

$$C_d^{\text{dimless}} = C_{\text{dim}} / \sqrt{2g} \approx C_{\text{dim}} / 4.429$$

## 3. VAMONOS Discharge Coefficients (García-Alén et al., 2021, Table 2)

| Weir | $C_d$ ($\text{m}^{1/2}/\text{s}$) | $C_d^{\text{dimless}}$ (approx.) | Geometry |
|---|---|---|---|
| W1 | 1.81 | 0.409 | Duckbill compound |
| W2 | 1.75 | 0.395 | DoubleRect compound |
| W3 | 1.99 | 0.449 | Rectangular sharp plate |
| W4 | 2.13 | 0.481 | Rectangular with downstream ramp |
| W5 | 1.91 | 0.431 | Diagonal plate 30° |
| W6 | 1.87 | 0.422 | Diagonal plate 45° |
| W7 | 1.83 | 0.413 | Diagonal plate 60° |
| W8 | 2.11 | 0.476 | Diagonal 30° with slope |
| W9 | 1.95 | 0.440 | Diagonal 45° with slope |

**Calibration:** $C_d$ estimated from Campaign 1 tests with supercritical downstream boundary (free flow equation applies).

## 4. Dimensional Analysis

$$C_d^{\text{dimless}} = f\left(\frac{H_u}{P}, \frac{H_u}{L_c}, \frac{P}{y_c}, \theta, \text{weir shape}\right)$$

## 5. Comparison with Classical Coefficients

| Source | $C_d$ (dimensionless) | Applicability |
|---|---|---|
| Classical sharp-crested | ~0.62 | Rectangular, end contractions |
| Kindsvater-Carter | 0.602 + 0.075($H_u/P$) | Sharp-crested, $H_u/P$ dependent |
| García-Alén (dimensional) | 1.75–2.13 $\text{m}^{1/2}/\text{s}$ | VAMONOS 9 weirs |
| Broad-crested | 0.85–0.95 | Long crest, hydrostatic |

## 6. Limitations

- $C_d$ calibrated on free-flow tests only — may not be valid for submerged flow.
- Single $C_d$ per weir ignores discharge dependence.
- VAMONOS $C_d$ values are specific to the experimental facility and measurement method.

## 7. Connection to This Project

- `internal_weir.m`: Uses $C_d$ values from Table 2.
- `baseline_garcia_alen_ibc.m`: Same $C_d$ values.
- `baseline_matrix.csv`: Maps García-Alén to all 9 weirs with these $C_d$ values.

## 8. References

- García-Alén, G., et al. (2021). *Water*, 13, 2152, Table 2.
- Kindsvater, W.E., Carter, R.W. (1957). USGS.

## 9. Key Takeaways

- García-Alén $C_d$ has units $\text{m}^{1/2}/\text{s}$ — not dimensionless.
- VAMONOS $C_d$ values range from 1.75 to 2.13 $\text{m}^{1/2}/\text{s}$.
- Calibrated on free-flow Campaign 1 tests — submerged validity uncertain.
- Dimensionless equivalent: $C_d/4.429 \approx 0.40\text{–}0.48$.