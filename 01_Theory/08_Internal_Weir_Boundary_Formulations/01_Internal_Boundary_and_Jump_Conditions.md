# Internal Weir Boundary & Jump Conditions

## 1. Control-Volume Conservation
Across a stationary internal weir interface (upstream `-` to downstream `+`):
$$Q^- = Q^+ = Q_w, \qquad M^+ - M^- = F_{\text{structure}} + F_{\text{other}}, \qquad M = \frac{Q^2}{Bh} + \frac{1}{2}gBh^2$$
Prescribing $Q_w$, a head-loss law, and $F_{\text{structure}}$ independently overdetermines the system; they must be derived consistently.

## 2. García-Alén et al. (2021) Two-Branch Law
Implemented in `internal_weir.m` (with `tanh` blend `w = 0.02` around `r = 0.67`):
$$r = \frac{z_D - z_b}{z_U - z_b}, \qquad Q_w = \begin{cases} C_d B (z_U - z_w)^{3/2}, & 0 < r < 0.67 \\ 2.6\,C_d B (z_D - z_w)(z_U - z_w)^{1/2}, & 0.67 \le r < 1 \end{cases}$$
where $C_d$ is dimensional ($\text{m}^{1/2}/\text{s}$; e.g., `1.99` for W3, `2.13` for W4).
