# 06_Upstream_Guidance_and_Flow_Contraction — Upstream Flow Guidance

## 1. Purpose and Relevance to This Research

Upstream guidance walls, approach channel geometry, and flow conditioning affect the velocity distribution at the weir. VAMONOS uses honeycomb methacrylate mesh and vanes at the flume entrance to condition flow. This affects the uniformity of approach velocity assumed in 1D models.

## 2. Physical Background

Flow approaching a weir should have uniform velocity distribution across the width for 1D assumptions to hold. Oblique weirs, compound weirs, and approach flow disturbances create nonuniform approach conditions.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $\alpha$ | Energy correction coefficient | $-$ |
| $\beta$ | Momentum correction coefficient | $-$ |
| $V(y)$ | Velocity distribution across width | $\text{m}/\text{s}$ |

## 4. Governing Equations

**Energy correction coefficient:**
$$\alpha = \frac{1}{A V^3}\int_A u^3\,dA$$

**Momentum correction coefficient:**
$$\beta = \frac{1}{A V^2}\int_A u^2\,dA$$

For uniform velocity: $\alpha = \beta = 1.0$. For nonuniform: $\alpha > 1$, $\beta > 1$.

## 5. VAMONOS Flow Conditioning

- Honeycomb methacrylate mesh at flume entrance.
- Vanes for flow conditioning.
- Electromagnetic flowmeter at inlet measures total $Q$.
- Analog limnimeter measures centerline water depth (Campaigns 1–2).
- Automatic positioner measures 2D grid (Campaign 3).

## 6. Limitations

- Current MATLAB solvers assume $\alpha = \beta = 1.0$ (uniform velocity).
- Oblique and compound weirs create nonuniform approach flow — $\alpha, \beta > 1$.
- No velocity profile measurements in VAMONOS to quantify $\alpha, \beta$.

## 7. Connection to This Project

- `specific_energy.m`: Uses $\alpha = 1.0$ default.
- `standard_step.m`: Uses $\alpha = 1.0$ default.
- `I_perp = \sigma_\eta/\bar{h}` measures surface nonuniformity post-hoc (not used as model input).

## 8. Key Takeaways

- $\alpha, \beta$ correct for nonuniform velocity distribution.
- Current solvers assume $\alpha = \beta = 1.0$ — may be invalid for oblique/compound weirs.
- VAMONOS flow conditioning minimizes but does not eliminate nonuniformity.
- $I_\perp$ used post-hoc to explain errors — never as model input (Trap 2).