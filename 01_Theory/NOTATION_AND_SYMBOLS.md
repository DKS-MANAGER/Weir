# Master Notation and Symbol Register (SI Units)

| Symbol | Definition | SI Units | Source / MATLAB Variable |
|---|---|---|---|
| $A$ | Cross-sectional flow area ($A = By$ for rectangular) | $\text{m}^2$ | `A` in `shallow_water.m` |
| $B$ | Channel width ($0.50\text{ m}$ in VAMONOS) | $\text{m}$ | `B`, `p.B` |
| $C_d$ | Discharge coefficient (note: dimensional $\text{m}^{1/2}/\text{s}$ in García-Alén 2021) | $\text{m}^{1/2}/\text{s}$ or $-$ | `Cd` in `internal_weir.m` |
| $\text{CFL}$ | Courant–Friedrichs–Lewy stability number | $-$ | `CFL` (`0.4`) |
| $E$ | Specific energy ($E = y + \alpha V^2/(2g)$) | $\text{m}$ | `E` in `specific_energy.m` |
| $F(U)$ | Conservative flux vector $[Q,\; Q^2/A + gBy^2/2]^T$ | $[\text{m}^3/\text{s},\; \text{m}^4/\text{s}^2]$ | `F` in `hll_flux.m` |
| $Fr$ | Froude number ($V / \sqrt{gD}$, rectangular $V/\sqrt{gy}$) | $-$ | `Fr` in `specific_energy.m` |
| $g$ | Gravitational acceleration ($9.81$) | $\text{m}/\text{s}^2$ | `g`, `p.g` |
| $h, y$ | Water depth above local bed | $\text{m}$ | `y` |
| $H_u, H_d$ | Upstream / downstream head above weir crest | $\text{m}$ | `Hu`, `Hd` |
| $I_\perp$ | Datum-invariant transverse surface nonuniformity ($\sigma_\eta / \bar{h}$) | $-$ | `I_perp` |
| $L_c$ | Actual crest length along weir planform | $\text{m}$ | `Lc` |
| $M$ | Section momentum function ($Q^2/A + gBy^2/2$) | $\text{m}^4/\text{s}^2$ | Control-volume balance |
| $n$ | Manning roughness coefficient | $\text{s}/\text{m}^{1/3}$ | `n`, `p.n` (`0.012`) |
| $P, z_w$ | Weir crest height above flume bed ($0.200\text{ m}$) | $\text{m}$ | `P`, `zw` |
| $Q$ | Volumetric discharge | $\text{m}^3/\text{s}$ | `Q`, `Q_in` |
| $r$ | Bed-referenced submergence ratio $(z_D - z_b)/(z_U - z_b)$ | $-$ | `r` in `internal_weir.m` |
| $R_h$ | Hydraulic radius ($By/(B+2y)$) | $\text{m}$ | `Rh` |
| $S_0$ | Channel bed slope ($0$ in VAMONOS) | $-$ | `S0`, `p.S0` |
| $S_f$ | Manning friction slope ($n^2 Q|Q|/(A^2 R_h^{4/3})$) | $-$ | `Sf` in `manning_friction.m` |
| $y_c$ | Critical depth ($(Q^2/(gB^2))^{1/3}$) | $\text{m}$ | `yc` in `critical_depth.m` |
| $y_n$ | Normal depth (Manning uniform flow, $S_0 > 0$ only) | $\text{m}$ | `yn` in `normal_depth.m` |
| $z_b$ | Bed elevation | $\text{m}$ | `zb` |
| $z_U, z_D, \eta$ | Water-surface elevation ($z_b + y$) | $\text{m}$ | `zU`, `zD` |
| $\alpha, \beta$ | Energy and momentum correction coefficients | $-$ | `alpha` (`1.0`) |
| $\theta$ | Oblique crest angle relative to perpendicular | $\text{rad}$ or $\text{deg}$ | `theta` |
