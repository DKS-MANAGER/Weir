# 03_Continuity_and_Discharge — Continuity Equation and Discharge

## 1. Purpose and Relevance to This Research

The continuity equation expresses conservation of mass and is the first Saint-Venant equation. It relates discharge $Q$, cross-sectional area $A$, and mean velocity $V$. This is fundamental to all weir rating equations and the FVM mass conservation check.

## 2. Physical Background

For incompressible flow in a channel of varying cross-section, the volume of water entering a control volume must equal the volume leaving (plus any change in storage). For steady flow, discharge is constant along the channel.

## 3. Definitions and Notation

| Symbol | Definition | SI Units | MATLAB Variable |
|---|---|---|---|
| $Q$ | Volumetric discharge | $\text{m}^3/\text{s}$ | `Q`, `Q_in` |
| $A$ | Cross-sectional flow area | $\text{m}^2$ | `A` |
| $B$ | Channel width | $\text{m}$ | `B`, `p.B` |
| $h, y$ | Water depth above bed | $\text{m}$ | `y` |
| $V$ | Mean cross-sectional velocity | $\text{m}/\text{s}$ | `V = Q/A` |
| $q$ | Unit discharge ($q = Q/B$) | $\text{m}^2/\text{s}$ | Not explicitly stored |

## 4. Governing Equations

**Continuity for steady flow in a prismatic channel:**
$$Q = A V = B h V$$

**Unit discharge:**
$$q = \frac{Q}{B} = h V$$

**Differential continuity (1D Saint-Venant, conservative form):**
$$\frac{\partial A}{\partial t} + \frac{\partial Q}{\partial x} = q_l$$

where $q_l$ is lateral inflow per unit length ($q_l = 0$ for VAMONOS).

**Integral form over control volume $[x_1, x_2]$:**
$$\frac{d}{dt}\int_{x_1}^{x_2} A \, dx + Q(x_2) - Q(x_1) = \int_{x_1}^{x_2} q_l \, dx$$

For steady flow with no lateral inflow: $Q(x_1) = Q(x_2) = Q = \text{constant}$.

## 5. Derivation

From the Reynolds transport theorem applied to mass conservation in a fixed control volume:

$$\frac{d}{dt}\int_{CV} \rho \, dV + \int_{CS} \rho \mathbf{V} \cdot \mathbf{n} \, dA = 0$$

For incompressible flow ($\rho = \text{constant}$), steady state, and one-dimensional flow:

$$Q_{\text{in}} - Q_{\text{out}} = 0 \implies Q = \text{constant along } x$$

## 6. Assumptions

- Incompressible flow.
- One-dimensional flow (velocity varies only in $x$, averaged over cross-section).
- No lateral inflow/outflow ($q_l = 0$).
- Steady state for rating-equation applications.

## 7. Boundary Conditions

- Inlet: $Q = Q_{\text{in}}$ prescribed.
- Outlet: $Q = Q_{\text{in}}$ (continuity requires equal discharge at steady state).

## 8. Applicability and Validity Range

Valid for all VAMONOS test conditions (steady, incompressible, 1D-averaged). Breaks down in 3D flow separation zones immediately downstream of weir crests where lateral velocity components are significant.

## 9. Limitations

Does not capture lateral flow redistribution across the channel width — relevant for oblique and compound weirs (W1, W2, W5–W9) where flow turns sideways.

## 10. Published Experimental Evidence

Standard open-channel hydraulics (Chow, 1959; Henderson, 1966). VAMONOS discharge measured by electromagnetic flowmeter at inlet (García-Alén et al., 2021).

## 11. Connection to This Project

- $Q = B h V$ used throughout all solvers.
- Mass conservation check: `flux_mass_err = |F(1,end) - F(1,1)| / Q_in < 10^{-3}` in `shallow_water.m`.
- Weir rating equations prescribe $Q$ as a function of upstream head (García-Alén, Wols, etc.).

## 12. MATLAB Implementation

- `parameters.m`: Sets $Q_{\text{in}}$.
- `shallow_water.m`: Tracks `flux_mass_err` and `info.mass_err`.
- `internal_weir.m`: Returns $Q_w$ from the weir rating equation.
- `solve_internal_weir_steady.m`: Solves for steady state matching $Q_{\text{in}}$.

## 13. Verification Requirements

- Hand-check: $Q = 0.030\text{ m}^3/\text{s}$, $B = 0.50\text{ m}$, $h = 0.25\text{ m} \implies V = 0.030 / (0.50 \times 0.25) = 0.24\text{ m}/\text{s}$.
- `analytical_validation()`: Confirms mass conservation to machine precision on still-water tests.

## 14. References

- Chow, V.T. (1959). *Open-Channel Hydraulics*. McGraw-Hill.
- Henderson, F.M. (1966). *Open Channel Flow*. Macmillan.

## 15. Key Takeaways

- $Q = A V = B h V$ for rectangular channels.
- Discharge is constant along the channel at steady state (no lateral inflow).
- Mass conservation is enforced via `flux_mass_err` diagnostic in `shallow_water.m`.
- 1D continuity cannot capture lateral redistribution in oblique/compound weir flow.