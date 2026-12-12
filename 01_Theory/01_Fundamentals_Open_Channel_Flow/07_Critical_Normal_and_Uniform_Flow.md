# 07_Critical_Normal_and_Uniform_Flow — Critical Depth, Normal Depth, Uniform Flow

## 1. Purpose and Relevance to This Research

Critical depth defines the hydraulic control at weir crests ($Fr = 1$). Normal depth defines uniform flow equilibrium (not applicable to VAMONOS horizontal flume). Both are computed by `critical_depth.m` and `normal_depth.m` respectively.

## 2. Physical Background

Critical depth occurs when specific energy is minimum for a given discharge. Normal depth occurs when gravity force balances friction resistance (uniform flow). On a horizontal bed ($S_0 = 0$), no finite normal depth exists for $Q > 0$.

## 3. Definitions and Notation

| Symbol | Definition | SI Units | MATLAB Variable |
|---|---|---|---|
| $y_c$ | Critical depth ($Fr = 1$) | $\text{m}$ | `yc` |
| $y_n$ | Normal depth (uniform flow) | $\text{m}$ | `yn` |
| $Q$ | Discharge | $\text{m}^3/\text{s}$ | `Q_in` |
| $B$ | Channel width | $\text{m}$ | `B` |
| $g$ | Gravity | $\text{m}/\text{s}^2$ | `g` |
| $n$ | Manning roughness | $\text{s}/\text{m}^{1/3}$ | `n` |
| $S_0$ | Bed slope | $-$ | `p.S0` = 0 |
| $S_f$ | Friction slope | $-$ | computed |

## 4. Governing Equations

**Critical depth (rectangular channel):**
$$y_c = \left(\frac{Q^2}{g B^2}\right)^{1/3}$$

**Critical velocity:**
$$V_c = \frac{Q}{B y_c} = \sqrt{g y_c}$$

**Critical specific energy:**
$$E_c = \frac{3}{2} y_c$$

**Manning uniform flow equation:**
$$V = \frac{1}{n} R_h^{2/3} S_0^{1/2}, \quad Q = \frac{1}{n} A R_h^{2/3} S_0^{1/2}$$

**Normal depth** (solve iteratively for $y_n$ where $S_f = S_0$):
$$\frac{n^2 Q^2}{A^2 R_h^{4/3}} = S_0$$

**Froude at normal depth:**
$$Fr_n = \frac{V_n}{\sqrt{g y_n}}$$

## 5. Derivation

Critical depth from minimizing specific energy:

$$E = h + \frac{Q^2}{2g B^2 h^2}$$

$$\frac{dE}{dh} = 1 - \frac{Q^2}{g B^2 h^3} = 0 \implies h^3 = \frac{Q^2}{g B^2} \implies y_c = \left(\frac{Q^2}{gB^2}\right)^{1/3}$$

Normal depth from equating friction slope to bed slope:

$$S_f = \frac{n^2 Q^2}{A^2 R_h^{4/3}} = S_0$$

For rectangular channel $A = Bh$, $R_h = Bh/(B+2h)$, this is solved iteratively.

## 6. Assumptions

- Rectangular channel.
- Hydrostatic pressure.
- Uniform flow for normal depth (constant depth, $d y/dx = 0$).
- Manning's resistance law.

## 7. Boundary Conditions

Critical depth: determined by $Q$, $B$, $g$ only (no boundary condition needed).
Normal depth: requires $S_0 > 0$; for $S_0 = 0$, no finite solution exists for $Q > 0$.

## 8. Applicability and Validity Range

Critical depth: applies at weir crests, sluice gates, free overfalls — any hydraulic control section.
Normal depth: applies to long prismatic channels with constant slope and discharge. **Not applicable to VAMONOS** ($S_0 = 0$).

## 9. Limitations

- `normal_depth.m` correctly rejects $S_0 \le 0$ (no finite $y_n$ on horizontal bed).
- Critical depth assumes rectangular cross-section — not directly applicable to non-prismatic weir sections.

## 10. Published Experimental Evidence

Standard hydraulics (Chow, 1959). VAMONOS hand-check values verified in `analytical_validation()`.

## 11. Connection to This Project

- `03_Basic_Hydraulics/critical_depth.m`: $y_c = (Q^2/(gB^2))^{1/3}$.
- `03_Basic_Hydraulics/normal_depth.m`: Iterative Manning solution; rejects $S_0 \le 0$.
- `03_Basic_Hydraulics/specific_energy.m`: $E_c = 1.5 y_c$ at $Fr = 1$.
- `analytical_validation()`: Confirms $y_c = 0.071594\text{ m}$, $y_n$ rejected ($S_0 = 0$).

## 12. MATLAB Implementation

- `critical_depth.m`: Direct computation.
- `normal_depth.m`: `fzero` on $S_f(y) - S_0 = 0$.

## 13. Verification Requirements

- Hand-check: $Q = 0.030\text{ m}^3/\text{s}$, $B = 0.50\text{ m}$, $g = 9.81\text{ m}/\text{s}^2$:
  - $y_c = (0.0009/(9.81 \times 0.25))^{1/3} = (0.0003670)^{1/3} = 0.071594\text{ m}$
  - $V_c = 0.030/(0.50 \times 0.071594) = 0.838\text{ m}/\text{s}$
  - $Fr_c = 0.838/\sqrt{9.81 \times 0.071594} = 1.000000$
  - $E_c = 1.5 \times 0.071594 = 0.107391\text{ m}$

## 14. References

- Chow, V.T. (1959). *Open-Channel Hydraulics*. McGraw-Hill.

## 15. Key Takeaways

- $y_c = (Q^2/(gB^2))^{1/3} = 0.071594\text{ m}$ for VAMONOS design point.
- $E_c = 1.5 y_c = 0.107391\text{ m}$ at critical flow.
- No finite normal depth on horizontal flume ($S_0 = 0$) — `normal_depth.m` rejects this case.
- Critical depth at weir crest = hydraulic control.