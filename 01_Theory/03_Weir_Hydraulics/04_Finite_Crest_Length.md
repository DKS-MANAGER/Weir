# 04_Finite_Crest_Length — Finite-Crest Weir Hydraulics (Azimi et al.)

## 1. Purpose and Relevance to This Research

Finite-crest weirs (W4 RectSlope, W8 Diag30Slope, W9 Diag45Slope) have crests with non-zero length in the flow direction plus upstream/downstream ramps. Azimi et al. (2013) developed discharge coefficient correlations for these geometries. This is the required comparator for sloped VAMONOS geometries.

## 2. Physical Background

On a finite-crest weir, flow may not reach critical depth on the crest if the crest is short. Pressure distribution is non-hydrostatic near the crest edges. Upstream and downstream ramps affect the approach and recovery flow, changing the discharge coefficient.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $L_c$ | Crest length in flow direction | $\text{m}$ |
| $L_u$ | Upstream ramp length | $\text{m}$ |
| $L_d$ | Downstream ramp length | $\text{m}$ |
| $H$ | Head over crest | $\text{m}$ |
| $P$ | Weir height | $\text{m}$ |
| $\alpha$ | Upstream ramp slope (V:H) | $-$ |
| $\lambda$ | Crest slope (V:H) | $-$ |
| $\beta$ | Downstream ramp slope (V:H) | $-$ |
| $C_d$ | Discharge coefficient | $-$ |

## 4. Governing Equations

**Azimi et al. (2013) base equation (Eq. 1):**
$$Q = C_d B \sqrt{\frac{8g}{27}} H^{3/2}$$

**Discharge coefficient classification by $H/L_c$:**
- Long-crested: $H/L_c \approx 0\text{–}0.1$
- Broad-crested: $H/L_c \approx 0.1\text{–}0.4$
- Narrow-crested: $H/L_c \approx 0.4\text{–}2.0$
- Sharp-crested: $H/L_c > 2.0$

**Azimi and Rajaratnam (2009) $C_d$ correlations:**
Developed for long-crested, broad-crested, and narrow-crested weir ranges, for both square-edged and rounded entrances.

**Ramp effects (Azimi et al., 2013):**
- Downstream slope increase → $C_d$ increases.
- Upstream slope increase → $C_d$ decreases.

## 5. Derivation

From Azimi and Rajaratnam (2009), assuming parallel critical flow on the crest:

$$Q = C_d B \sqrt{\frac{8}{27}g} H^{3/2}$$

The coefficient $8/27$ comes from $y_c = 2H/3$ and $V_c = \sqrt{g y_c}$:

$$Q = B y_c \sqrt{g y_c} = B \sqrt{g} \left(\frac{2H}{3}\right)^{3/2} = B \sqrt{\frac{8g}{27}} H^{3/2}$$

$C_d$ is then determined empirically for each weir type and $H/L_c$ range.

## 6. Assumptions

- Parallel critical flow on crest (for broad-crested range).
- Hydrostatic pressure on crest.
- Steady, free flow.
- Symmetrical approach flow.

## 7. Boundary Conditions

Free flow: downstream water below crest.
Submerged: not covered by Azimi et al. (2013) — free flow only.

## 8. Applicability and Validity Range

Finite-crest weirs with upstream and/or downstream ramps, free flow only. Valid for the $H/L_c$ ranges and ramp slopes tested in the cited experimental studies (Table 1 of Azimi et al., 2013).

## 9. Limitations

- **Free flow only** — no submerged flow correlations in Azimi et al. (2013).
- Exact $C_d$ correlation equations require full-text transcription (flagged in unresolved-equation register).
- VAMONOS W4 has $L_d = 0.396\text{ m}$ downstream ramp — must match Azimi's tested ramp regimes.
- W8, W9 are oblique AND sloped — Azimi does not address obliquity.

## 10. Published Experimental Evidence

Azimi et al. (2013), *J. Irrig. Drain. Eng.*, 139(1), 75–83, DOI: 10.1061/(ASCE)IR.1943-4774.0000519. Table 1 summarizes experimental studies with classification by weir type, $h$, $L$, $P$, $L_w$, $H/L$, $H/L_w$, $H/(h+P)$, upstream slope, crest slope, downstream slope.

## 11. Connection to This Project

- `baseline_matrix.csv`: Maps Azimi to W4, W8, W9 (sloped/ramped geometries).
- W4: Rectangular with downstream ramp $L_d = 0.396\text{ m}$ — matches Azimi's downstream ramp cases.
- W8, W9: Oblique + sloped — Azimi addresses ramp but not obliquity; combined effect unaddressed.

## 12. MATLAB Implementation

No dedicated Azimi solver in current repository. Would need to be implemented for baseline comparison on W4, W8, W9.

## 13. Verification Requirements

- Obtain exact $C_d$ correlation equations from Azimi et al. (2013) full text (page/equation numbers needed).
- Verify $H/L_c$ range for VAMONOS W4, W8, W9 against Azimi's tested range.
- Confirm ramp slope conventions ($\alpha, \lambda, \beta$ in V:H).

## 14. References

- Azimi, A.H., Rajaratnam, N., Zhu, D.Z. (2013). Discharge characteristics of weirs of finite crest length with upstream and downstream ramps. *J. Irrig. Drain. Eng.*, 139(1), 75–83.
- Azimi, A.H., Rajaratnam, N. (2009). Discharge characteristics of finite-crest weirs. *J. Hydraul. Res.*

## 15. Key Takeaways

- Finite-crest weirs: $Q = C_d B \sqrt{8g/27} H^{3/2}$ with empirical $C_d$.
- Classification by $H/L_c$ ratio determines weir behavior category.
- Ramp effects: downstream slope increases $C_d$; upstream slope decreases $C_d$.
- Free flow only — submerged treatment not covered.
- Does not address obliquity — gap for W8, W9.