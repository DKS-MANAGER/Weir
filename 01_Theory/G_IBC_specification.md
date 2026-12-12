# Mathematical Specification: Geometry-Aware Internal Boundary Closure (G-IBC)

**Target Research Question:** Can a physically derived, conservation-consistent 1D internal boundary formulation reproduce the hydraulic response of skewed, compound, and sloped weir geometries across free-flow and submerged VAMONOS conditions, while retaining transferability to unseen geometries?

---

## 1. Non-Circular Predictor Vector
To avoid circularity (where $S_r = h_d / h_u$ contains the unknown upstream headwater $h_u$), the G-IBC is formulated strictly in terms of independently specified hydraulic and geometric variables:
$$X = \left(Q,\; B,\; P,\; \theta,\; G_c,\; S_c,\; \frac{h_z}{y_k}\right)$$
where:
- $Q$: prescribed inlet discharge ($\text{m}^3/\text{s}$)
- $B$: channel width ($\text{m}$)
- $P$: weir crest height ($\text{m}$)
- $\theta$: planform skew angle ($\text{rad}$)
- $G_c$: crest-type / planform descriptor (e.g., thin-plate, sloped, compound, duckbill)
- $S_c$: longitudinal crest/ramp slope descriptor
- $h_z / y_k$: downstream submergence depth relative to critical depth at the crest ($y_k = (Q^2 / (gB^2))^{1/3}$)

Given $(Q, h_z)$ and geometry, the upstream head $h_u$ is solved implicitly from the G-IBC discharge relation.

---

## 2. Transverse Crest Integration
For a weir whose crest elevation or planform position varies across the width $y \in [0, B]$, total discharge is formulated by integrating local unit discharge $q_w$ across the transverse span:
$$Q = \int_0^B q_w\big(H_u(y),\; H_d(y),\; G(y)\big)\,dy$$
where $G(y)$ is the local crest geometry (height $P(y)$, local skew/orientation $\theta(y)$, and ramp slope $S_c(y)$).

---

## 3. Mass and Momentum Jump Conditions
At the internal weir interface $i + 1/2$ between upstream cell $L$ and downstream cell $R$:
1. **Mass Conservation:**
   $$F_{1, i+1/2} = Q_{\text{G-IBC}}(z_U, z_D, X)$$
   with global conservation residual $R_m = |F_{\text{out}} - F_{\text{in}}| / Q_{\text{in}} < 10^{-3}$.
2. **Momentum Jump:**
   $$F_{2, i+1/2}^R - F_{2, i+1/2}^L = -F_{\text{weir}}$$
   where $F_{\text{weir}}$ is the net streamwise hydrodynamic force exerted by the weir structure on the fluid, ensuring momentum balance rather than arbitrary independent left/right flux assignment.

---

## 4. Limiting Cases
1. **Rectangular Perpendicular Limit ($\theta \to 0$, uniform $G(y) = P$):** Recovers the classical rectangular-weir free-flow and submerged-flow relations.
2. **Zero-Height Limit ($P \to 0$):** Recovers continuous open-channel flow ($z_U \to z_D$, $F_{\text{weir}} \to 0$).
3. **Submergence Limit ($h_z / y_k \gg 1$):** Smoothly transitions to drowned-flow head-loss behaviour without unphysical discontinuities.
