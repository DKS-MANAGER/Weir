# 01_Free_Flow_Conditions — Free-Flow Weir Hydraulics

## 1. Purpose and Relevance to This Research

Free flow is the regime where downstream tailwater does not affect crest discharge. Campaign 1 (89 tests, all 9 weirs) is entirely free flow. This regime is modeled by the simple branch of García-Alén, Wols, and other published equations.

## 2. Physical Background

In free flow, the nappe springs clear of the crest and falls freely. Atmospheric pressure acts beneath the nappe. Downstream water level is below the crest ($z_D < z_w$), so no back-pressure affects the crest. The flow passes through critical depth near the crest.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $z_D$ | Downstream water-surface elevation | $\text{m}$ |
| $z_w$ | Weir crest elevation | $\text{m}$ |
| $H_d$ | Downstream head above crest ($z_D - z_w$) | $\text{m}$ |
| $r$ | Submergence ratio $(z_D - z_b)/(z_U - z_b)$ | $-$ |

## 4. Governing Equations

**Free-flow criterion:**
$$z_D < z_w \quad \text{or} \quad H_d < 0$$

**García-Alén free-flow branch ($r < 0.67$):**
$$Q = C_d B (z_U - z_w)^{3/2}$$

**Discharge depends only on upstream head:**
$$Q = f(H_u) \quad \text{(independent of } z_D\text{)}$$

## 5. Assumptions

- Nappe is ventilated (atmospheric pressure beneath).
- Downstream water does not submerge the crest.
- Critical flow occurs near crest.
- No downstream back-pressure.

## 6. Boundary Conditions

Upstream: known discharge $Q$ or head $H_u$.
Downstream: supercritical outflow (free nappe).

## 7. Applicability and Validity Range

VAMONOS Campaign 1: 89 free-flow tests across all 9 weirs, $Q = 4\text{–}34\text{ L/s}$.

## 8. Limitations

- Does not apply when downstream water rises above crest.
- Transition to submerged flow is gradual, not sharp (García-Alén uses $r = 0.67$ threshold).

## 9. Connection to This Project

- Campaign 1 (89 tests) = all free flow — primary validation dataset for free-flow models.
- `baseline_garcia_alen_ibc.m`: Free branch $r < 0.67$.
- `internal_weir.m`: Free branch with `tanh` transition at $r = 0.67$.

## 10. References

- García-Alén, G., et al. (2021). *Water*, 13, 2152, Eq. (4).

## 11. Key Takeaways

- Free flow: downstream below crest, discharge controlled by upstream head only.
- Campaign 1 = 89 free-flow tests (all 9 weirs).
- $Q = C_d B H_u^{3/2}$ — simple, well-validated.