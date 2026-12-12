# 05_Horizontal_Contraction — Horizontal Flow Contraction at Weirs

## 1. Purpose and Relevance to This Research

Horizontal contraction occurs when flow is forced through a narrower effective width than the channel (end contractions, oblique weirs, compound weirs with buttresses). This affects the discharge coefficient and is addressed by Kindsvater-Carter and Yildiz 2025.

## 2. Physical Background

As flow approaches a weir that does not span the full width, or approaches at an angle, streamlines converge toward the weir. This horizontal convergence creates additional velocity components and energy losses not captured by simple 1D equations.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $b$ | Weir notch width | $\text{m}$ |
| $B$ | Approach channel width | $\text{m}$ |
| $b/B$ | Contraction ratio | $-$ |
| $K_b$ | End contraction coefficient | $\text{m}$ |

## 4. Governing Equations

**Kindsvater-Carter effective width:**
$$b_e = b + K_b$$

where $K_b$ ranges from $+4.3\text{ mm}$ to $-1\text{ mm}$ depending on end contraction.

**Kindsvater-Carter discharge coefficient:**
$$C_d = 0.602 + 0.075\frac{h_0}{P}$$

(with coefficients adjusted for $b/B$ ratio).

**Yildiz 2025 horizontal contraction:**
Related to flow-rate variance across notches — contraction causes nonuniform flow distribution.

## 5. Limitations

- End contraction coefficients are empirical.
- Does not apply to full-width weirs (VAMONOS all weirs span full $B = 0.50\text{ m}$).
- Oblique weirs have effective contraction due to angle — different mechanism from end contraction.

## 6. Connection to This Project

- VAMONOS weirs span full channel width ($b = B$) — no end contraction.
- Oblique weirs (W5–W9) have planform contraction — flow approaches at angle.
- Kindsvater-Carter not directly applicable (no end contraction in VAMONOS).

## 7. Key Takeaways

- Horizontal contraction: flow converges toward narrower effective width.
- Kindsvater-Carter: $b_e = b + K_b$, $C_d = f(h_0/P, b/B)$.
- VAMONOS weirs span full width — end contraction not applicable.
- Oblique planform contraction is a different mechanism (addressed by Wols decomposition).