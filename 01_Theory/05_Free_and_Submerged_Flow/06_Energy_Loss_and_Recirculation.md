# 06_Energy_Loss_and_Recirculation — Submerged Flow Energy Loss

## 1. Purpose and Relevance to This Research

Submerged flow creates energy losses through flow separation, recirculation, and mixing downstream of the weir. These losses are not captured by simple discharge equations and are a potential source of systematic error in 1D models.

## 2. Physical Background

When a weir is submerged, the nappe does not fall freely. Instead, a jet issues over the crest into the downstream water, creating:
- A shear layer between jet and recirculating fluid.
- A recirculation zone downstream of the crest.
- Mixing and expansion losses as the jet decelerates.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $\Delta E$ | Energy loss across weir | $\text{m}$ |
| $H_L$ | Head loss | $\text{m}$ |
| $F_{\text{structure}}$ | Force exerted by weir on fluid | $\text{N}$ |

## 4. Governing Equations

**Energy loss across weir:**
$$\Delta E = \left(z_U + \frac{V_U^2}{2g}\right) - \left(z_D + \frac{V_D^2}{2g}\right)$$

**Momentum-based energy loss:**
$$\frac{F_{\text{structure}}}{\rho g} = M^- - M^+ + \text{pressure terms}$$

**Borda-Carnot loss (for sudden expansion, where applicable):**
$$H_L = \frac{(V_1 - V_2)^2}{2g}$$

## 5. Physical Mechanisms

| Mechanism | Description | Energy Effect |
|---|---|---|
| Flow separation | Flow detaches from crest downstream edge | Pressure drag |
| Recirculation | Eddy forms downstream of weir | Turbulent dissipation |
| Jet mixing | High-velocity jet mixes with slower downstream flow | Shear dissipation |
| Expansion | Flow decelerates downstream | Pressure recovery (partial) |

## 6. Limitations

- No velocity or pressure measurements in VAMONOS Campaign 2 to quantify energy loss.
- 1D models cannot resolve 3D recirculation zones.
- Energy loss is implicitly included in $C_d$ but not separately modeled.

## 7. Connection to This Project

- Momentum balance in `internal_weir.m` documentation ($M^+ - M^- = -F_{\text{structure}}/(\rho g)$).
- Yildiz 2026 submerged momentum balance accounts for resistance through correction $\psi$.
- Felder & Chanson (2012) measured non-hydrostatic pressure over broad-crested weirs.

## 8. Key Takeaways

- Submerged flow: energy loss through separation, recirculation, mixing.
- Not separately modeled in 1D — captured implicitly in $C_d$ or correction factors.
- No VAMONOS velocity/pressure data to validate loss models.