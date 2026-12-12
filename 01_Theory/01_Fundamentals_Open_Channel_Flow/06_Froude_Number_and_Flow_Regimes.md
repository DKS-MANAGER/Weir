# 06_Froude_Number_and_Flow_Regimes — Froude Number and Flow Classification

## 1. Purpose and Relevance to This Research

The Froude number classifies flow as subcritical, critical, or supercritical, determining whether downstream conditions can influence upstream water level. This is essential for understanding free vs. submerged flow over weirs and for the Standard Step Method marching direction.

## 2. Physical Background

$Fr = V/\sqrt{gD}$ compares flow velocity to the speed of small gravity waves on the water surface ($\sqrt{gD}$ where $D = A/T$ is hydraulic depth). For a rectangular channel, $D = h$.

## 3. Definitions and Notation

| Symbol | Definition | SI Units | VAMONOS Example |
|---|---|---|---|
| $Fr$ | Froude number | $-$ | $0.153$ (subcritical, hand-check) |
| $V$ | Mean velocity | $\text{m}/\text{s}$ | $Q/(Bh)$ |
| $g$ | Gravitational acceleration | $\text{m}/\text{s}^2$ | $9.81$ |
| $D$ | Hydraulic depth ($A/T$) | $\text{m}$ | $h$ (rectangular) |
| $h$ | Water depth | $\text{m}$ | $0.15\text{–}0.32$ |
| $y_c$ | Critical depth ($Fr = 1$) | $\text{m}$ | $0.071594$ |

## 4. Governing Equations

**Froude number (rectangular channel):**
$$Fr = \frac{V}{\sqrt{gh}} = \frac{Q}{B h \sqrt{gh}}$$

**Flow regimes:**
- $Fr < 1$: Subcritical (tranquil) — downstream disturbances can travel upstream.
- $Fr = 1$: Critical — wave speed equals flow speed; hydraulic control.
- $Fr > 1$: Supercritical (rapid) — downstream disturbances cannot travel upstream.

**Critical depth (Fr = 1):**
$$y_c = \left(\frac{Q^2}{g B^2}\right)^{1/3}$$

## 5. Derivation

The speed of a small gravity wave on shallow water is $c = \sqrt{gD}$ where $D$ is hydraulic depth. The Froude number is the ratio $V/c$. Setting $Fr = 1$:

$$V = \sqrt{gh} \implies \frac{Q}{Bh} = \sqrt{gh} \implies Q^2 = g B^2 h^3 \implies y_c = \left(\frac{Q^2}{gB^2}\right)^{1/3}$$

## 6. Assumptions

- Hydrostatic pressure.
- Rectangular channel (hydraulic depth = water depth).
- Small-amplitude waves (linear wave speed).

## 7. Boundary Conditions

Not applicable — Fr is a diagnostic quantity computed from flow state.

## 8. Applicability and Validity Range

Valid for 1D open-channel flow. Used to determine:
- Standard Step marching direction (subcritical: march upstream from downstream BC; supercritical: march downstream from upstream BC).
- Whether downstream tailwater can affect upstream headwater (subcritical: yes; supercritical: no).
- Whether critical flow occurs at the weir crest (hydraulic control).

## 9. Limitations

- Does not capture 3D wave effects in oblique/compound weir flow.
- $Fr = 1$ is a singularity in the GVF differential equation — Standard Step cannot cross it automatically.

## 10. Published Experimental Evidence

Standard hydraulics (Chow, 1959). VAMONOS tests are predominantly subcritical upstream ($Fr \sim 0.1\text{–}0.3$) with critical flow near weir crests.

## 11. Connection to This Project

- `specific_energy.m`: Computes $Fr = V/\sqrt{gy}$.
- `standard_step.m`: Branches based on flow direction (subcritical/supercritical); cannot cross $Fr = 1$.
- `shallow_water.m`: HLL flux uses wave speed $c = \sqrt{gy}$; CFL condition depends on $|V| + c$.
- `analytical_validation()`: Confirms $y_c = 0.071594\text{ m}$, $Fr_c = 1.0$.

## 12. MATLAB Implementation

- `03_Basic_Hydraulics/specific_energy.m`: $Fr$ computation.
- `04_GVF_Model/standard_step.m`: Direction-dependent marching.
- `05_SaintVenant_Model/hll_flux.m`: Wave speeds $s_L, s_R = V \pm \sqrt{gy}$.

## 13. Verification Requirements

- Hand-check: $Q = 0.030\text{ m}^3/\text{s}$, $B = 0.50\text{ m}$, $h = 0.25\text{ m}$:
  - $V = 0.030/(0.50 \times 0.25) = 0.24\text{ m}/\text{s}$
  - $\sqrt{gh} = \sqrt{9.81 \times 0.25} = 1.566\text{ m}/\text{s}$
  - $Fr = 0.24/1.566 = 0.153 < 1$ (subcritical)

## 14. References

- Chow, V.T. (1959). *Open-Channel Hydraulics*. McGraw-Hill.
- Henderson, F.M. (1966). *Open Channel Flow*. Macmillan.

## 15. Key Takeaways

- $Fr = V/\sqrt{gh}$ compares flow speed to wave speed.
- $Fr < 1$: subcritical (downstream can affect upstream).
- $Fr > 1$: supercritical (downstream cannot affect upstream).
- $y_c = (Q^2/(gB^2))^{1/3} = 0.071594\text{ m}$ for $Q = 0.030\text{ m}^3/\text{s}$, $B = 0.50\text{ m}$.
- Critical flow at weir crest provides hydraulic control.