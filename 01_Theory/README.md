# `01_Theory/` — Complete Theory Repository for VAMONOS Weir Hydraulics

**Target Journal:** *Journal of Hydraulic Engineering* (ASCE)  
**Project:** `F:\Weir\` (MATLAB-based weir hydraulics research)  
**Status:** Complete research-grade theory foundation (Weeks 1–20 scope)

---

## Directory Architecture

| Section | Contents |
|---|---|
| `README.md` | This file |
| `THEORY_MASTER_INDEX.md` | Recommended reading sequence and cross-references |
| `NOTATION_AND_SYMBOLS.md` | Master SI-unit symbol register |
| `ASSUMPTIONS_AND_VALIDITY.md` | Governing assumptions, validity boundaries, solver scope |
| `equations.md` | Core governing equations with worked examples |
| `MASTER_PLAN_WEEK1_TO_32.md` | 32-week execution manual (pedagogical, student-facing) |
| `G_IBC_specification.md` | Geometry-Aware Internal Boundary Closure (proposed research model) |
| `novelty_dossier.md` | Prior-art positioning and novelty boundaries |
| `CORRECTION_LOG.md` | Known corrections and open issues |
| `QUALITY_AUDIT_REPORT.md` | Independent adversarial review (JHE standard) |
| `FINAL_THEORY_QUALITY_REPORT.md` | Final audit with unresolved-equation register |

### 01_Fundamentals_Open_Channel_Flow/
Core hydraulic concepts from zero: fluid properties, hydrostatics, continuity, energy, momentum, Froude number, critical/normal flow, specific energy.

### 02_Governing_Equations/
1D Saint-Venant equations, GVF equations, standard step method, momentum/energy correction factors, limitations of hydrostatic SWE.

### 03_Weir_Hydraulics/
Weir classification, sharp-crested, broad-crested, finite-crest, triangular/hump, ramped/sloped weirs, discharge coefficients, critical flow over weirs.

### 04_Complex_Weir_Geometry/
Oblique, compound, duckbill, double-rectangular weirs, geometric parameters and projections.

### 05_Free_and_Submerged_Flow/
Free flow, submerged flow, submergence ratios, Villemonte correction, energy loss, free-to-submerged transition.

### 06_Oblique_and_Lateral_Flow_Physics/
Velocity decomposition, crest-normal/tangential flow, effective crest length, lateral redistribution, horizontal contraction.

### 07_Numerical_Methods/
FVM, HLL Riemann solver, hydrostatic reconstruction, well-balanced schemes, CFL, boundary conditions, bed discontinuities, internal interface conditions.

### 08_Internal_Weir_Boundary_Formulations/
Standard weir rating equations, topography representation, internal discharge boundary, mass/momentum jump conditions, free/submerged interface formulation.

### 09_Nonhydrostatic_and_Three_Dimensional_Effects/
Hydrostatic assumption, non-hydrostatic pressure, vertical acceleration, streamline curvature, flow separation, limits of 1D/2D SWE.

### 10_VAMONOS_Experimental_Benchmark/
Experimental setup, nine weir geometries, Campaigns 1–3, measurement uncertainty, data processing, validation protocol.

### 11_Dimensional_Analysis/
Dimensionless groups, Froude/Reynolds/Weber similarity, relative crest height/length, submergence geometry maps.

### 12_Verification_Validation_and_Uncertainty/
Code verification vs model validation, mass/momentum/energy auditing, GCI, error metrics, calibration/validation splits, LOWO validation.

### 13_Research_Methodology/
Existing model comparison, uniform-head crest integration, Wols oblique model, Yildiz compound-weir models, Azimi finite-crest ramp model, residual diagnostics, Go/No-Go decision criteria.

### 14_Literature_Review/
Literature matrix CSV, chronological review, theme-wise review, competing models comparison, research gap analysis, references.

### 15_Appendices/
Equation reference, symbol glossary, formula applicability table, MATLAB implementation mapping.

---

## Recommended Reading Sequence

1. **NOTATION_AND_SYMBOLS.md** — Master symbol register (read first)
2. **ASSUMPTIONS_AND_VALIDITY.md** — Governing assumptions and scope
3. **01_Fundamentals_Open_Channel_Flow/** — Hydraulics from zero
4. **02_Governing_Equations/** — 1D Saint-Venant and GVF
5. **03_Weir_Hydraulics/** — Weir classification and discharge laws
6. **04_Complex_Weir_Geometry/** — Oblique, compound, sloped weirs
7. **05_Free_and_Submerged_Flow/** — Free vs submerged regimes
8. **07_Numerical_Methods/** — FVM, HLL, hydrostatic reconstruction
9. **08_Internal_Weir_Boundary_Formulations/** — Internal boundary conditions
10. **10_VAMONOS_Experimental_Benchmark/** — VAMONOS dataset specifics
11. **13_Research_Methodology/** — Model comparison and Go/No-Go gate
12. **14_Literature_Review/** — Prior art and research gap
13. **15_Appendices/MATLAB_IMPLEMENTATION_MAPPING.md** — Theory-to-code mapping

---

## Strict Documentation Discipline

- **No fabricated equations:** Every equation cites its original source with page/equation number where available. Unverified equations are explicitly marked.
- **No invented references:** All DOI numbers, journal names, and page numbers verified against accessible source PDFs/Markdown.
- **No MATLAB code modifications:** This is documentation only. Solver `.m` files are read-only.
- **Clear separation:** Established theory vs. published empirical correlations vs. current project implementation vs. proposed future research are explicitly distinguished.
- **No novelty claims without literature evidence:** Model A, B, C are hypotheses until Week 6 Gate confirms systematic residuals exceeding combined uncertainty.