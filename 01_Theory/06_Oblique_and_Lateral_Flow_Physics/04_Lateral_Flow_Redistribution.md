# 04_Lateral_Flow_Redistribution — Lateral Flow Redistribution in Compound Weirs

## 1. Purpose and Relevance to This Research

Lateral flow redistribution occurs when flow is nonuniform across the channel width (compound weirs, oblique weirs). Yildiz & Uijttewaal (2025) developed a 1D correction based on flow-rate variance across notches. This is directly relevant to VAMONOS W1 (Duckbill) and W2 (DoubleRect).

## 2. Physical Background

When a compound weir has multiple crest segments at different heights or positions, flow redistributes laterally. Water flows toward lower crest sections, creating transverse velocity components. The 1D assumption of uniform flow across the width breaks down.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $\sigma_Q$ | Standard deviation of flow rates across notches | $\text{m}^3/\text{s}$ |
| $Q_d^*$ | Dimensionless flow-rate variance | $-$ |
| $C_L$ | Lateral correction factor | $-$ |
| $B$ | Uncontracted flume width | $\text{m}$ |
| $h_u$ | Upstream flow depth above bed | $\text{m}$ |

## 4. Governing Equations

**Yildiz & Uijttewaal (2025) lateral correction:**
$$Q_d^* = \frac{\sigma_Q}{B g^{0.5} h_u^{1.5}}$$

$$C_L = 0.99 - 16.22 Q_d^*$$

$$Q_{\text{corr}} = C_L \cdot Q$$

where $\sigma_Q$ is the standard deviation of flow rates over individual weir notches.

## 5. Physical Interpretation

- $Q_d^* \to 0$: Uniform flow across width, $C_L \to 0.99$ (near unity).
- $Q_d^*$ increases: More nonuniform flow, $C_L$ decreases (more lateral redistribution loss).
- Correction accounts for energy lost to lateral mixing and secondary currents.

## 6. Assumptions

- Compound weir with individually acting notches.
- Flow rate can be computed per notch using Kindsvater-Carter.
- Variance of notch flow rates correlates with lateral redistribution loss.
- Free flow only.

## 7. Limitations

- Free flow only — no submerged flow lateral correction in Yildiz 2025.
- Developed for sharp-crested compound weirs — may not apply to broad/finite-crest.
- Requires per-notch flow rate computation (not available in 1D model without iteration).
- VAMONOS W1 (Duckbill) has curved planform — notch definition is not straightforward.

## 8. Connection to This Project

- `baseline_matrix.csv`: Maps Yildiz 2025 to W1, W2 only.
- `yildiz_compound_model.m`: Implements Yildiz compound-weir model.
- Model C (proposed): Lateral-interaction correction — only if A & B fail AND evidence exists.

## 9. References

- Yildiz, B., Uijttewaal, W.S.J. (2025). *JHE*, 151(4), 04025013.

## 10. Key Takeaways

- Lateral redistribution occurs in compound/oblique weirs.
- Yildiz 2025 correction: $C_L = 0.99 - 16.22 Q_d^*$.
- Free flow only, sharp-crested compound weirs.
- Cannot claim novelty — Yildiz 2025 already published this.