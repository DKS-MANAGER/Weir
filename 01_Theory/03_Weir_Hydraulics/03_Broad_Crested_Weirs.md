# 03_Broad_Crested_Weirs — Broad-Crested Weir Hydraulics

## 1. Purpose and Relevance to This Research

Broad-crested weirs have a crest length in the flow direction sufficient for parallel flow and hydrostatic pressure on the crest. Critical depth occurs on the crest ($Fr = 1$). This is the theoretical basis for the broad-crested weir equation $Q = C_d B \sqrt{g} (2H_u/3)^{3/2}$ and is relevant to VAMONOS W3 (modeled as broad-crested in some literature).

## 2. Physical Background

On a broad crest, flow accelerates to critical depth at some point on the crest, then decelerates downstream. The pressure distribution on the crest is hydrostatic. The discharge is controlled by the critical section.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $L_c$ | Crest length in flow direction | $\text{m}$ |
| $H_u$ | Upstream head above crest | $\text{m}$ |
| $y_c$ | Critical depth on crest | $\text{m}$ |
| $C_d$ | Discharge coefficient | $-$ or $\text{m}^{1/2}/\text{s}$ |

## 4. Governing Equations

**Broad-crested weir free-flow equation:**
$$Q = C_d B \sqrt{g} \left(\frac{2H_u}{3}\right)^{3/2} = C_d B \sqrt{\frac{8g}{27}} H_u^{3/2}$$

**Critical depth on crest:**
$$y_c = \left(\frac{Q^2}{g B^2}\right)^{1/3}$$

**Specific energy at crest:**
$$E_c = \frac{3}{2} y_c = z_b + y_c + \frac{V_c^2}{2g}$$

**Crest length classification (Azimi et al., 2013):**
- Long-crested: $H/L_c \approx 0\text{–}0.1$
- Broad-crested: $H/L_c \approx 0.1\text{–}0.4$
- Narrow-crested: $H/L_c \approx 0.4\text{–}2.0$
- Sharp-crested: $H/L_c > 2.0$

## 5. Derivation

Assuming critical flow occurs on the crest with hydrostatic pressure:

$$E = y_c + \frac{Q^2}{2g B^2 y_c^2} = z_b + H_u$$

Minimizing $E$ with respect to $y_c$ gives $y_c = (Q^2/(gB^2))^{1/3}$. Substituting:

$$Q = B y_c \sqrt{g y_c} = B \sqrt{g} y_c^{3/2}$$

With $H_u = \frac{3}{2} y_c$ (from energy conservation: $H_u = y_c + y_c/2 = 3y_c/2$):

$$Q = B \sqrt{g} \left(\frac{2H_u}{3}\right)^{3/2} = C_d B \sqrt{g} \left(\frac{2H_u}{3}\right)^{3/2}$$

where $C_d$ accounts for non-ideal effects.

## 6. Assumptions

- Critical flow occurs on the crest.
- Hydrostatic pressure on crest.
- Horizontal crest (no slope in flow direction).
- Parallel streamlines on crest.

## 7. Boundary Conditions

Upstream head $H_u$ specified; downstream condition determines free vs. submerged regime.

## 8. Applicability and Validity Range

$H/L_c$ between 0.1 and 0.4 (broad-crested range). Not valid for sharp-crested ($H/L_c > 2$) or long-crested ($H/L_c < 0.1$) without modification.

## 9. Limitations

- Does not account for crest slope or upstream/downstream ramps.
- $C_d$ varies with crest length, approach conditions, and weir height.
- VAMONOS W3 is a sharp 3 mm plate, not truly broad-crested — classification in literature is ambiguous.

## 10. Published Experimental Evidence

Azimi et al. (2013) classify weirs by $H/L_c$ ratio. Felder & Chanson (2012) measured pressure on broad-crested weirs showing hydrostatic assumption is reasonable on the crest but breaks down near the upstream edge.

## 11. Connection to This Project

- García-Alén (2021) uses $Q = C_d B (z_U - z_w)^{3/2}$ which is dimensionally different from broad-crested form (Cd has units $\text{m}^{1/2}/\text{s}$ vs dimensionless).
- VAMONOS W3 is described as "Rectangular sharp plate" in `DrawWeir.m` but García-Alén Table 3 models it as internal condition with $C_d = 1.99$.

## 12. MATLAB Implementation

No dedicated broad-crested solver; García-Alén IBC is used for all weirs including W3.

## 13. Verification Requirements

- Confirm $C_d$ units: $\text{m}^{1/2}/\text{s}$ (García-Alén) vs dimensionless (classical broad-crested).
- Hand-check: $Q = 1.99 \times 0.50 \times (0.093)^{3/2} = 0.0282\text{ m}^3/\text{s}$ for W3 free flow.

## 14. References

- Azimi, A.H., Rajaratnam, N., Zhu, D.Z. (2013). Discharge characteristics of weirs of finite crest length. *J. Irrig. Drain. Eng.*, 139(1), 75–83.
- Felder, S., Chanson, H. (2012). *J. Irrig. Drain. Eng.*, 138(11).

## 15. Key Takeaways

- Broad-crested weir: critical flow on crest, hydrostatic pressure.
- $Q = C_d B \sqrt{g} (2H_u/3)^{3/2}$ with dimensionless $C_d$.
- García-Alén form uses dimensional $C_d$ in $\text{m}^{1/2}/\text{s}$ — not directly comparable.
- VAMONOS W3 is sharp plate (3 mm), not broad-crested — modeling choice needs documentation.