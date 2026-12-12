# 01_Weir_Classification — Weir Types and VAMONOS Geometry Inventory

## 1. Purpose and Relevance to This Research

Classifies all 9 VAMONOS weir geometries by crest type, planform, and flow regime. This classification determines which published discharge laws apply to each weir and which models are marked N/A in `baseline_matrix.csv`.

## 2. Physical Background

Weirs are classified by:
- **Crest length in flow direction:** sharp-crested, narrow-crested, broad-crested, finite-crest.
- **Crest shape in cross-section:** rectangular, triangular (V-notch), trapezoidal, compound.
- **Planform orientation:** perpendicular (frontal), oblique/skewed, labyrinth, duckbill.
- **Bed profile:** vertical crest, sloped crest, ramped (upstream/downstream).

## 3. VAMONOS Nine-Weir Inventory

Verified against `DrawWeir.m` ground-truth geometry definitions and `geometry_metadata.csv`.

| Weir ID | Directory | Description | Crest Type | Planform | $\theta$ | $L_c$ (m) | $P$ (m) | Special Feature |
|---|---|---|---|---|---|---|---|---|
| W1 | Weir1-Duckbill | Duckbill compound | Compound | Curved/zigzag | 0° | 1.312 | 0.200 | Multiple crest segments, nappe collision |
| W2 | Weir2-DoubleRect | DoubleRect compound | Compound | Two rectangular steps | 0° | 1.000 | 0.200 | Two crest heights/segments |
| W3 | Weir3-Rect | Rectangular sharp plate | Sharp-crested | Frontal | 0° | 0.500 | 0.200 | 3 mm stainless steel plate |
| W4 | Weir4-RectSlope | Rectangular with slope | Finite-crest | Frontal + downstream ramp | 0° | 0.500 | 0.200 | $L_d = 0.396$ m downstream ramp |
| W5 | Weir5-Diag30 | Diagonal plate 30° | Sharp-crested | Oblique plate | 30° | 0.5774 | 0.200 | $L_c = B/\cos 30°$ |
| W6 | Weir6-Diag45 | Diagonal plate 45° | Sharp-crested | Oblique plate | 45° | 0.7071 | 0.200 | $L_c = B/\cos 45°$ |
| W7 | Weir7-Diag60 | Diagonal plate 60° | Sharp-crested | Oblique plate | 60° | 1.0000 | 0.200 | $L_c = B/\cos 60°$ |
| W8 | Weir8-Diag30Slope | Diagonal 30° with slope | Finite-crest | Oblique + sloped | 30° | 0.5774 | 0.200 | Oblique + downstream slope |
| W9 | Weir9-Diag45Slope | Diagonal 45° with slope | Finite-crest | Oblique + sloped | 45° | 0.7071 | 0.198 | Oblique + downstream slope |

**Notes:**
- All weirs: $B = 0.500\text{ m}$, stainless steel plate thickness $3\text{ mm}$, flume length $15\text{ m}$, $S_0 = 0$.
- W1 $L_c$ computed from `DrawWeir.m` polygon segments: sum of segment lengths.
- W2 $L_c = 1.000\text{ m}$ from `DrawWeir.m` (two segments of 0.253 m + 0.500 m width).
- W4 $P = 0.200\text{ m}$ with downstream ramp starting at crest.
- W9 $P = 0.198\text{ m}$ (from `DrawWeir.m` Z values of 198 mm).

## 4. Classification by Discharge Law Applicability

| Weir Class | Applicable Models | N/A Models | Reason |
|---|---|---|---|
| Sharp-crested frontal (W3) | García-Alén, Chow | Wols, Yildiz | Wols requires oblique; Yildiz requires compound |
| Sharp-crested oblique (W5–W7) | García-Alén, Wols, Kabiri-Samani, Borghei | Yildiz, Azimi | Yildiz requires compound; Azimi requires ramps |
| Compound (W1, W2) | García-Alén, Yildiz 2025/2026 | Wols, Kabiri-Samani | Wols/Kabiri-Samani developed for single straight oblique |
| Finite-crest + ramp (W4) | García-Alén, Azimi | Wols, Yildiz | Azimi developed for finite-crest with ramps |
| Oblique + sloped (W8, W9) | García-Alén, Azimi (partial) | Wols, Yildiz | Combined geometry not addressed by any single published model |

## 5. MATLAB Implementation

- `02_Data/geometry_metadata.csv`: Verified geometry descriptors.
- `01_Theory/baseline_matrix.csv`: Model applicability matrix.
- `02_Data/VAMONOS/Matlab_files/Matlab_files/DrawWeir.m`: Ground-truth geometry definitions.

## 6. References

- García-Alén, G., et al. (2021). Modelling weirs in two-dimensional shallow water models. *Water*, 13, 2152.
- DrawWeir.m source code (VAMONOS Matlab_files).

## 7. Key Takeaways

- 9 weirs span 5 geometry classes: compound, sharp frontal, sharp oblique, finite-crest ramp, oblique+slope.
- No single published model covers all 9 geometries — baseline comparison must respect domain limits.
- Geometry metadata verified against `DrawWeir.m` (ground truth).