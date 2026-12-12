# 01_Fluid_Properties — Water Properties in Open-Channel Flow

## 1. Purpose and Relevance to This Research

Establishes the physical properties of water used throughout all VAMONOS weir hydraulics calculations. These properties enter the Froude number, critical depth, Manning friction, and Saint-Venant flux formulations.

## 2. Physical Background

Water is modeled as an incompressible Newtonian fluid at standard temperature. Density and dynamic viscosity are treated as constants within the experimental temperature range of the VAMONOS flume.

## 3. Definitions and Notation

| Symbol | Definition | SI Units | Value Used |
|---|---|---|---|
| $\rho$ | Mass density of water | $\text{kg}/\text{m}^3$ | $1000$ |
| $\nu$ | Kinematic viscosity of water | $\text{m}^2/\text{s}$ | $\approx 1.0 \times 10^{-6}$ |
| $\mu$ | Dynamic viscosity ($\mu = \rho \nu$) | $\text{Pa}\cdot\text{s}$ | $\approx 1.0 \times 10^{-3}$ |
| $g$ | Gravitational acceleration | $\text{m}/\text{s}^2$ | $9.81$ |
| $\sigma$ | Surface tension of water | $\text{N}/\text{m}$ | $\approx 0.072$ |

## 4. Governing Equations

**Density:**
$$\rho = \frac{m}{V}$$

**Kinematic viscosity:**
$$\nu = \frac{\mu}{\rho}$$

**Reynolds number** (for open-channel flow, characteristic length = hydraulic depth $D = A/T$):
$$Re = \frac{V D}{\nu} = \frac{V h}{\nu} \quad (\text{rectangular channel})$$

**Weber number** (surface tension effects, typically negligible at VAMONOS scale):
$$We = \frac{\rho V^2 L}{\sigma}$$

## 5. Derivation

The Reynolds number arises from the ratio of inertial to viscous forces in the Navier–Stokes equations. For open-channel flow at VAMONOS scales ($V \sim 0.1\text{–}0.7\text{ m/s}$, $h \sim 0.1\text{–}0.3\text{ m}$):

$$Re \sim \frac{0.3 \times 0.2}{10^{-6}} \sim 6 \times 10^4$$

which is well into the turbulent regime ($Re > 2000$). Viscous effects are confined to boundary layers near the bed and walls; the bulk flow is modeled as inviscid with Manning's friction representing boundary resistance.

## 6. Assumptions

- Water is incompressible ($\rho = \text{constant}$).
- Water is Newtonian (linear viscous stress–strain relationship).
- Temperature effects on $\rho$ and $\nu$ are negligible over the experimental range.
- Air entrainment and cavitation are not modeled.

## 7. Boundary Conditions

Not applicable at the fluid-property level.

## 8. Applicability and Validity Range

Valid for freshwater at $5\text{–}30^\circ\text{C}$. VAMONOS experiments used room-temperature water; $\rho = 1000\text{ kg}/\text{m}^3$, $\nu = 10^{-6}\text{ m}^2/\text{s}$ are standard approximations.

## 9. Limitations

Does not account for temperature stratification, dissolved solids, or air-water mixture effects at the weir nappe.

## 10. Published Experimental Evidence

Standard fluid properties from White (2011), *Fluid Mechanics*, and Cengel & Cimbala (2014), *Fluid Mechanics: Fundamentals and Applications*.

## 11. Connection to This Project

- $g = 9.81\text{ m}/\text{s}^2$ used in `specific_energy.m`, `critical_depth.m`, `hll_flux.m`, `shallow_water.m`.
- $\nu$ not explicitly used in any current MATLAB solver (1D hydrostatic SWE are turbulence-averaged).

## 12. MATLAB Implementation

No dedicated `.m` file. Properties are hardcoded as constants in:
- `03_Basic_Hydraulics/critical_depth.m` ($g$)
- `03_Basic_Hydraulics/specific_energy.m` ($g$)
- `04_GVF_Model/standard_step.m` ($g$)
- `05_SaintVenant_Model/hll_flux.m` ($g$)
- `05_SaintVenant_Model/shallow_water.m` ($g$)

## 13. Verification Requirements

- Confirm $g = 9.81\text{ m}/\text{s}^2$ is consistent across all `.m` files.
- Hand-check: $y_c = (Q^2/(gB^2))^{1/3}$ with $Q = 0.030\text{ m}^3/\text{s}$, $B = 0.50\text{ m}$, $g = 9.81\text{ m}/\text{s}^2$ gives $y_c = 0.071594\text{ m}$ (verified in `analytical_validation()`).

## 14. References

- White, F.M. (2011). *Fluid Mechanics*, 7th ed. McGraw-Hill.
- Cengel, Y.A., Cimbala, J.M. (2014). *Fluid Mechanics: Fundamentals and Applications*, 3rd ed. McGraw-Hill.

## 15. Key Takeaways

- Water density $\rho = 1000\text{ kg}/\text{m}^3$ and kinematic viscosity $\nu \approx 10^{-6}\text{ m}^2/\text{s}$.
- VAMONOS flow is turbulent ($Re \sim 10^4\text{–}10^5$); viscous effects are boundary-layer confined.
- Gravity $g = 9.81\text{ m}/\text{s}^2$ is used consistently across all solvers.