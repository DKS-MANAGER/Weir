# MATLAB-to-Theory Implementation Mapping

| MATLAB File | Governing Theory | Implemented Equation / Method | Known Audit Notes |
|---|---|---|---|
| `03_Basic_Hydraulics/manning_friction.m` | Manning resistance | $S_f = \frac{n^2 Q\|Q\|}{A^2 R_h^{4/3}}$ | Verified (`E0`). |
| `03_Basic_Hydraulics/normal_depth.m` | Uniform flow | Iterative `fzero` on Manning's equation | Correctly rejects $S_0 \le 0$. |
| `03_Basic_Hydraulics/critical_depth.m` | Critical flow ($Fr=1$) | $y_c = (Q^2/(gB^2))^{1/3}$ | Verified (`E0`). |
| `03_Basic_Hydraulics/specific_energy.m` | Specific energy | $E = y + \alpha V^2/(2g)$, $Fr = V/\sqrt{gy}$ | Verified (`E0`). |
| `04_GVF_Model/standard_step.m` | Steady GVF energy balance | $z_{b1}+E_1 = z_{b2}+E_2 + \overline{S_f}\Delta x$ | Branch-specific; no automatic jump/critical splitting. |
| `05_SaintVenant_Model/hll_flux.m` | Riemann flux | HLL flux with $s_L, s_R = V \pm \sqrt{gy}$ | First-order; dry-cell `q` should be zeroed if dry tests added. |
| `05_SaintVenant_Model/shallow_water.m` | 1D Saint-Venant FVM | HLL + Audusse hydrostatic reconstruction + semi-implicit Manning | Tracks `flux_mass_err`, `outlet_q_err` (`mass_err`), `clip_vol`. |
| `05_SaintVenant_Model/shallow_water_internal_weir.m` | Coupled internal FVM | Replaces interface mass flux with `Q_w`; local momentum fluxes | Prototype; momentum jump needs control-volume derivation. |
| `06_Weir_Models/weir_topography.m` | Bed topography | Piecewise linear $z_b(x)$ (vertical/ramped/flat crest) | Not `tanh`-smoothed. |
| `06_Weir_Models/internal_weir.m` | García-Alén (2021) IBC | Two-branch `r = 0.67` with custom `tanh` (`0.02`) blend | Dimensional $C_d$ ($\text{m}^{1/2}/\text{s}$). |
| `06_Weir_Models/solve_internal_weir_steady.m` | Steady split-reach GVF | `standard_step` + `fzero` on `internal_weir == Q_in` | Used for Weir 3 validation; not a transient FVM solver. |
| `07_Validation/read_vamonos_data.m` | VAMONOS parser | `raw X` = transverse, `raw Y` = longitudinal (`Y=0` downstream) | Verified against all 18 Campaign 3 files. |
