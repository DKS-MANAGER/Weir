# Manuscript Outline

**Title:** *Predictive Transferability and Applicability Limits of One-Dimensional Hydraulic Models for Flow over Different Weir Geometries under Free and Submerged Conditions*

1. **Introduction** — Weir hydraulics, engineering need for 1D models, and scope.
2. **Literature Review** — GVF, Saint-Venant FVM, García-Alén et al. (2021), Skokan et al. (2026).
3. **Experimental Dataset** — VAMONOS v3 flume ($15\text{ m} \times 0.50\text{ m}$), 9 geometries, 194 tests, 18 detailed 2D depth maps.
4. **Physical & Mathematical Formulation** — Continuity, momentum, specific energy, Manning resistance.
5. **Numerical Methodology** — Standard Step Method & 1D Saint-Venant FVM (HLL flux, hydrostatic reconstruction, CFL $\le 0.4$).
6. **Weir Representations** — Explicit bed topography vs. internal discharge relation ($C_d$, $\phi(S_r)$).
7. **Verification & Grid Independence** — E0 (analytical), E1 (GVF), E2 (lake-at-rest & flat-bed M1), E8 (grid refinement).
8. **Experimental Validation** — Calibration, within-geometry, and cross-geometry held-out validation.
9. **Comparative Analysis** — Geometry sensitivity, submergence error growth, and transverse $CV_y$.
10. **Applicability Envelope** — Engineering decision map $E = f(S_r, Fr, G)$.
11. **Conclusions** — When 1D modelling is reliable vs. when 2D/3D non-hydrostatic CFD is required.
