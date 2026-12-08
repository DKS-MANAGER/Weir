# Open-Channel Hydraulics over Weirs (1D MATLAB)

**Research Focus:** Predictive transferability and applicability limits of one-dimensional hydraulic models (Standard Step & 1D Saint-Venant FVM-HLL) for flow over different weir geometries under free and submerged conditions, benchmarked against the **VAMONOS v3** experimental dataset (`DOI: 10.5281/zenodo.5062775`).

---

## Directory Structure

```text
F:\Weir\
├── setup_project.m               # Initializes all MATLAB paths
├── README.md                     # Project overview & quick start
├── WORK_LOG.md                   # Detailed development & verification log
├── 01_Theory/                    # equations.md, weir_theory.md, literature_matrix.md
├── 02_Data/
│   ├── VAMONOS/                  # Raw VAMONOS v3 dataset (Processed_data, Matlab_files, PDFs)
│   └── processed_measurements/   # Standardized data directory
├── 03_Basic_Hydraulics/          # parameters.m, manning_friction.m, normal_depth.m, critical_depth.m, specific_energy.m
├── 04_GVF_Model/                 # standard_step.m, verify_gvf.m
├── 05_SaintVenant_Model/         # hll_flux.m, shallow_water.m, verify_sv.m
├── 06_Weir_Models/               # weir_topography.m, internal_weir.m
├── 07_Validation/                # analytical_validation.m, read_vamonos_data.m, experimental_validation.m, error_metrics.m
├── 08_Research/                  # submergence_analysis.m, grid_independence.m, sensitivity_analysis.m, geometry_comparison.m
├── 09_Results/
│   ├── figures/                  # fig_submergence_comparison.png, fig_geometry_comparison.png, fig_vamonos_validation.png
│   ├── tables/                   # CSV result tables
│   └── animations/               # Placeholder for transient/convergence animations
└── 10_Paper/
    ├── manuscript/               # manuscript_outline.md
    ├── references/               # Literature notes
    └── supplementary/            # Reproducibility scripts
```

---

## Quick Start (MATLAB)

Run from `F:\Weir\`:

```matlab
setup_project();

% Verification Gates
analytical_validation();   % E0: Manning uniform flow & critical depth
verify_gvf();              % E1: Standard Step Method (uniform & M1 backwater)
verify_sv();               % E2: Saint-Venant FVM (lake-at-rest & flat-bed M1)

% Research & Experimental Validation
experimental_validation(); % VAMONOS v3 summary (18 tests) + Weir3/Weir4 validation
submergence_analysis();    % Tailwater sweep: Topography FVM vs Internal Weir
grid_independence();       % E8: Grid refinement (dx = 0.20, 0.10, 0.05 m)
sensitivity_analysis();    % E6: Manning's n sensitivity (0.010, 0.012, 0.015)
geometry_comparison();       % E7: Broad-crested vs short-crested profiles
all_weirs_1d_applicability();% 1D FVM applicability across all 18 VAMONOS tests (Weirs 1-9)
```

---

## Key Verified Results
- **E0 (Analytical):** `yc = 0.071594 m` (`Fr = 1.000000`), `yn = 0.121060 m` (`Sf = 0.001000 == S0`).
- **E1 (Standard Step):** Uniform flow max error `1.53e-16 m`; M1 backwater `y(0) = 0.2520 m -> y(L) = 0.2500 m`.
- **E2 (Saint-Venant FVM):** Lake-at-rest well-balanced error `5.55e-17 m`; flat-bed M1 match against Standard Step `4.15e-05 m`.
- **VAMONOS v3 Validation (`Weir3-Rect` & `Weir4-RectSlope`, `1.2 m` domain, `MassErr <= 0.0004`):**
  - `Weir 3: Rect` (Steady coupled internal-weir) — Free: `MAE = 31.71 mm`, Submerged: `MAE = 19.19 mm`.
  - `Weir 4: RectSlope` (Topography FVM) — Free: `MAE = 21.30 mm`, Submerged: `MAE = 19.25 mm`.
