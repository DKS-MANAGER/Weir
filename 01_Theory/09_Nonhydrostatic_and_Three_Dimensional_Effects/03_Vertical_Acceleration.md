# 03_Vertical_Acceleration — Vertical Acceleration Over Weir Crests

## 1. Purpose and Relevance to This Research

Vertical acceleration is the physical mechanism that breaks the hydrostatic assumption over weir crests. It determines whether the pressure distribution on the crest is hydrostatic (broad-crested assumption) or non-hydrostatic (sharp-crested reality).

## 2. Physical Background

As water flows over a weir crest, streamlines curve downward on the downstream side. This curvature requires centripetal acceleration, which is provided by a pressure gradient that deviates from hydrostatic.

## 3. Governing Equations

**Vertical momentum:**
$$\rho \frac{Dw}{Dt} = -\frac{\partial p}{\partial z} - \rho g$$

**Streamline curvature pressure gradient:**
$$\frac{\partial p}{\partial n} = \rho \frac{V^2}{R} - \rho g \cos\theta$$

where $R$ is radius of curvature, $n$ is normal to streamline.

## 4. Weir Crest Applications

| Weir Type | Vertical Acceleration | Pressure on Crest |
|---|---|---|
| Sharp-crested | High (nappe springs free) | Non-hydrostatic, atmospheric at edge |
| Broad-crested | Low (parallel flow) | Approximately hydrostatic |
| Finite-crest | Moderate | Partially hydrostatic |

## 5. Limitations

- Cannot be computed from 1D water-surface data.
- Requires velocity field or pressure measurements.
- VAMONOS Campaign 3 has surface elevations only — no velocity/pressure.

## 6. Key Takeaways

- Vertical acceleration breaks hydrostatic assumption over crests.
- Magnitude depends on crest shape and approach Froude number.
- Not quantifiable from VAMONOS surface elevation data alone.