# 04_Streamline_Curvature — Streamline Curvature and Pressure Gradient

## 1. Purpose and Relevance to This Research

Streamline curvature over weir crests generates pressure gradients that deviate from hydrostatic. This is the physical basis for understanding why 1D and 2D hydrostatic models produce errors over weirs.

## 2. Governing Equation

**Normal to streamline pressure gradient:**
$$\frac{\partial p}{\partial n} = \rho \frac{V^2}{R} - \rho g_n$$

where $R$ is radius of curvature, $g_n$ is gravity component normal to streamline.

## 3. Weir Crest Applications

- Convex curvature (over crest): Pressure below hydrostatic.
- Concave curvature (downstream slope): Pressure above hydrostatic.

## 4. Limitations

- Not measurable from VAMONOS surface elevation data.
- Requires velocity field or CFD.

## 5. Key Takeaways

- Curved streamlines → non-hydrostatic pressure.
- Magnitude depends on $V^2/R$.
- Known source of 1D/2D model error over weirs.