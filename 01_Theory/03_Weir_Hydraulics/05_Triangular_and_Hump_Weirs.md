# 05_Triangular_and_Hump_Weirs — Triangular (V-Notch) and Hump Weirs

## 1. Purpose and Relevance to This Research

Triangular (V-notch) and hump weirs have curved or angled crest profiles. The discharge equation differs from rectangular weirs ($H^{5/2}$ vs $H^{3/2}$). Relevant for understanding crest geometry effects, though VAMONOS does not include a pure V-notch weir.

## 2. Physical Background

For a V-notch weir, the flow area at the crest varies with head, giving a different exponent in the discharge equation. Hump weirs have a rounded crest profile where flow accelerates over the top.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $\theta$ | V-notch angle | rad or deg |
| $H_u$ | Upstream head above notch vertex | $\text{m}$ |
| $C_d$ | Discharge coefficient | $-$ |

## 4. Governing Equations

**V-notch (triangular) weir:**
$$Q = C_d \tan\left(\frac{\theta}{2}\right) H_u^{5/2} \sqrt{2g}$$

**Standard form (Kindsvater-Carter):**
$$Q = C_e \left(\frac{8}{15}\right) \sqrt{2g} \tan\left(\frac{\theta}{2}\right) H_e^{5/2}$$

where $C_e$ is the effective coefficient and $H_e$ includes velocity head correction.

## 5. Derivation

For a V-notch with angle $\theta$, the width at height $z$ above the vertex is $w(z) = 2z \tan(\theta/2)$. Integrating discharge over the notch:

$$Q = \int_0^{H_u} C_d \sqrt{2g(H_u - z)} \, 2z \tan(\theta/2) \, dz = C_d \tan(\theta/2) \sqrt{2g} \cdot \frac{2}{5} H_u^{5/2} \times \text{factor}$$

The standard coefficient $8/15$ emerges from the integration with appropriate contraction corrections.

## 6. Assumptions

- Sharp-crested V-notch.
- Free flow.
- Ventilated nappe (atmospheric pressure beneath nappe).
- Velocity of approach negligible or corrected.

## 7. Applicability and Validity Range

$H_u/P > 0.1$ typically. Not applicable to rectangular weirs without modification.

## 8. Limitations

- VAMONOS has no pure V-notch weir (W6 is "Compound notch" but is actually diagonal 45° plate per `DrawWeir.m`).
- W7 is described as "V-notch compound" in old metadata but `DrawWeir.m` shows diagonal 60° plate — nomenclature discrepancy resolved in geometry metadata fix.

## 9. Connection to This Project

Not directly applicable to VAMONOS weirs (all are rectangular planform or oblique plate). Included for completeness and to prevent misclassification.

## 10. References

- Kindsvater, W.E., Carter, R.W. (1957). Discharge over broad-crested weirs. USGS.
- Chow, V.T. (1959). *Open-Channel Hydraulics*.

## 11. Key Takeaways

- V-notch: $Q \propto H_u^{5/2}$ (vs $H_u^{3/2}$ for rectangular).
- Not applicable to VAMONOS geometries.
- Included to prevent misclassification of weir types.