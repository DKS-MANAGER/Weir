# 05_Momentum_Equation — Momentum Equation and Momentum Function

## 1. Purpose and Relevance to This Research

The momentum equation defines the section momentum function $M = Q^2/A + gBy^2/2$, which is used in the control-volume jump conditions across the weir (`internal_weir.m`) and in the Saint-Venant momentum flux. It is also central to Yildiz & Uijttewaal (2026) submerged momentum balance and Wols et al. (2006) oblique momentum decomposition.

## 2. Physical Background

Newton's second law applied to a control volume: the net force on the fluid equals the rate of momentum flux out minus in. For a horizontal rectangular channel with hydrostatic pressure:

$$\sum F_x = \rho Q (V_2 - V_1)$$

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $M$ | Section momentum function | $\text{m}^4/\text{s}^2$ |
| $Q$ | Discharge | $\text{m}^3/\text{s}$ |
| $A$ | Cross-sectional area | $\text{m}^2$ |
| $B$ | Channel width | $\text{m}$ |
| $h, y$ | Water depth | $\text{m}$ |
| $g$ | Gravitational acceleration | $\text{m}/\text{s}^2$ |
| $F_{\text{structure}}$ | Force exerted by weir on fluid | $\text{N}$ |
| $\beta$ | Momentum correction coefficient | $-$ |

## 4. Governing Equations

**Section momentum function (per unit weight):**
$$\frac{M}{\rho g} = \frac{Q^2}{g A} + \frac{A \bar{y}}{1} = \frac{Q^2}{g B h} + \frac{B h^2}{2}$$

where $\bar{y} = h/2$ is the depth to the centroid of the pressure area.

**Momentum function as used in Saint-Venant flux:**
$$M = \frac{Q^2}{A} + \frac{g B h^2}{2}$$

**Control-volume momentum balance across weir:**
$$M^+ - M^- = \frac{F_{\text{structure}}}{\rho g} + F_{\text{other}}$$

where $M^-$ is upstream, $M^+$ is downstream.

**Momentum correction coefficient:**
$$\beta = \frac{1}{A V^2}\int_A u^2 \, dA$$

## 5. Derivation

From the integral momentum equation for a fixed control volume:

$$\sum F = \frac{d}{dt}\int_{CV} \rho \mathbf{V} \, dV + \int_{CS} \rho \mathbf{V}(\mathbf{V}\cdot\mathbf{n}) \, dA$$

For steady flow in a horizontal prismatic channel:

$$p_1 A_1 - p_2 A_2 - F_{\text{bed}} - F_{\text{structure}} = \rho Q (V_2 - V_1)$$

With hydrostatic pressure force $pA/\rho g = A\bar{y} = B h^2/2$ and neglecting bed shear for the reach immediately around the weir:

$$\frac{1}{2}gB h_1^2 + \frac{Q^2}{B h_1} - \frac{1}{2}gB h_2^2 - \frac{Q^2}{B h_2} = \frac{F_{\text{structure}}}{\rho g}$$

Rearranging:

$$\left(\frac{Q^2}{B h_2} + \frac{1}{2}gB h_2^2\right) - \left(\frac{Q^2}{B h_1} + \frac{1}{2}gB h_1^2\right) = -\frac{F_{\text{structure}}}{\rho g}$$

which defines the momentum jump $M^+ - M^- = -F_{\text{structure}}/(\rho g)$.

## 6. Assumptions

- Hydrostatic pressure distribution.
- Horizontal channel ($S_0 = 0$) for the weir control volume.
- Steady flow.
- $\beta = 1.0$ (uniform velocity distribution).
- Bed shear force neglected over the short weir control volume.

## 7. Boundary Conditions

Upstream state $(h_1, Q)$ and downstream state $(h_2, Q)$ connected by the momentum jump condition through the weir structure.

## 8. Applicability and Validity Range

Valid for the control volume immediately around the weir where bed friction is negligible compared to the structure force. Not valid for long reaches where friction dominates.

## 9. Limitations

- Cannot independently specify discharge, head loss, AND structure force — overdetermined system.
- $\beta = 1$ may be invalid in separated flow regions downstream of oblique weirs.
- Does not capture lateral momentum exchange in compound/oblique configurations.

## 10. Published Experimental Evidence

Standard momentum function (Chow, 1959). Yildiz & Uijttewaal (2026) use downstream momentum balance for submerged compound weirs. Wols et al. (2006) use energy + momentum for oblique weirs.

## 11. Connection to This Project

- `hll_flux.m`: Momentum flux $F_2 = Q^2/A + gBy^2/2$.
- `shallow_water.m`: Momentum equation with bed-slope and friction source terms.
- `internal_weir.m`: Weir discharge relation derived from energy (not momentum) — documentation gap flagged.
- `G_IBC_specification.md`: Proposes explicit momentum jump condition $F_{\text{weir}}$.

## 12. MATLAB Implementation

- `05_SaintVenant_Model/hll_flux.m`: $F_2 = Q^2/A + \frac{1}{2}gBy^2$.
- `05_SaintVenant_Model/shallow_water.m`: Momentum update with source terms.
- `06_Weir_Models/solve_internal_weir_steady.m`: Steady-state solution via momentum-energy coupling.

## 13. Verification Requirements

- Hand-check: For $Q = 0.030\text{ m}^3/\text{s}$, $B = 0.50\text{ m}$, $h = 0.25\text{ m}$:
  - $M = 0.030^2/(0.50 \times 0.25) + 0.5 \times 9.81 \times 0.50 \times 0.25^2 = 0.0072 + 0.15328 = 0.16048\text{ m}^4/\text{s}^2$
- Verify momentum jump residual across weir interface in `shallow_water_internal_weir.m`.

## 14. References

- Chow, V.T. (1959). *Open-Channel Hydraulics*. McGraw-Hill.
- Yildiz, B., Uijttewaal, W.S.J. (2026). Flow over submerged sharp-crested compound weirs: A momentum-balance-based approach. *JHE*, 152(6).
- Wols, B., et al. (2006). Rapidly varying flow over oblique weirs. *ICHE*.

## 15. Key Takeaways

- Momentum function: $M = Q^2/A + gBy^2/2$ — central to Saint-Venant equations and weir jump conditions.
- Control-volume balance: $M^+ - M^- = -F_{\text{structure}}/(\rho g)$.
- Cannot independently prescribe discharge, head loss, and structure force — must be derived consistently.
- $\beta = 1.0$ assumption in current implementation.