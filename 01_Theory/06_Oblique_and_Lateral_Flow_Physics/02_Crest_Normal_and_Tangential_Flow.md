# 02_Crest_Normal_and_Tangential_Flow — Crest-Normal vs. Tangential Flow Physics

## 1. Purpose and Relevance to This Research

Explains the physical meaning of crest-normal and crest-tangential flow components, their roles in discharge and momentum, and why tangential flow does not contribute to weir discharge in the simple Wols model.

## 2. Physical Background

Water approaching an oblique weir has velocity vector $\mathbf{V}$. The component normal to the crest drives flow over the weir (converting depth energy to velocity energy). The tangential component flows parallel to the crest and does not cross it — it continues downstream along the weir face.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $\mathbf{n}$ | Unit vector normal to crest | $-$ |
| $\mathbf{t}$ | Unit vector tangent to crest | $-$ |
| $V_n$ | Velocity component normal to crest | $\text{m}/\text{s}$ |
| $V_t$ | Velocity component tangent to crest | $\text{m}/\text{s}$ |
| $\theta$ | Angle between $\mathbf{V}$ and $\mathbf{n}$ | rad or deg |

## 4. Governing Equations

**Vector decomposition:**
$$\mathbf{V} = V_n \mathbf{n} + V_t \mathbf{t}$$

**Magnitude:**
$$V = \sqrt{V_n^2 + V_t^2}$$

**Normal component (discharge-producing):**
$$V_n = V \cos\theta$$

**Tangential component (non-discharge-producing):**
$$V_t = V \sin\theta$$

**Momentum flux normal to crest:**
$$M_n = \rho Q V_n = \rho Q V \cos\theta$$

**Momentum flux tangential to crest:**
$$M_t = \rho Q V_t = \rho Q V \sin\theta$$

## 5. Physical Interpretation

- $V_n$ determines how much water crosses the crest per unit crest length.
- $V_t$ creates a downstream-velocity component along the weir face, potentially causing lateral flow redistribution.
- For $\theta = 0^\circ$ (perpendicular): $V_n = V$, $V_t = 0$ — all flow crosses crest.
- For $\theta = 90^\circ$ (parallel): $V_n = 0$, $V_t = V$ — no flow crosses crest (weir parallel to flow).

## 6. Limitations

- Assumes velocity is uniform across the approach section.
- Does not account for secondary currents induced by obliquity.
- Does not model the deflection of flow as it approaches the oblique crest.

## 7. Connection to This Project

- `wols_oblique_model.m`: Implements the decomposition.
- Model B (proposed): Builds on this decomposition with explicit normal/tangential momentum balance.
- VAMONOS W5–W7: Straight oblique plates where this decomposition is directly applicable.

## 8. Key Takeaways

- Only $V_n$ crosses the weir crest — $V_t$ flows along it.
- Normal momentum flux drives crest discharge.
- Tangential flow can cause lateral redistribution — not modeled in simple 1D.