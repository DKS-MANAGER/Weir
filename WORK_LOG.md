# Work Log — Open-Channel Hydraulics over Weirs

## Phase 1: Workspace Setup & Theoretical Baseline
- Scaffolded `F:\Weir\` following `F:\Dam_Break\` conventions (`01_Theory/` through `10_Paper/`).
- Created `setup_project.m`, `README.md`, and `WORK_LOG.md`.
- Locked governing equations, weir representations, and literature matrix in `01_Theory/`:
  - `equations.md` (Manning, GVF Standard Step, conservative 1D Saint-Venant).
  - `weir_theory.md` (free vs. submerged flow, bed topography vs. internal discharge relation).
  - `literature_matrix.md` (Chow 1959, Henderson 1966, Bos 1989, Toro 2009, García-Alén et al. 2021, Skokan et al. 2026).

## Phase 2: Basic Hydraulics & Verification Gate E0
- Implemented `03_Basic_Hydraulics/`: `parameters.m`, `manning_friction.m`, `normal_depth.m`, `critical_depth.m`, `specific_energy.m`.
- Verified via `07_Validation/analytical_validation.m` in MATLAB R2026b:
  - **E0 PASSED:** `yc = 0.071594 m` (`Frc = 1.000000`), `yn = 0.121060 m` (`Sf = 0.001000 == S0`).

## Phase 3: Standard Step GVF Solver & Verification Gate E1
- Implemented `04_GVF_Model/standard_step.m` (subcritical upstream-marching & supercritical downstream-marching with `fzero` bracketing).
- Verified via `04_GVF_Model/verify_gvf.m`:
  - **E1 PASSED:** Uniform flow max error `1.53e-16 m`; M1 backwater `y(0) = 0.2520 m -> y(L) = 0.2500 m` (`max Fr = 0.153`).

## Phase 4: 1D Saint-Venant FVM Solver & Verification Gate E2
- Implemented `05_SaintVenant_Model/hll_flux.m` (HLL Riemann solver) and `shallow_water.m` (hydrostatic reconstruction for well-balanced bed-slope source, semi-implicit Manning friction, adaptive CFL time-stepping).
- Verified via `05_SaintVenant_Model/verify_sv.m`:
  - **E2 PASSED:** Lake-at-rest error `5.55e-17 m`; flat-bed M1 match against Standard Step `4.15e-05 m` (`iter = 7927`, `mass_err = 7.09e-04`).

## Phase 5: Dual Weir Models & Numerical Research Suite (`06_Weir_Models/`, `08_Research/`)
- Implemented `weir_topography.m` and `internal_weir.m`.
- Ran `submergence_analysis.m` (`y_down = 0.08–0.30 m`):
  - Free flow (`y_down <= 0.22 m`): `y_up ≈ 0.2679 m`, `Q_internal ≈ 0.02935 m³/s` (`EQ = 2.18%`).
  - Submerged flow (`y_down = 0.26, 0.30 m`): `y_up` rises to `0.2811 m` and `0.3114 m`.
  - Saved `09_Results/tables/submergence_comparison.csv` & `09_Results/figures/fig_submergence_comparison.png`.
- Ran `grid_independence.m` (`dx = 0.20, 0.10, 0.05 m`): `y_up = 0.2728, 0.2680, 0.2636 m` (`grid_independence.csv`).
- Ran `sensitivity_analysis.m` (`n = 0.010, 0.012, 0.015`): `y_up = 0.2675, 0.2680, 0.2688 m` (`manning_sensitivity.csv`).
- Ran `geometry_comparison.m`: `BroadCrested_Rect = 0.2739 m`, `BroadCrested_Trap = 0.2680 m`, `ShortCrested_Tri = 0.2625 m` (`geometry_comparison.csv`, `fig_geometry_comparison.png`).

## Phase 6: VAMONOS v3 Experimental Data Ingestion & Validation (`07_Validation/`)
- Inspected `02_Data/VAMONOS/Matlab_files/Matlab_files/DrawWeir.m` and `TestReader.m` to confirm physical axes (`raw Y` = longitudinal, `raw X` = transverse).
- Fixed `read_vamonos_data.m` (`x_long_section_m`, `Y=0` downstream verification) and `internal_weir.m` (García-Alén et al. 2021 two-branch relation, `0.67` threshold).
- Updated `experimental_validation.m` (`P = 0.200 m`, reversed longitudinal coordinates, `y_down = z_sec_mean_m(1)`, `dx = 0.025 m`, `info.converged` enforced):
  - Summarized all 18 detailed VAMONOS tests (`09_Results/tables/vamonos_all_tests_summary.csv`).
  - `Weir 3: Rect` — Free: `MAE = 38.79 mm`, Submerged: `MAE = 14.57 mm`.
  - `Weir 4: RectSlope` — Free: `MAE = 24.46 mm`, Submerged: `MAE = 19.91 mm`.
  - Saved `09_Results/tables/experimental_validation.csv` and `09_Results/figures/fig_vamonos_validation.png`.
- Ran `08_Research/all_weirs_1d_applicability.m` across all 18 VAMONOS tests (Weirs 1–9, Free & Submerged):
  - Saved `09_Results/tables/all_weirs_1d_applicability.csv` and `09_Results/figures/fig_applicability_cv_vs_mae.png`.
  - Submerged MAE (`14.57–37.18 mm`) is consistently lower than Free-flow MAE (`34.97–59.84 mm`).

## Phase 7: Audit Repairs (Gates 1–6) & Manuscript Preparation (`10_Paper/Weir_Paper/`)
- **Gate 1 (`read_vamonos_data.m`):** Added axis-range and `Y=0` header assertions; all 18 VAMONOS files pass.
- **Gates 2–4 (`experimental_validation.m`, `solve_internal_weir_steady.m`, `submergence_analysis.m`):** Aligned domain to exact `1.2 m` measurement window (`x = 1.2 m == Y=0`), coupled `internal_weir.m` with `standard_step.m` (`MassErr = 0`), and enforced `info.converged`.
- **Gate 5 (`grid_independence.m`):** Weir 4 refinement `dx = 0.05 -> 0.025 -> 0.0125 m` gives `y_up = 0.31062 -> 0.31301 -> 0.31491 m`; `CFL = 0.2, 0.4, 0.5` gives `0.313008 m`.
- **Gate 6 (Final Validated Results):**
  - `Weir 3: Rect` (Steady internal-weir): Free `MAE = 31.71 mm`, Submerged `MAE = 19.19 mm` (`MassErr = 0.0000`).
  - `Weir 4: RectSlope` (Topography FVM): Free `MAE = 21.30 mm`, Submerged `MAE = 19.25 mm` (`MassErr <= 0.0004`).
- **LaTeX:** Created modular `10_Paper/Weir_Paper/` (`main.tex`, `references.bib`, `sections/01_introduction.tex`–`11_conclusions.tex`).
