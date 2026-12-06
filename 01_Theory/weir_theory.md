# Weir Hydraulics & Dual Model Representations

## 1. Free vs. Submerged Flow
- **Free flow:** Downstream tailwater does not control crest discharge; critical flow ($Fr = 1$) typically develops near the crest for broad-crested weirs.
- **Submerged flow:** Downstream water level influences crest flow and reduces discharge relative to free flow at the same upstream head.

## 2. Representation 1: Explicit Bed Topography
- Weir profile $z_w(x)$ is embedded directly in channel bed elevation $z_b(x) = z_0 + z_w(x)$.
- Flow responds via bed-slope momentum source term $-gA \frac{\partial z_b}{\partial x}$.

## 3. Representation 2: Internal Hydraulic Condition
- **Free-flow broad-crested relation:**
  $$Q = C_d B \sqrt{g} \left(\frac{2H_u}{3}\right)^{3/2}$$
- **Submerged relation:**
  $$Q = Q_{\text{free}}\,\phi(S_r), \quad S_r = \frac{z_D - z_w}{z_U - z_w}$$
  (with consistent crest datum $z_w$ and calibrated/validated transition threshold).
