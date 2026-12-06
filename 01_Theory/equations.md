# Governing Equations (1D Open-Channel Hydraulics)

## 1. Rectangular Channel Geometry
- Cross-sectional area: $A = B y$
- Wetted perimeter: $P_w = B + 2y$
- Hydraulic radius: $R_h = \frac{By}{B + 2y}$
- Mean velocity: $V = \frac{Q}{A}$
- Froude number: $Fr = \frac{V}{\sqrt{gy}}$
- Critical depth: $y_c = \left(\frac{Q^2}{gB^2}\right)^{1/3}$

## 2. Manning's Friction Slope
$$S_f = \frac{n^2 Q |Q|}{A^2 R_h^{4/3}}$$

## 3. Specific Energy & Steady GVF (Standard Step)
$$E = y + \alpha \frac{Q^2}{2gA^2}$$
$$z_{b1} + y_1 + \alpha\frac{Q^2}{2gA_1^2} = z_{b2} + y_2 + \alpha\frac{Q^2}{2gA_2^2} + h_L, \quad h_L \approx \frac{S_{f1} + S_{f2}}{2}\Delta x$$
Differential form:
$$\frac{dy}{dx} = \frac{S_0 - S_f}{1 - Fr^2}$$

## 4. 1D Saint-Venant Equations (Conservative Form)
$$\frac{\partial U}{\partial t} + \frac{\partial F(U)}{\partial x} = S(U)$$
$$U = \begin{bmatrix} A \\ Q \end{bmatrix}, \quad F(U) = \begin{bmatrix} Q \\ \frac{Q^2}{A} + \frac{gBy^2}{2} \end{bmatrix}, \quad S(U) = \begin{bmatrix} 0 \\ -gA\frac{\partial z_b}{\partial x} - gAS_f \end{bmatrix}$$
CFL stability: $\Delta t \le \text{CFL}\frac{\Delta x}{\max(|V| + \sqrt{gy})}$.
