# 1D Saint-Venant & Gradually Varied Flow Equations

## 1. Purpose & MATLAB Connection
Provides the mathematical foundation for `standard_step.m`, `hll_flux.m`, and `shallow_water.m`.

## 2. Conservative 1D Saint-Venant System
For a rectangular channel of constant width $B$, wetted area $A = By$, and hydrostatic pressure force $I_1 = \frac{1}{2}By^2$:
$$\frac{\partial U}{\partial t} + \frac{\partial F(U)}{\partial x} = S(U), \quad
U = \begin{bmatrix} A \\ Q \end{bmatrix}, \quad
F(U) = \begin{bmatrix} Q \\ \frac{Q^2}{A} + \frac{gBy^2}{2} \end{bmatrix}, \quad
S(U) = \begin{bmatrix} 0 \\ -gA\frac{\partial z_b}{\partial x} - gAS_f \end{bmatrix}$$
where $S_f = \frac{n^2 Q|Q|}{A^2 R_h^{4/3}}$ and $R_h = \frac{By}{B + 2y}$.

## 3. Steady GVF (Standard Step)
Between adjacent sections $1$ and $2$ separated by $\Delta x$:
$$z_{b1} + y_1 + \alpha\frac{Q^2}{2gA_1^2} = z_{b2} + y_2 + \alpha\frac{Q^2}{2gA_2^2} + \frac{S_{f1} + S_{f2}}{2}\Delta x$$
Implemented in `standard_step.m` using bracketed `fzero` for a user-specified subcritical (`upstream`) or supercritical (`downstream`) branch.
