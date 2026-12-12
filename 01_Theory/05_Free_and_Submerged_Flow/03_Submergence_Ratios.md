# 03_Submergence_Ratios — Submergence Ratio Definitions

## 1. Purpose and Relevance to This Research

Multiple submergence ratio definitions exist in the literature, with different datums and reference depths. Using the wrong ratio or mixing definitions causes errors in model comparison. This document clarifies each definition and its applicability.

## 2. Physical Background

Submergence quantifies how much downstream water covers the weir crest. Different definitions use different reference depths (crest, bed, critical depth), leading to different numerical values for the same physical condition.

## 3. Definitions and Notation

| Symbol | Definition | Formula | Source | Datum |
|---|---|---|---|---|
| $r$ | Bed-referenced submergence | $(z_D - z_b)/(z_U - z_b)$ | García-Alén 2021 | Bed ($z_b = 0$) |
| $S_r$ | Depth ratio | $h_d/h_u$ | Classical literature | Crest ($z_w$) |
| $S^*$ | Critical-depth submergence | $h_z/y_c$ | Skokan 2026 | Critical depth |
| $H_d/H_u$ | Head ratio | $(z_D - z_w)/(z_U - z_w)$ | Classical | Crest |

## 4. Governing Equations

**García-Alén bed-referenced ratio:**
$$r = \frac{z_D - z_b}{z_U - z_b}$$

**Classical crest-referenced ratio:**
$$S_r = \frac{z_D - z_w}{z_U - z_w} = \frac{H_d}{H_u}$$

**Skokan critical-depth ratio:**
$$S^* = \frac{h_z}{y_c}$$

where $h_z$ is downstream submergence depth relative to a defined datum and $y_c$ is critical depth at the crest.

## 5. Relationships Between Definitions

With $z_b = 0$, $z_w = P$:

$$r = \frac{z_D}{z_U}, \quad S_r = \frac{z_D - P}{z_U - P}$$

These are **not equivalent**:
- If $z_U = 0.293$, $z_D = 0.153$, $P = 0.200$:
  - $r = 0.153/0.293 = 0.522$
  - $S_r = (0.153 - 0.200)/(0.293 - 0.200) = -0.484/0.093 = -5.2$ (nonsensical — downstream below crest, free flow)

The classical $S_r$ is only defined when $z_D > z_w$ (submerged).

## 6. Datum Sensitivity

**Critical warning:** $S_r = h_d/h_u$ is datum-dependent if depths are measured from different references. If $z$ is measured from sea level (e.g., 100 m datum), $h_u \approx 100.293$, $h_d \approx 100.153$, giving $S_r \approx 0.999$ — masking the true submergence state.

**Datum-invariant approach:** Use bed-referenced elevations ($z_b = 0$) consistently, or use depths above crest ($H_u = z_U - z_w$, $H_d = z_D - z_w$).

## 7. Applicability and Validity Range

| Ratio | Best For | Limitation |
|---|---|---|
| $r$ (bed-ref) | García-Alén IBC | Requires $z_b, z_U, z_D$ known |
| $S_r$ (crest-ref) | Classical weir literature | Only defined for submerged flow |
| $S^*$ (critical-ref) | Skokan 2026 SWE limits | Requires $y_c$ computation |

## 8. Connection to This Project

- `internal_weir.m`: Uses $r = (z_D - z_b)/(z_U - z_b)$.
- `baseline_garcia_alen_ibc.m`: Same $r$ definition.
- `baseline_matrix.csv`: Maps submergence treatment per model.
- **Trap:** Never mix $r$ and $S_r$ in the same comparison.

## 9. References

- García-Alén, G., et al. (2021). *Water*, 13, 2152, Eq. (4)–(5).
- Skokan, et al. (2026). *Water*.

## 10. Key Takeaways

- $r$ (bed-ref) and $S_r$ (crest-ref) are different — never interchange.
- $S_r$ is undefined for free flow ($z_D < z_w$ gives negative numerator).
- Use bed-referenced $z$ with $z_b = 0$ consistently throughout VAMONOS analysis.