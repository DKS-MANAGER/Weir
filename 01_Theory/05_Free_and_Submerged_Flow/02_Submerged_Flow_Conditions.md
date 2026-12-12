# 02_Submerged_Flow_Conditions — Submerged (Drowned) Weir Flow

## 1. Purpose and Relevance to This Research

Submerged flow occurs when downstream water rises above the weir crest, creating back-pressure that reduces discharge and raises upstream headwater. Campaign 2 (87 tests, W3, W4, W9 only) covers free-to-submerged transitions. Yildiz & Uijttewaal (2026) is the primary published model for submerged compound weirs.

## 2. Physical Background

When downstream depth exceeds crest elevation, the nappe is drowned. Pressure beneath the nappe is supra-atmospheric, reducing the effective head driving flow over the crest. The flow no longer passes through critical depth at the crest in the same way; downstream conditions influence upstream headwater.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $z_D$ | Downstream water-surface elevation | $\text{m}$ |
| $z_w$ | Weir crest elevation | $\text{m}$ |
| $H_d$ | Downstream head above crest ($z_D - z_w$) | $\text{m}$ |
| $S_r$ | Submergence ratio $h_d/h_u$ | $-$ |
| $r$ | Bed-referenced submergence $(z_D - z_b)/(z_U - z_b)$ | $-$ |

## 4. Governing Equations

**Submerged-flow criterion:**
$$z_D > z_w \quad \text{or} \quad H_d > 0$$

**García-Alén submerged branch ($0.67 \le r < 1$):**
$$Q = 2.6\,C_d B (z_D - z_w)(z_U - z_w)^{1/2}$$

**Discharge depends on both upstream and downstream heads:**
$$Q = f(H_u, H_d)$$

## 5. Assumptions

- Downstream water submerges crest.
- Pressure beneath nappe is supra-atmospheric.
- No free nappe (no atmospheric ventilation).
- Both upstream and downstream heads affect discharge.

## 6. Boundary Conditions

Upstream: unknown headwater $z_U$ (solved for given $Q$, $z_D$).
Downstream: known tailwater $z_D$.

## 7. Applicability and Validity Range

VAMONOS Campaign 2: 87 free-to-submerged tests on W3, W4, W9 only ($Q = 10, 20, 30\text{ L/s}$).
García-Alén: $0.67 \le r < 1.0$.
Yildiz 2026: submerged compound weirs (54 tests).

## 8. Limitations

- García-Alén $C_d$ calibrated on free-flow tests — submerged validity uncertain (authors acknowledge this limitation).
- Transition threshold $r = 0.67$ is empirical.
- Does not capture the gradual nature of submergence effects.

## 9. Connection to This Project

- Campaign 2 = 87 submerged tests on W3, W4, W9 — limited submerged validation dataset.
- `internal_weir.m`: Submerged branch with `tanh` blend at $r = 0.67$.
- `baseline_garcia_alen_ibc.m`: Sharp piecewise submerged branch.
- Yildiz 2026: Only applies to compound weirs (W1, W2) — N/A for W3, W4, W9.

## 10. References

- García-Alén, G., et al. (2021). *Water*, 13, 2152, Eq. (5).
- Yildiz, B., Uijttewaal, W.S.J. (2026). *JHE*, 152(6).

## 11. Key Takeaways

- Submerged flow: downstream above crest, both $H_u$ and $H_d$ affect discharge.
- Campaign 2 limited to W3, W4, W9 — cannot validate submerged models on all 9 weirs.
- García-Alén submerged branch is empirical; $C_d$ calibrated on free flow.