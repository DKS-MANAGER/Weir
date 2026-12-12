# 03_Momentum_and_Energy_Auditing — Momentum and Energy Balance Auditing

## 1. Purpose and Relevance to This Research

Momentum and energy balances verify that the solver correctly represents the physics of flow over weirs. The control-volume momentum jump condition across the weir is particularly important for internal boundary formulations.

## 2. Governing Equations

**Section momentum function:**
$$M = \frac{Q^2}{A} + \frac{g B h^2}{2}$$

**Momentum jump across weir:**
$$M^+ - M^- = -\frac{F_{\text{structure}}}{\rho g}$$

**Energy loss across weir:**
$$\Delta E = \left(z_U + \frac{V_U^2}{2g}\right) - \left(z_D + \frac{V_D^2}{2g}\right)$$

**Passive energy loss requirement:**
$$H_u \ge H_d \quad \text{(energy cannot be created by the weir)}$$

## 3. What to Audit

| Quantity | Check | Target |
|---|---|---|
| Momentum jump residual | $M^+ - M^- + F_{\text{structure}}/(\rho g)$ | Near zero |
| Energy loss | $\Delta E \ge 0$ | Non-negative |
| Headwater relation | $z_U \ge z_D$ | Upstream higher than downstream |

## 4. Limitations

- `shallow_water.m` does not explicitly track momentum or energy residuals.
- Momentum jump condition needs explicit derivation for internal weir boundary.
- Energy loss over weir is implicit in $C_d$ — not separately computed.

## 5. Connection to This Project

- `G_IBC_specification.md`: Proposes explicit momentum jump condition.
- `08_Internal_Weir_Boundary_Formulations/01_Internal_Boundary_and_Jump_Conditions.md`: Documents control-volume balance.
- Momentum audit is a planned verification step (not yet implemented).

## 6. Key Takeaways

- Momentum function: $M = Q^2/A + gBh^2/2$.
- Momentum jump: $M^+ - M^- = -F_{\text{structure}}/(\rho g)$.
- Energy loss must be non-negative (passive weir).
- Not yet explicitly audited in current MATLAB code — planned for WP5.