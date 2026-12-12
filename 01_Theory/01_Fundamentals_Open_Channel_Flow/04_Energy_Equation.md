# 04_Energy_Equation — Energy Equation and Specific Energy

## 1. Purpose and Relevance to This Research

The energy equation defines specific energy $E = h + \alpha V^2/(2g)$, which is the foundation of the Standard Step Method (`standard_step.m`) and critical-depth analysis over weirs. It quantifies the trade-off between depth energy and velocity energy as water accelerates over a weir crest.

## 2. Physical Background

Bernoulli's equation applied between two sections in open-channel flow, with pressure head approximated by depth (hydrostatic assumption), velocity head by $\alpha V^2/(2g)$, and elevation head by bed elevation $z_b$:

$$z_b + h + \alpha\frac{V^2}{2g} = \text{constant} + \text{losses}$$

## 3. Definitions and Notation

| Symbol | Definition | SI Units | MATLAB Variable |
|---|---|---|---|
| $E$ | Specific energy above bed | $\text{m}$ | `E` |
| $h, y$ | Water depth | $\text{m}$ | `y` |
| $\alpha$ | Energy correction coefficient | $-$ | `alpha` (1.0) |
| $V$ | Mean velocity | $\text{m}/\text{s}$ | `V = Q/A` |
| $g$ | Gravitational acceleration | $\text{m}/\text{s}^2$ | `g` |
| $z_b$ | Bed elevation | $\text{m}$ | `zb` |
| $\eta$ | Water-surface elevation | $\text{m}$ | `zU`, `zD` |

## 4. Governing Equations

**Specific energy (relative to local bed):**
$$E = h + \alpha\frac{V^2}{2g} = h + \alpha\frac{Q^2}{2g B^2 h^2}$$

**Total energy head (relative to datum):**
$$H = z_b + h + \alpha\frac{V^2}{2g} = \eta + \alpha\frac{Q^2}{2g B^2 h^2}$$

**Energy equation between sections 1 and 2:**
$$z_{b1} + h_1 + \alpha\frac{V_1^2}{2g} = z_{b2} + h_2 + \alpha\frac{V_2^2}{2g} + h_L$$

where $h_L$ is head loss (friction + form loss).

**Standard Step energy balance:**
$$z_{b1} + h_1 + \alpha\frac{Q^2}{2gA_1^2} = z_{b2} + h_2 + \alpha\frac{Q^2}{2gA_2^2} + \frac{S_{f1} + S_{f2}}{2}\Delta x$$

## 5. Derivation

From Bernoulli's equation between two points on a streamline:

$$\frac{p_1}{\rho g} + \frac{V_1^2}{2g} + z_1 = \frac{p_2}{\rho g} + \frac{V_2^2}{2g} + z_2 + h_L$$

With hydrostatic pressure $p/\rho g = h$ (depth above local bed) and elevation $z = z_b$:

$$h_1 + \frac{V_1^2}{2g} + z_{b1} = h_2 + \frac{V_2^2}{2g} + z_{b2} + h_L$$

The energy correction coefficient $\alpha$ accounts for non-uniform velocity distribution:

$$\alpha = \frac{1}{A V^3}\int_A u^3 \, dA$$

For uniform velocity ($\alpha = 1$), this reduces to the standard form used in `standard_step.m`.

## 6. Assumptions

- Hydrostatic pressure distribution.
- Steady flow.
- $\alpha = 1.0$ (uniform velocity distribution) in current MATLAB implementation.
- Head loss $h_L$ approximated by average friction slope over the reach.

## 7. Boundary Conditions

Specified at one end of the reach (known depth $y_{bc}$), marched in the appropriate direction based on Froude regime.

## 8. Applicability and Validity Range

Valid for gradually varied flow where streamlines are nearly parallel and curvature effects are small. Not valid rapidly near weir crests where vertical acceleration is significant.

## 9. Limitations

- Cannot automatically cross $Fr = 1$ (critical depth) — requires splitting the reach at the control section.
- Does not model energy loss through the weir structure itself (handled separately by internal weir boundary).
- $\alpha = 1$ assumption may be invalid in 3D flow separation zones.

## 10. Published Experimental Evidence

Standard open-channel hydraulics (Chow, 1959). VAMONOS Campaign 3 surface maps provide spatial energy distribution data (18 maps at ~30 L/s).

## 11. Connection to This Project

- `specific_energy.m`: Computes $E = h + \alpha V^2/(2g)$ and $Fr = V/\sqrt{gy}$.
- `standard_step.m`: Implements the Standard Step energy balance for steady GVF.
- `shallow_water.m`: Energy is not directly tracked; momentum flux includes pressure term.

## 12. MATLAB Implementation

- `03_Basic_Hydraulics/specific_energy.m`: $E$ and $Fr$ computation.
- `04_GVF_Model/standard_step.m`: Standard Step marching algorithm.

## 13. Verification Requirements

- Hand-check: $Q = 0.030\text{ m}^3/\text{s}$, $B = 0.50\text{ m}$, $h = 0.25\text{ m}$:
  - $A = 0.125\text{ m}^2$, $V = 0.24\text{ m}/\text{s}$
  - $E = 0.25 + 0.24^2/(2 \times 9.81) = 0.25 + 0.00293 = 0.25293\text{ m}$
- `analytical_validation()`: Confirms $y_c = 0.071594\text{ m}$, $Fr_c = 1.0$, $E_c = 1.5 y_c = 0.107391\text{ m}$.

## 14. References

- Chow, V.T. (1959). *Open-Channel Hydraulics*. McGraw-Hill.
- Henderson, F.M. (1966). *Open Channel Flow*. Macmillan.

## 15. Key Takeaways

- Specific energy: $E = h + \alpha V^2/(2g)$ — depth energy plus velocity energy.
- At critical depth: $E_c = 1.5 y_c$ and $Fr = 1$.
- Standard Step marches energy balance step-by-step — cannot cross $Fr = 1$ automatically.
- Energy loss over the weir is modeled separately via the internal boundary condition.