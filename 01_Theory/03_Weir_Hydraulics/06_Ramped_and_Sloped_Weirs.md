# 06_Ramped_and_Sloped_Weirs — Ramped and Sloped-Crest Weirs

## 1. Purpose and Relevance to This Research

VAMONOS W4 (RectSlope), W8 (Diag30Slope), W9 (Diag45Slope) have sloped crests or downstream ramps. Ramped weirs change the discharge coefficient and flow pattern compared to vertical-crest weirs. Azimi et al. (2013) is the primary reference.

## 2. Physical Background

An upstream ramp accelerates flow toward the crest (can increase $C_d$). A downstream ramp allows flow to reattach gradually (can reduce separation losses). Crest slope changes the pressure distribution along the crest.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $L_u$ | Upstream ramp length | $\text{m}$ |
| $L_d$ | Downstream ramp length | $\text{m}$ |
| $P$ | Weir height | $\text{m}$ |
| $\alpha$ | Upstream ramp slope (vertical:horizontal) | $-$ |
| $\beta$ | Downstream ramp slope (vertical:horizontal) | $-$ |
| $L_d/P$ | Relative downstream ramp length | $-$ |

## 4. Governing Equations

**Relative ramp length (VAMONOS W4):**
$$L_d/P = 0.396/0.200 = 1.98$$

**Azimi et al. (2013) ramp effect:**
- Downstream slope increase → $C_d$ increases.
- Upstream slope increase → $C_d$ decreases.

No closed-form equation published in accessible text; empirical correlations required.

## 5. VAMONOS Ramp Configurations

| Weir | Ramp Type | $L_u$ (m) | $L_d$ (m) | $L_d/P$ | Oblique? |
|---|---|---|---|---|---|
| W4 | Downstream ramp | 0 | 0.396 | 1.98 | No |
| W8 | Downstream slope (oblique) | ? | ? | ? | Yes, 30° |
| W9 | Downstream slope (oblique) | ? | ? | ? | Yes, 45° |

Exact ramp lengths for W8, W9 not specified in accessible documentation — requires `DrawWeir.m` analysis or geometry PDF verification.

## 6. Assumptions

- Steady free flow.
- Ramp does not cause flow separation (mild slope).
- Hydrostatic pressure assumption may be violated on steep ramps.

## 7. Limitations

- Azimi et al. (2013) covers free flow only — no submerged ramp correlations.
- Oblique + ramp combination (W8, W9) not addressed by any single published model.
- Exact ramp geometry for W8, W9 needs verification against PDF drawings.

## 8. Connection to This Project

- `baseline_matrix.csv`: Maps Azimi to W4, W8, W9.
- W4 has documented $L_d = 0.396\text{ m}$ from `DrawWeir.m` (X coordinates 409 to 805).
- W8, W9 oblique+slope: combined geometry unaddressed by literature — potential research gap.

## 9. References

- Azimi, A.H., et al. (2013). *J. Irrig. Drain. Eng.*, 139(1), 75–83.

## 10. Key Takeaways

- Ramped weirs: $C_d$ modified by ramp lengths and slopes.
- Downstream ramp increases $C_d$; upstream ramp decreases $C_d$.
- W4: $L_d/P = 1.98$ — significant downstream ramp.
- W8, W9: Oblique + sloped — no published model addresses this combination.