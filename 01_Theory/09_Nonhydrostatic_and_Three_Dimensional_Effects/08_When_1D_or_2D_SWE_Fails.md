# 08_When_1D_or_2D_SWE_Fails — Limitations of Shallow Water Equations

## 1. Purpose and Relevance to This Research

This document explicitly states when 1D and 2D hydrostatic SWE fail, preventing overclaiming of model capabilities. Based on Felder & Chanson (2012), García-Alén (2021), and Skokan (2026).

## 2. Failure Conditions

| Condition | Reason | Evidence |
|---|---|---|
| Flow over sharp-crested weir | Nappe springs free, non-hydrostatic pressure | Felder & Chanson (2012) |
| Flow over broad-crested crest | Streamline curvature at upstream edge | Felder & Chanson (2012) |
| Hydraulic jump | Strong vertical acceleration, air entrainment | Standard hydraulics |
| Submerged flow over weir | Downstream back-pressure affects crest | García-Alén (2021) |
| Oblique weir flow | 3D flow turning, lateral redistribution | Wols (2006), Kabiri-Samani (2010) |
| Compound weir flow | Nappe interaction, lateral exchange | Yildiz 2025/2026 |

## 3. What Can Be Established from VAMONOS Data

- Water-surface elevations (1D profiles + 2D maps).
- Headwater prediction errors.
- Discharge errors.
- Surface nonuniformity ($I_\perp$).

## 4. What CANNOT Be Established from VAMONOS Data

- Velocity fields.
- Pressure distributions.
- Separation zones.
- Non-hydrostatic pressure.
- Vorticity.

## 5. Key Takeaways

- 1D/2D hydrostatic SWE have known limitations over weirs.
- VAMONOS data can quantify headwater/discharge errors but not 3D flow physics.
- Do not claim to resolve non-hydrostatic effects with 1D model.