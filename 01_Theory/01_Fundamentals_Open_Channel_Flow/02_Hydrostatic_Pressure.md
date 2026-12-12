# 02_Hydrostatic_Pressure — Pressure Distribution in Open-Channel Flow

## 1. Purpose and Relevance to This Research

The hydrostatic pressure assumption is the foundation of the 1D shallow water equations used in `shallow_water.m`. This document derives the pressure distribution, resultant force, and explains where the assumption breaks down over weir crests.

## 2. Physical Background

In open-channel flow, vertical accelerations are typically small compared to gravity. The vertical momentum equation reduces to:

$$\frac{\partial p}{\partial z} = -\rho g$$

which integrates to a linear pressure distribution from the free surface ($p = 0$ gauge) to the bed.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $p$ | Pressure (gauge) | $\text{Pa} = \text{N}/\text{m}^2$ |
| $z$ | Vertical coordinate above bed | $\text{m}$ |
| $h$ | Water depth | $\text{m}$ |
| $\rho$ | Water density | $\text{kg}/\text{m}^3$ |
| $g$ | Gravitational acceleration | $\text{m}/\text{s}^2$ |
| $F_p$ | Hydrostatic pressure resultant on a vertical section | $\text{N}$ |

## 4. Governing Equations

**Vertical pressure distribution:**
$$p(z) = \rho g (h - z)$$

where $z = 0$ at the bed and $z = h$ at the free surface.

**Hydrostatic pressure resultant on a vertical rectangular section of width $B$:**
$$F_p = \int_0^h p(z) B \, dz = \frac{1}{2} \rho g B h^2$$

**Hydrostatic pressure force per unit weight (Saint-Venant momentum flux term):**
$$\frac{F_p}{\rho g} = \frac{1}{2} B h^2$$

This is the pressure term $I_1 = \frac{1}{2} B y^2$ appearing in the Saint-Venant flux vector $F(U)$.

## 5. Derivation

Starting from the vertical Navier–Stokes equation:

$$\rho \left(\frac{\partial w}{\partial t} + u\frac{\partial w}{\partial x} + v\frac{\partial w}{\partial y} + w\frac{\partial w}{\partial z}\right) = -\frac{\partial p}{\partial z} - \rho g + \mu \nabla^2 w$$

Under shallow-water assumptions (vertical velocity $w \approx 0$, vertical viscous stresses negligible), this reduces to:

$$\frac{\partial p}{\partial z} = -\rho g$$

Integrating from the free surface ($z = h$, $p = 0$ gauge) downward:

$$p(z) = \rho g (h - z)$$

## 6. Assumptions

- **Hydrostatic pressure:** Vertical acceleration is negligible.
- **Free surface is atmospheric:** $p = 0$ gauge at $z = h$.
- **Constant density:** $\rho = 1000\text{ kg}/\text{m}^3$.

## 7. Boundary Conditions

- At free surface ($z = h$): $p = p_{\text{atm}}$ (gauge $p = 0$).
- At bed ($z = 0$): $p = \rho g h$ (maximum pressure).

## 8. Applicability and Validity Range

Valid when water depth is large compared to vertical length scales of curvature, streamlines are nearly parallel and horizontal, and Froude number is not excessively high near crests.

**Breaks down over:** sharp-crested weir crests, broad-crested weir crests, hydraulic jumps, flow separation and recirculation zones.

## 9. Limitations

The 1D Saint-Venant equations assume hydrostatic pressure at every cell. Over a weir crest where vertical acceleration is significant, this assumption introduces model-form error not correctable by $C_d$ or friction adjustment.

## 10. Published Experimental Evidence

Felder & Chanson (2012) measured non-hydrostatic pressure distributions on a broad-crested weir. García-Alén et al. (2021) attribute part of the 2D SWE discrepancy to the hydrostatic assumption. Skokan et al. (2026) quantify submergence limits where hydrostatic 2D SWE fails.

## 11. Connection to This Project

- The pressure force $\frac{1}{2} g B h^2$ appears in the Saint-Venant momentum flux $F(U)$ in `hll_flux.m` and `shallow_water.m`.
- The hydrostatic reconstruction in `shallow_water.m` (Audusse et al., 2004) preserves lake-at-rest equilibrium under this assumption.
- Non-hydrostatic effects over weir crests are a known source of error but are not modeled in the current 1D solvers.

## 12. MATLAB Implementation

- `hll_flux.m`: Computes pressure term $\frac{1}{2} g B y^2$ in flux vector.
- `shallow_water.m`: Well-balanced bed-slope pressure terms $p_L, p_R$ derived from hydrostatic reconstruction.

## 13. Verification Requirements

- Hand-check: For $B = 0.50\text{ m}$, $h = 0.25\text{ m}$, $F_p/(\rho g) = 0.5 \times 0.50 \times 0.25^2 = 0.015625\text{ m}^3$.
- Lake-at-rest test (`verify_sv.m`): Still water over a bed step should remain flat to machine precision ($\sim 10^{-17}\text{ m}$) — confirms hydrostatic reconstruction preserves the pressure–bed-slope balance.

## 14. References

- Audusse, E., et al. (2004). A fast and stable well-balanced scheme with hydrostatic reconstruction for shallow water flows. *SIAM Journal on Scientific Computing*, 25(6), 2050–2065.
- Felder, S., Chanson, H. (2012). Free-surface profiles, velocity and pressure distributions on a broad-crested weir. *Journal of Irrigation and Drainage Engineering*, 138(11), 1020–1030.
- Skokan, et al. (2026). Applicability limits for using 2D shallow-water models to predict discharge over fixed-crest weirs. *Water*.

## 15. Key Takeaways

- Hydrostatic pressure: $p(z) = \rho g (h - z)$, linear with depth.
- Pressure resultant per unit weight: $\frac{1}{2} B h^2$ — appears directly in Saint-Venant flux.
- Center of pressure at $h/3$ above bed.
- Assumption breaks down over weir crests — a known source of 1D model error.