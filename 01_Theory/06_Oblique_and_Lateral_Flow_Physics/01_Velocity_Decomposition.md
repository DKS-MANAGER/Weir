# 01_Velocity_Decomposition — Oblique Weir Velocity Decomposition (Wols et al., 2006)

## 1. Purpose and Relevance to This Research

Wols et al. (2006) decomposed approach velocity into crest-normal and crest-tangential components for oblique weirs. This is the foundation of oblique weir modeling and directly applies to VAMONOS W5–W7 (diagonal plates). It also rules out claiming this decomposition as novel.

## 2. Physical Background

When flow approaches an oblique weir at angle $\theta$ relative to the channel normal:
- The component normal to the crest ($V_n = V \cos\theta$) flows over the weir.
- The component tangential to the crest ($V_t = V \sin\theta$) slides along the crest and does not contribute to discharge over the crest.
- The actual crest length is $L_c = B/\cos\theta > B$.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $\theta$ | Oblique angle relative to channel normal | rad or deg |
| $V$ | Mean approach velocity | $\text{m}/\text{s}$ |
| $V_n$ | Crest-normal velocity component | $\text{m}/\text{s}$ |
| $V_t$ | Crest-tangential velocity component | $\text{m}/\text{s}$ |
| $L_c$ | Actual crest length | $\text{m}$ |
| $B$ | Channel width | $\text{m}$ |

## 4. Governing Equations

**Velocity decomposition:**
$$V_n = V \cos\theta, \quad V_t = V \sin\theta$$

**Actual crest length:**
$$L_c = \frac{B}{\cos\theta}$$

**Angle convention warning:** If $\theta$ is defined relative to the channel axis (rather than normal), then $L_c = B/\sin\theta$ and $V_n = V \sin\theta$. Always verify the convention.

**Wols discharge (free flow):**
$$Q = C_d L_c H_u^{3/2} = C_d \frac{B}{\cos\theta} H_u^{3/2}$$

## 5. Derivation

Approach velocity $V = Q/(B h_u)$. Decompose into directions normal and tangential to the crest:

$$\mathbf{V} = V_n \mathbf{n} + V_t \mathbf{t}$$

where $\mathbf{n}$ is normal to the crest and $\mathbf{t}$ is tangential. For a weir at angle $\theta$ to the normal:

$$V_n = V \cos\theta, \quad V_t = V \sin\theta$$

Only $V_n$ contributes to flow crossing the crest. The effective discharge is based on $V_n$ acting over the longer crest length $L_c = B/\cos\theta$.

## 6. Assumptions

- Tangential velocity $V_t$ is unchanged as water crosses the weir.
- Normal velocity $V_n$ determines crest discharge.
- No energy loss due to flow turning.
- Straight oblique weir (constant angle along crest).

## 7. Applicability and Validity Range

Straight oblique sharp-crested weirs (W5–W7). Not valid for:
- Compound weirs (W1, W2).
- Curved planforms (duckbill W1).
- Sloped crests (W4, W8, W9).
- Submerged flow (Wols downstream momentum treatment is separate).

## 8. Limitations

- Does not account for secondary currents and lateral flow redistribution.
- Does not model nappe collision at sidewalls.
- $C_d$ still needs empirical calibration.
- Angle convention ambiguity across literature.

## 9. Connection to This Project

- `wols_oblique_model.m`: Implements $V_n = V\cos\theta$, $V_t = V\sin\theta$, $L_c = B/\cos\theta$.
- `baseline_matrix.csv`: Maps Wols to W5, W6, W7 only.
- VAMONOS W5 (30°), W6 (45°), W7 (60°) — all straight oblique plates.

## 10. References

- Wols, B., et al. (2006). Rapidly varying flow over oblique weirs. *ICHE*.
- Kabiri-Samani et al. (2010). *JHR*.
- Borghei et al. (2003). *WAME*.

## 11. Key Takeaways

- $V_n = V\cos\theta$ goes over crest; $V_t = V\sin\theta$ slides along.
- $L_c = B/\cos\theta > B$ — actual crest longer than channel width.
- Applies only to W5–W7 (straight oblique plates).
- Cannot claim novelty — Wols 2006 already published this.