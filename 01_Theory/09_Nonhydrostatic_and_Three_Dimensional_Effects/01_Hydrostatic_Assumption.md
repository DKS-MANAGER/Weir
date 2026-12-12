# 01_Hydrostatic_Assumption — Hydrostatic Pressure Assumption and Its Limits

## 1. Purpose and Relevance to This Research

The hydrostatic pressure assumption underlies all 1D and 2D shallow water models. It breaks down over weir crests where vertical acceleration is significant. This is the primary reason García-Alén et al. (2021) found discrepancies between 2D SWE and VAMONOS measurements, and it motivates investigating whether 1D models can be corrected.

## 2. Physical Background

Hydrostatic pressure assumes vertical acceleration is negligible ($dw/dt \approx 0$), giving $p = \rho g(h-z)$. Over a weir crest, streamlines curve and vertical acceleration becomes significant, violating this assumption.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $p$ | Pressure | $\text{Pa}$ |
| $p_h$ | Hydrostatic pressure | $\text{Pa}$ |
| $p_{nh}$ | Non-hydrostatic pressure correction | $\text{Pa}$ |
| $w$ | Vertical velocity | $\text{m}/\text{s}$ |
| $D$ | Hydraulic depth | $\text{m}$ |

## 4. Governing Equations

**Hydrostatic pressure:**
$$p_h(z) = \rho g (h - z)$$

**Full pressure:**
$$p(z) = p_h(z) + p_{nh}(z)$$

**Non-hydrostatic pressure from vertical momentum:**
$$\rho \frac{Dw}{Dt} = -\frac{\partial p}{\partial z} - \rho g$$

## 5. Where Hydrostatic Assumption Breaks Down

| Location | Violation | Consequence |
|---|---|---|
| Weir crest (upstream edge) | Streamline curvature | Pressure non-hydrostatic |
| Weir crest (over crest) | Vertical acceleration | Pressure not $\rho g(h-z)$ |
| Nappe (free fall) | No pressure constraint | Atmospheric pressure |
| Hydraulic jump | Strong vertical acceleration | Large non-hydrostatic pressure |
| Downstream recirculation | Complex 3D flow | Hydrostatic invalid |

## 6. Connection to This Project

- `shallow_water.m`: Assumes hydrostatic pressure everywhere.
- García-Alén (2021): Attributes 2D SWE discrepancy partly to hydrostatic assumption.
- Felder & Chanson (2012): Measured non-hydrostatic pressure on broad-crested weir.
- Skokan (2026): Quantifies 2D SWE submergence limits.

## 7. Key Takeaways

- Hydrostatic assumption: $p = \rho g(h-z)$, valid for gradually varied flow.
- Breaks down over weir crests — known source of 1D/2D model error.
- Cannot be corrected by adjusting $C_d$ — model-form limitation.
- No non-hydrostatic solver in current MATLAB implementation.