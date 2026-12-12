# 02_Nonhydrostatic_Pressure — Non-Hydrostatic Pressure Effects

## 1. Purpose and Relevance to This Research

Non-hydrostatic pressure arises where vertical acceleration is significant (weir crests, hydraulic jumps). It cannot be captured by 1D shallow water equations and is a known source of discrepancy between models and VAMONOS measurements.

## 2. Physical Background

When water accelerates vertically over a weir crest, the vertical momentum equation requires a pressure gradient that deviates from hydrostatic:

$$\frac{\partial p}{\partial z} = -\rho g - \rho \frac{Dw}{Dt}$$

## 3. Governing Equations

**Non-hydrostatic pressure correction:**
$$p_{nh} = -\rho \int \frac{Dw}{Dt} dz$$

**Pressure correction coefficient:**
$$p = \rho g(h-z) + p_{nh}$$

## 4. Evidence

Felder & Chanson (2012): Measured pressure on broad-crested weir — non-hydrostatic near crest, hydrostatic downstream.
García-Alén (2021): 2D SWE discrepancy partly due to hydrostatic assumption.
Skokan (2026): SWE submergence limits depend on crest geometry.

## 5. Limitations

- Cannot be measured from VAMONOS water-surface data alone.
- Requires pressure sensors or 3D CFD to quantify.
- Not implemented in any current MATLAB solver.

## 6. Key Takeaways

- Non-hydrostatic pressure: significant over weir crests.
- Not captured by 1D shallow water equations.
- Requires 3D CFD or pressure measurements to quantify — not available in VAMONOS dataset.