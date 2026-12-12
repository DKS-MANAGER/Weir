# 07_Free_to_Submerged_Transition — Free to Submerged Flow Transition

## 1. Purpose and Relevance to This Research

The transition from free to submerged flow is gradual, not abrupt. García-Alén uses a sharp threshold ($r = 0.67$) with optional `tanh` smoothing. This transition regime is where models are most likely to fail — critical for Campaign 2 validation.

## 2. Physical Background

As downstream water rises toward the crest, the nappe gradually loses its free-surface boundary condition. Pressure beneath the nappe increases from atmospheric to supra-atmospheric. The discharge coefficient effectively decreases. There is no sharp physical transition — it is a continuous process.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $r$ | Bed-referenced submergence ratio | $-$ |
| $r_{\text{trans}}$ | Transition threshold | $-$ |
| $w$ | Tanh blend width | $-$ |

## 4. Governing Equations

**García-Alén sharp transition:**
$$Q = \begin{cases} Q_{\text{free}}, & r < 0.67 \\ Q_{\text{sub}}, & r \ge 0.67 \end{cases}$$

**García-Alén with tanh smoothing (`internal_weir.m`):**
$$w = 0.5 \left(1 + \tanh\frac{r - 0.67}{0.02}\right)$$
$$Q = (1 - w) Q_{\text{free}} + w Q_{\text{sub}}$$

**Proposed G-IBC (`G_IBC_specification.md`):**
Unified width-integrated submergence $\phi(S_r)$ — no sharp transition.

## 5. Limitations of Sharp Transition

- Creates discontinuity in $dQ/dr$ at $r = 0.67$.
- Can cause numerical limit-cycle oscillation in steady-state solvers.
- Physically unrealistic — transition is gradual.

## 6. Connection to This Project

- `internal_weir.m`: `tanh` blend with $w = 0.02$ width — prevents oscillation.
- `baseline_garcia_alen_ibc.m`: Sharp piecewise (no smoothing).
- `tanh_sensitivity.m` (in `08_Research/`): Tests sensitivity to blend parameter.

## 7. Key Takeaways

- Free-to-submerged transition is gradual, not sharp.
- $r = 0.67$ threshold is empirical (García-Alén).
- `tanh` smoothing prevents numerical oscillation but adds an empirical parameter.
- G-IBC proposes unified submergence function $\phi(S_r)$ to avoid sharp transition.