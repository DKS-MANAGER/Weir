# VAMONOS Experimental Benchmark (`DOI: 10.5281/zenodo.5062775`)

## 1. Facility & Campaign Structure
- **Flume:** $15\text{ m}$ long, $B = 0.50\text{ m}$ wide, $0.50\text{ m}$ high, $S_0 = 0$.
- **Weirs:** 9 stainless-steel geometries ($P = 0.200\text{ m}$, $3\text{ mm}$ thick): W1 Duckbill, W2 DoubleRect, W3 Rect, W4 RectSlope, W5–W7 Diag30/45/60, W8–W9 Diag30Slope/45Slope.

| Campaign | Tests | Geometries | Conditions | Observations |
|---|---:|---|---|---|
| 1 | 89 | All 9 | Free flow ($4\text{–}34\text{ L/s}$) | Centreline water levels (Table A1) |
| 2 | 87 | W3, W4, W9 only | Free-to-submerged ($10, 20, 30\text{ L/s}$) | Centreline water levels (Table A2) |
| 3 | 18 | All 9 | $\sim 30\text{ L/s}$, free & partially submerged | $\sim 125$-pt 2D maps (`02_Data/VAMONOS/Processed_data/`) |

## 2. Coordinate & Datum Rules
- `raw X-axis`: transverse (`~48–450 mm`, central span).
- `raw Y-axis`: longitudinal (`0 mm` = downstream, `~1156 mm` = upstream).
- Datum-invariant transverse nonuniformity: $I_\perp(x) = \sigma_\eta(x) / \bar{h}(x)$ (post-hoc diagnostic only).
