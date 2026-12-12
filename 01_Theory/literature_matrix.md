# Literature Matrix & Research Synthesis

## 1. Core Literature Matrix

| Reference | Topic / Focus | Key Method / Contribution | Relevance & Takeaway for This Project |
|---|---|---|---|
| **Chow (1959)** | *Open-Channel Hydraulics* | Classical energy/momentum formulations, GVF profiles, Standard Step Method. | Theoretical foundation for 1D GVF profiles and specific energy analysis. |
| **Henderson (1966)** | *Open Channel Flow* | Hydraulic jumps, momentum conservation, specific head relations. | Momentum balance equations across channel contractions and bed steps. |
| **Bos (1989)** | *Discharge Measurement Structures* | Weir discharge equations, discharge coefficients ($C_d$), empirical submergence factors $\phi(S_r)$. | Standard empirical discharge equations for broad-crested and sharp-crested weirs. |
| **Audusse et al. (2004)** | Well-balanced FVM for Shallow Water | Hydrostatic reconstruction for Saint-Venant equations. | Guarantees exact preservation of lake-at-rest (C-property) over bed steps without spurious oscillations. |
| **Wols et al. (2006)** | Oblique Weir Hydraulics | Empirical decomposition for skewed weir flow. | Baseline for planform skew ($\theta$) handling in oblique weirs. |
| **Toro (2009)** | *Riemann Solvers and Numerical Methods* | Finite Volume Method (FVM), HLL approximate Riemann solver, CFL stability. | Numerical backbone for our 1D Saint-Venant shock-capturing solver. |
| **Kabiri-Samani et al. (2010, 2011)** | Oblique & Skewed Weirs | Flow characteristics and $C_d$ variation over oblique weir crests. | Benchmark relations for oblique planform discharge coefficients. |
| **García-Alén et al. (2021)** (*Water* 13, 2152) | VAMONOS Experimental Dataset & 2D SWE | 194 lab tests across 9 weir geometries; compared 2D bed topography (MAE 4.8–11.4 mm) vs. internal condition (MAE 0.4–2.4 mm). | Primary experimental benchmark dataset (VAMONOS v3) used for calibration and validation. |
| **Yildiz & Uijttewaal (2025)** (*JHE* 151(4)) | Compound Weir Flow Redistribution | 1D correction for lateral flow redistribution in free-flowing compound weirs (48 cases). | Key prior art for 1D transverse flow redistribution; our work extends this to submerged regimes and planform skew. |
| **Skokan et al. (2026)** (*Water* 18, 2725) | 2D SWE Applicability Limits | Evaluated 2D SWE breakdown under low submergence due to 3D vertical contraction. | Highlights necessity for non-hydrostatic or reduced-order internal closures under strong vertical acceleration. |

---

## 2. Research Gap & Novelty Positioning

### Identified Gaps in Literature:
1. **Scope of 1D Models under Submergence**: Existing 1D models rely either on explicit bed topography (which suffers near sharp steps) or simple empirical 1D discharge formulas that fail under high submergence ($S_r > 0.8$).
2. **Planform Skew & Complex Geometries in 1D**: While Yildiz & Uijttewaal (2025) addressed free-flowing compound weirs with horizontal contractions, a unified, conservative 1D internal closure combining **planform skew ($\theta$)**, **submergence ($\phi(S_r)$)**, and **transverse width integration** for multi-segment weirs remains unestablished.
3. **Parameter Transferability**: No study has comprehensively evaluated the cross-geometry transferability of 1D weir parameters on held-out geometries across 194 experimental tests.

---

## 3. Scoped Research Questions (RQs)
- **RQ1**: How does explicit bed topography compare to an internal boundary closure in 1D Saint-Venant solvers for complex weir geometries?
- **RQ2**: What is the error growth rate as a function of submergence ratio $S_r$ and tailwater depth?
- **RQ3**: How transferable are calibrated $C_d$ and $\phi(S_r)$ parameters when applied to held-out weir geometries?
- **RQ4**: Can a planform-aware, width-integrated 1D closure reproduce the discharge response of skewed and multi-segment weirs without 3D CFD computational overhead?
