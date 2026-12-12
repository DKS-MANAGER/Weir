# 02_Froude_Similarity — Froude Similarity

## 1. Purpose and Relevance to This Research

Froude similarity is the governing similarity law for free-surface flows dominated by gravity. It ensures that the ratio of inertial to gravitational forces is the same between model and prototype.

## 2. Governing Equation

$$Fr_m = Fr_p \implies \frac{V_m}{\sqrt{g L_m}} = \frac{V_p}{\sqrt{g L_p}}$$

**Scale relationships (Froude scaling):**
| Quantity | Scale Ratio |
|---|---|
| Length | $L_r$ |
| Time | $L_r^{1/2}$ |
| Velocity | $L_r^{1/2}$ |
| Discharge | $L_r^{5/2}$ |
| Force | $L_r^3$ |

## 3. Applicability to VAMONOS

VAMONOS is a laboratory experiment (not a scaled model of a prototype). Froude similarity is not directly relevant unless comparing to field-scale weirs. However, the $Fr$ value determines whether laboratory results can be extrapolated.

## 4. Limitations

- Reynolds effects neglected (turbulent flow assumed).
- Surface tension neglected (Weber number high).
- Viscous scaling not maintained — full Reynolds similarity impossible with Froude scaling.

## 5. Key Takeaways

- Froude similarity governs free-surface gravity flows.
- VAMONOS is a laboratory experiment — scaling to field requires care.
- $Fr$ determines flow regime (subcritical/critical/supercritical).