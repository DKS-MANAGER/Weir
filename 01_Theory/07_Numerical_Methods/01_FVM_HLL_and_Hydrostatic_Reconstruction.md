# Finite Volume Method, HLL Flux, and Hydrostatic Reconstruction

## 1. HLL Approximate Riemann Solver (`hll_flux.m`)
At cell interface $i+1/2$ with left/right states $(y_L, q_L)$ and $(y_R, q_R)$:
$$s_L = \min(V_L - \sqrt{gy_L},\; V_R - \sqrt{gy_R}), \qquad s_R = \max(V_L + \sqrt{gy_L},\; V_R + \sqrt{gy_R})$$
For $s_L < 0 < s_R$:
$$F_{\text{HLL}} = \frac{s_R F_L - s_L F_R + s_L s_R (U_R - U_L)}{s_R - s_L}$$

## 2. Audusse Hydrostatic Reconstruction (`shallow_water.m`)
Already implemented in `shallow_water.m`:
$$z_{b,i+1/2} = \max(z_{b,L}, z_{b,R}), \quad y_L^* = \max(0, y_L + z_{b,L} - z_{b,i+1/2}), \quad y_R^* = \max(0, y_R + z_{b,R} - z_{b,i+1/2})$$
with well-balanced bed-slope pressure terms $p_L, p_R$ preserving lake-at-rest equilibrium ($5.55\times 10^{-17}\text{ m}$ on Gaussian hump; $0.00\text{ m}$ on discontinuous step).

## 3. Diagnostics
- `flux_mass_err` $= |F_{1,\text{end}} - F_{1,1}| / Q_{\text{in}}$ (boundary flux balance).
- `outlet_q_err` (`mass_err`) $= |Q_{\text{end}} - Q_{\text{in}}| / Q_{\text{in}}$ (cell-state mismatch).
- `clip_vol`: total artificial volume added by `max(y_raw, 1e-6)` (`0` on all wet VAMONOS runs).
