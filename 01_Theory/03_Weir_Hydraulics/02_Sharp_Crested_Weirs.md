# 02_Sharp_Crested_Weirs — Sharp-Crested Weir Discharge Laws

## 1. Purpose and Relevance to This Research

Sharp-crested weirs (W3, W5–W7) have a thin crest edge where the nappe springs clear of the crest. The classical discharge equation is $Q = C_d B H_u^{3/2}$. This is the baseline for the García-Alén IBC and the starting point for oblique corrections.

## 2. Physical Background

For a sharp-crested rectangular weir, flow contracts as it approaches the crest (end contraction + surface contraction). The nappe springs from the crest edge and falls freely if downstream water is low enough. Critical flow occurs near the crest.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $H_u$ | Upstream head above crest | $\text{m}$ |
| $H_d$ | Downstream head above crest | $\text{m}$ |
| $P$ | Weir height above bed | $\text{m}$ |
| $z_w$ | Crest elevation above datum | $\text{m}$ |
| $C_d$ | Discharge coefficient (dimensional in García-Alén) | $\text{m}^{1/2}/\text{s}$ |
| $B$ | Weir length (channel width) | $\text{m}$ |
| $z_U, z_D$ | Upstream/downstream water-surface elevation | $\text{m}$ |

## 4. Governing Equations

**Francis / rectangular sharp-crested free-flow equation:**
$$Q = C_d B H_u^{3/2} = C_d B (z_U - z_w)^{3/2}$$

**V-notch (triangular) sharp-crested:**
$$Q = C_d \tan(\theta/2) H_u^{5/2}$$

**García-Alén two-branch IBC (free + submerged):**
$$Q = \begin{cases} C_d B (z_U - z_w)^{3/2}, & 0 < r < 0.67 \\ 2.6\,C_d B (z_D - z_w)(z_U - z_w)^{1/2}, & 0.67 \le r < 1 \end{cases}$$
where $r = (z_D - z_b)/(z_U - z_b)$.

## 5. Derivation

From Bernoulli between upstream section and crest, assuming hydrostatic pressure upstream, critical flow at the crest, and neglecting losses:

$$Q = C_d \int_0^{H_u} \sqrt{2g(H_u - z)} \, B \, dz = C_d B \sqrt{2g} \cdot \frac{2}{3} H_u^{3/2}$$

The coefficient $C_d = \frac{2}{3}\sqrt{2g} \times C_v \times C_c$ combines velocity coefficient $C_v$ and contraction coefficient $C_c$. In García-Alén's dimensional form, $C_d$ absorbs $\sqrt{2g}$ and has units $\text{m}^{1/2}/\text{s}$.

## 6. Assumptions

- Sharp crest (nappe does not cling to crest).
- Free flow (downstream water below crest, no submergence).
- Hydrostatic pressure upstream.
- Velocity of approach neglected or included in $H_u$ measurement.
- Rectangular planform (perpendicular to flow).

## 7. Boundary Conditions

Free flow: $z_D - z_w < 0$ (downstream below crest).
Submerged: $0 < z_D - z_w < z_U - z_w$.

## 8. Applicability and Validity Range

Sharp-crested weirs only. Not valid for broad-crested, finite-crest, or rounded crests where pressure distribution on the crest differs.

## 9. Limitations

- End contraction not accounted for in simple rectangular form (Kindsvater-Carter correction needed).
- Submergence treatment is empirical (García-Alén $r = 0.67$ threshold).
- Does not apply to oblique weirs without velocity decomposition correction.

## 10. Published Experimental Evidence

García-Alén et al. (2021) Table 2: $C_d$ values for VAMONOS weirs: W1=1.81, W2=1.75, W3=1.99, W4=2.13, W5=1.91, W6=1.87, W7=1.83, W8=2.11, W9=1.95 (units $\text{m}^{1/2}/\text{s}$).

## 11. Connection to This Project

- `internal_weir.m`: Implements García-Alén two-branch law with `tanh` blend at $r=0.67$.
- `baseline_garcia_alen_ibc.m`: Sharp piecewise version (no `tanh`).
- `baseline_matrix.csv`: Maps García-Alén to all 9 weirs.

## 12. MATLAB Implementation

- `06_Weir_Models/internal_weir.m`: $Q$ from $z_U, z_D$ with `tanh` transition.
- `06_Weir_Models/baseline_garcia_alen_ibc.m`: Sharp piecewise version.

## 13. Verification Requirements

- Hand-check: $z_U = 0.293\text{ m}$, $z_D = 0.153\text{ m}$, $z_b = 0$, $z_w = 0.200\text{ m}$, $B = 0.50\text{ m}$, $C_d = 1.99$:
  - $r = 0.153/0.293 = 0.522 < 0.67$ → free flow
  - $Q = 1.99 \times 0.50 \times (0.093)^{3/2} = 1.99 \times 0.50 \times 0.02836 = 0.0282\text{ m}^3/\text{s}$

## 14. References

- García-Alén, G., et al. (2021). *Water*, 13, 2152, Eq. (4)–(5), Table 2.
- Kindsvater, W.E., Carter, R.W. (1957). Discharge over broad-crested weirs. USGS.

## 15. Key Takeaways

- $Q = C_d B H_u^{3/2}$ for free flow over sharp-crested weir.
- $C_d$ in García-Alén has units $\text{m}^{1/2}/\text{s}$ (not dimensionless).
- Submerged branch: $Q = 2.6 C_d B (z_D - z_w)(z_U - z_w)^{1/2}$.
- Transition threshold $r = 0.67$ is empirical.