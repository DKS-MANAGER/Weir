# Assumptions and Validity Boundaries

1. **1D Hydrostatic Assumption:** Pressure varies linearly with depth ($p = \rho g (h - z)$). Valid where streamline curvature and vertical acceleration are small; breaks down over sharp/steep crests under free flow (Felder & Chanson, 2012; Skokan et al., 2026).
2. **Rectangular Channel (`B = 0.50 m`):** All current solvers assume constant width $B$ and uniform velocity ($\alpha = \beta = 1.0$).
3. **Horizontal Flume (`S0 = 0`):** VAMONOS has zero bed slope, so no finite Manning normal depth $y_n$ exists.
4. **VAMONOS Dataset Scope:**
   - **194 total tests** across 3 unbalanced campaigns: Campaign 1 (89 free-flow, all 9 weirs), Campaign 2 (87 free-to-submerged, **W3, W4, W9 only**), Campaign 3 (18 spatial maps, `~30 L/s`, central span `~48–450 mm`).
   - Campaign 3 contains water-surface elevations only—**no velocity or pressure fields**.
5. **Solver Scope:**
   - `standard_step.m`: Branch-specific steady GVF solver; does **not** automatically detect critical points or hydraulic jumps.
   - `shallow_water.m`: First-order HLL with hydrostatic reconstruction; wet-bed steady tests (`clip_vol = 0`).
   - `internal_weir.m`: Uses a custom `tanh` blend (`w = 0.02`) around `r = 0.67` (whereas `baseline_garcia_alen_ibc.m` is intended for the exact sharp piecewise law).
