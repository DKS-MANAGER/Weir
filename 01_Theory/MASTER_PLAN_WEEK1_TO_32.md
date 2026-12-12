# Complete Zero-to-Hero Master Plan, Theory & Execution Manual (Weeks 1–32)

> **Who this manual is for:** Assume you are a **1st-year college student** who has *never* studied Fluid Mechanics, *never* used Finite Volume Methods (FVM), and only knows basic programming. Everything you need—**physical intuition, every equation, why each step exists, how to think critically, exact MATLAB code, how to validate, and every Go/No-Go decision gate**—is inside this single document.  
> **Target Journal:** *Journal of Hydraulic Engineering* (ASCE) *(aspirational; subject to the Week 6 and Blind-Validation gates).*

---

## PART A — THE BIG PICTURE & HYDRAULICS FROM ZERO (READ THIS FIRST)

### 1. Why Does This Project Exist?
When engineers design flood defenses or model a `100 km` river, they place **weirs** (low walls/dams across the channel) to control water levels and measure flow rate.
- A **3D computer simulation (CFD)** solves Navier–Stokes in millions of tiny 3D cells and takes **hours to days** for one weir.
- A **1D computer model (MATLAB)** averages everything across the channel width so water only varies along the river length $x$, running in **milliseconds**.

**The Catch:** A standard 1D model assumes the weir is straight, perpendicular to flow, and that water pressure is simple (**hydrostatic**). When a weir is **slanted (oblique)**, **zig-zag / duckbill**, **stepped (compound)**, or has **ramps**, water turns sideways, accelerates vertically, and separates. Standard 1D models start making big errors!

**Our Central Research Question:**
> *Can existing published 1D equations already predict headwater, discharge, and water-surface profiles across the 9 VAMONOS weir shapes? If they fail systematically, what is the smallest physically derived, mass- and momentum-consistent 1D extension needed to fix them—and can it predict an unseen weir geometry without retuning?*

---

### 2. Every Variable You Need (Zero Prior Knowledge)

| Symbol | Name | Plain-English Meaning | Units | VAMONOS Value |
|---|---|---|---|---|
| $B$ | Channel width | Inside width of the flume, wall to wall | $\text{m}$ | $0.50\text{ m}$ |
| $z_b(x)$ | Bed elevation | Height of the tank floor above datum (`0` on flat floor) | $\text{m}$ | $0.0\text{ m}$ (or $z_w$ on ramp) |
| $h$ (or $y$) | Water depth | Vertical thickness of water above the local bed: $h = \eta - z_b$ | $\text{m}$ | $\approx 0.15\text{–}0.32\text{ m}$ |
| $\eta$ (or $z$) | Water-surface elevation | Height of the water surface above datum: $\eta = z_b + h$ | $\text{m}$ | Measured in lab |
| $A$ | Wetted cross-section area | Area of the water slice across the channel: $A = B \cdot h$ | $\text{m}^2$ | $0.50 \cdot h$ |
| $Q$ | Discharge (flow rate) | Volume of water passing every second | $\text{m}^3/\text{s}$ | $4\text{–}34\text{ L/s} = 0.004\text{–}0.034$ |
| $V$ | Mean velocity | Average forward speed of the water: $V = Q / A$ | $\text{m/s}$ | $Q / (B h)$ |
| $g$ | Gravity | Gravitational acceleration | $\text{m/s}^2$ | $9.81\text{ m/s}^2$ |
| $P$ (or $z_w$) | Weir crest height | Height of the metal weir top above the flume floor | $\text{m}$ | $0.200\text{ m}$ |
| $H_u$ | Upstream head over crest | How high upstream water sits *above* the weir top: $H_u = z_U - z_w$ | $\text{m}$ | $\approx 0.09\text{ m}$ |
| $H_d$ | Downstream head over crest | How high downstream water sits *above* the weir top: $H_d = z_D - z_w$ | $\text{m}$ | $< 0$ (free) or $> 0$ (subm.) |
| $n$ | Manning's roughness | Wall/floor friction coefficient (smooth glass/steel $\approx 0.010\text{–}0.012$) | $\text{s/m}^{1/3}$ | $0.012$ |
| $\theta$ | Skew / obliquity angle | Angle of a diagonal weir relative to perpendicular flow | degrees | $30^\circ, 45^\circ, 60^\circ$ |
| $L_c$ | Actual crest length | Total length along the weir edge (for oblique: $L_c > B$) | $\text{m}$ | Geometry-specific |

---

### 3. The Core Equations & Hand-Worked Proofs

#### Equation 1: Froude Number ($Fr$) & Flow Regimes
$$Fr = \frac{V}{\sqrt{g h}}$$
- **Why it matters:** $\sqrt{g h}$ is the speed of a small surface ripple.
  - **$Fr < 1$ (Subcritical):** Water moves slower than ripples. Downstream tailwater **can** send pressure waves upstream and raise upstream depth.
  - **$Fr = 1$ (Critical):** Water speed equals wave speed. Flow passes through $Fr = 1$ near a weir crest (hydraulic control).
  - **$Fr > 1$ (Supercritical):** Water shoots faster than ripples (down the back of a weir). Downstream conditions **cannot** travel upstream unless a hydraulic jump forms.
- **Hand Check (`Q = 0.030 m³/s, B = 0.50 m, h = 0.25 m`):**
  $A = 0.50 \times 0.25 = 0.125\text{ m}^2 \;\Rightarrow\; V = 0.030 / 0.125 = 0.24\text{ m/s} \;\Rightarrow\; Fr = 0.24 / \sqrt{9.81 \times 0.25} = \mathbf{0.153} < 1$ (Subcritical).

#### Equation 2: Critical Depth ($y_c$) & Specific Energy ($E$)
$$y_c = \left(\frac{Q^2}{g B^2}\right)^{1/3}, \qquad E = h + \alpha\frac{V^2}{2g} = h + \alpha\frac{Q^2}{2g B^2 h^2}$$
- **Hand Check (`Q = 0.030, B = 0.50`):** $y_c = (0.0009 / (9.81 \times 0.25))^{1/3} = \mathbf{0.071594\text{ m}}$. At $h = y_c$, $Fr = 1.000000$ and $E_c = \frac{3}{2}y_c = 0.107391\text{ m}$.

#### Equation 3: Manning Friction Slope ($S_f$) & Normal Depth ($y_n$)
$$R_h = \frac{B h}{B + 2h}, \qquad S_f = \frac{n^2 Q |Q|}{A^2 R_h^{4/3}}$$
- **Why $Q|Q|$?** If water ever sloshes backward ($Q < 0$), friction must oppose the flow direction.
- **Important:** A horizontal flume ($S_0 = 0$) has **no** finite normal depth $y_n$ for $Q > 0$ (which is why `normal_depth.m` rejects $S_0 \le 0$).

#### Equation 4: Steady Gradually Varied Flow — Standard Step (`standard_step.m`)
$$z_{b1} + h_1 + \alpha\frac{Q^2}{2gA_1^2} = z_{b2} + h_2 + \alpha\frac{Q^2}{2gA_2^2} + \frac{S_{f1} + S_{f2}}{2}\Delta x$$
- **What it does:** Marches step-by-step from a known depth ($h_{\text{bc}}$) upstream (if subcritical) or downstream (if supercritical).
- **Limitation:** Cannot automatically jump across $Fr = 1$ or a hydraulic jump; requires splitting reaches at a control section.

#### Equation 5: 1D Saint-Venant Equations + HLL FVM (`shallow_water.m`)
$$\frac{\partial U}{\partial t} + \frac{\partial F(U)}{\partial x} = S(U), \quad U = \begin{bmatrix} A \\ Q \end{bmatrix}, \quad F(U) = \begin{bmatrix} Q \\ \frac{Q^2}{A} + \frac{g B h^2}{2} \end{bmatrix}, \quad S(U) = \begin{bmatrix} 0 \\ -gA\frac{\partial z_b}{\partial x} - gAS_f \end{bmatrix}$$
- **Hydrostatic Reconstruction (Audusse et al., 2004):** Already implemented in `shallow_water.m` so still water over uneven bed steps stays flat to machine precision ($\sim 10^{-17}\text{ m}$).
- **CFL Time-Step Stability:** $\Delta t \le \text{CFL}\,\frac{\Delta x}{\max(|V| + \sqrt{gh})}$ (use $\text{CFL} = 0.4 < 1$ so waves never skip a cell).

#### Equation 6: Control-Volume Momentum Balance Across an Internal Weir
Draw an imaginary box around the weir (upstream `-` to downstream `+`):
$$Q^- = Q^+ = Q_w, \qquad M^+ - M^- = F_{\text{structure}} + F_{\text{other}}, \qquad M = \frac{Q^2}{B h} + \frac{1}{2}g B h^2$$
- **Critical Thinking Rule:** You **cannot** independently invent (1) a discharge formula, (2) a separate head-loss formula, AND (3) a separate structural force $F_{\text{structure}}$—that overdetermines the system! Derive them together from one control volume.

---

### 4. How to Think Like a Scientist (5 Traps That Ruin Student Projects)
1. **Trap 1 — Circular Predictors:** Never train a formula to predict upstream head $h_u$ using $S_r = h_d / h_u$ as a direct input—because $h_u$ is the *unknown* you are trying to find! Put $S_r(h_u)$ inside an implicit equation $Q_{\text{model}}(h_u) - Q_{\text{known}} = 0$ and solve with `fzero`.
2. **Trap 2 — Datum-Dependent `CV_y`:** `std(z)/mean(z)` shrinks if you add `+10 m` to the datum. Always use the **datum-invariant** transverse metric $I_\perp(x) = \sigma_\eta(x) / \bar{h}(x)$ (depth above local bed), and use it **only post-hoc** to explain errors—never as an input predictor.
3. **Trap 3 — Conflated Mass Errors:** `flux_mass_err` ($|F_{\text{out}} - F_{\text{in}}|/Q_{\text{in}}$) is the finite-volume boundary flux balance; `outlet_q_err` ($|Q_{\text{end}} - Q_{\text{in}}|/Q_{\text{in}}$) is cell-center discharge mismatch. Always report both separately, plus `clip_vol` (any artificial water added by `max(h, 1e-6)`).
4. **Trap 4 — Data Leakage:** Never put 80% of `Weir 5` runs in training and 20% of `Weir 5` runs in testing. Hold out the **entire weir geometry** (Leave-One-Weir-Out, LOWO).
5. **Trap 5 — Mixing Modes:** Never compare a model that predicts $Q$ from $H_u$ (**Mode A: Rating Mode**) directly against one that predicts $H_u$ from $Q$ (**Mode B: Hydraulic Mode**) without converting to the exact same predicted quantity.

---

## PART B — EVIDENCE & PRIOR ART (WHY WE DO THE 6-WEEK GATE FIRST)

Before writing any "new" equation, read the PDFs/Markdown papers already converted in `F:\Weir\01_Theory\literature_review\`:

| Prior Paper | What It Already Did | What It Means for Us |
|---|---|---|
| **García-Alén et al. (2021)** (*Water* 13) | VAMONOS 194 tests (9 weirs); compared 2D SWE topography vs. two-branch IBC (`r = 0.67`). | Using VAMONOS alone is not novelty. Campaign 2 is **free-to-submerged** on **W3, W4, W9 only**! |
| **Wols et al. (2006)** (ICHE) | Split oblique flow into crest-normal ($V_n$) and crest-parallel ($V_t$); upstream energy + downstream momentum. | Cannot claim first oblique velocity decomposition or energy+momentum model. |
| **Kabiri-Samani et al. (2010)** (*JHR*) & **Borghei (2003, 2006)** | Oblique weir angle ($0^\circ\text{–}80^\circ$), effective length, submergence threshold. | A simple angle or $\cos\theta$ discharge multiplier is not novel. |
| **Yildiz & Uijttewaal (2025)** (*JHE* 151(4)) | Free-flowing compound weirs (48 cases); 1D lateral redistribution correction (`2.45%` mean error). | Cannot claim first 1D lateral-redistribution correction for compound weirs. |
| **Yildiz & Uijttewaal (2026)** (*JHE* 152(6)) | Submerged sharp-crested compound weirs (54 cases); 1D downstream momentum balance + correction $\psi$. | Closest JHE competitor. Note: **not** validated on broad/sloped crests. |
| **Azimi et al. (2013, 2014)** (*JIDE*) | Finite-crest weirs with upstream/downstream ramps (free & submerged). | Mandatory comparator for sloped VAMONOS geometries (`W4, W8, W9`). |
| **Felder & Chanson (2012)** (*JIDE*) & **Skokan (2026)** (*Water*) | Measured non-hydrostatic pressure/velocity over broad crests; 2D SWE submergence limits ($h_z/y_k$). | Hydrostatic limitations are already known; don't claim to discover them. |

---

## PART C — FULL 32-WEEK STEP-BY-STEP EXECUTION PLAN

```text
Weeks 1-2   [Gate 0]  Literature + 9 VAMONOS Geometries + baseline_matrix.csv
Weeks 2-4   [WP1]     194-Case DB + I_perp + Centreline Bias + Solver Audit
Weeks 4-6   [WP2]     Test Published Models (M0-M8) ──► GATE 1 (GO or PIVOT)
Weeks 7-9   [WP3]     Derive Model A → Model B → (Model C if evidence exists)
Weeks 10-12 [WP4]     Code crest_line.m + geometry_aware_closure.m + Unit Tests
Weeks 13-16 [WP5]     Full Verification (E0-E2, Sharp Step, 4-Grid GCI, CFL)
Weeks 16-20 [WP6]     LOWO Blind Validation (C1: 9 weirs; C2: W3/W4/W9) + 18 Maps
Weeks 19-23 [WP7]     (Optional) 3-4 OpenFOAM interIsoFoam CFD Mechanism Runs
Weeks 23-26 [WP8]     External Experimental Validation (Tingey/Kabiri/Borghei) + Freeze
Weeks 27-30 [Paper]   Write JHE Manuscript (ASCE Format, 300-DPI Figs, Data Statement)
Weeks 31-32 [Buffer]  Mock Peer Review, Clean LaTeX Compile & Submission
```

---

### WEEKS 1–2 (GATE 0): Literature, Geometry & Data Provenance Lock
**What to study:** Read `GarciaAlen_2021_Water_VAMONOS.md` (Sec. 2, Table 1, Appendices A1/A2), `yildiz-uijttewaal-2025-...md`, `yildiz-uijttewaal-2026-...md`, `Hydraulic behaviour of flow over an oblique weir.md`, and `Skokan_2026_Water_Applicability.md` in `01_Theory/literature_review/`.

**Exact tasks:**
1. **Git freeze:** Tag current repo as `baseline_pre_literature_revision`.
2. **Verify all 9 geometries** from `W1_Geometry.pdf`–`W9_Geometry.pdf` & `DrawWeir.m` into `02_Data/geometry_metadata.csv`:
   - `W1 Duckbill` (compound), `W2 DoubleRect` (compound), `W3 Rect` (frontal 3 mm plate), `W4 RectSlope` (frontal + `0.396 m` downstream ramp), `W5 Diag30`, `W6 Diag45`, `W7 Diag60` (oblique plates), `W8 Diag30Slope`, `W9 Diag45Slope` (oblique + sloped).
   - Record $P = 0.200\text{ m}$, $B = 0.50\text{ m}$, $\theta_c$, $L_c/B$, segment count $N_c$, and ramp ratios $L_u/P, L_d/P$.
3. **Lock `01_Theory/baseline_matrix.csv`:** Map each published model (`M0–M8`) to its applicable weirs (`N/A` where out-of-domain!).

**GATE 0 PASS / STOP:**
- **PASS:** Every VAMONOS weir has exact geometric descriptors; every published baseline has a written applicability decision; exact Campaign 1/2/3 source tables and uncertainty (`~1.3 mm` for Campaign 3) are documented.

---

### WEEKS 2–4 (WP1): VAMONOS 194-Case Database & Solver Forensic Audit
**What to build:**
1. **`02_Data/VAMONOS_194/vamonos_cases_194.csv`:** Transcribe **Campaign 1** (89 free-flow tests, all 9 weirs, $4\text{–}34\text{ L/s}$, Appendix A1) and **Campaign 2** (87 free-to-submerged tests, **W3, W4, W9 only**, $10, 20, 30\text{ L/s}$, Appendix A2). Keep raw units + normalized SI units; **never** substitute an outlet-gate setting for local weir tailwater without hydraulic reconstruction.
2. **Fix datum-invariant `I_perp` & check centreline vs. width-averaged upstream bias** across the 18 Campaign 3 maps (`raw X` = transverse `~48–450 mm`, `raw Y` = longitudinal `0–1156 mm`):
```matlab
% Run from F:\Weir after setup_project():
files = dir('02_Data/VAMONOS/Processed_data/Processed_data/*/W*Test*_Result.txt');
for k = 1:numel(files)
    t = read_vamonos_data(fullfile(files(k).folder, files(k).name));
    I_perp = mean(t.z_sec_std_m ./ max(t.z_sec_mean_m, 1e-6)); % bed zb = 0
    x_up = max(t.x_long_section_m);
    idx = abs(t.x_long_m - x_up) < 0.03;
    z_pts = t.z_mean_m(idx); y_pts = t.y_trans_m(idx);
    [~, jc] = min(abs(y_pts - 0.25));
    fprintf('%-40s | I_perp=%.4f | |CL-Mean|=%.2f mm\n', ...
        t.title, I_perp, abs(z_pts(jc) - mean(z_pts))*1000);
end
```
3. **Run existing solver audit in MATLAB:**
```matlab
cd('F:\Weir'); setup_project();
analytical_validation(); verify_gvf(); verify_sv(); grid_independence();
```

**WP1 PASS / STOP:**
- **PASS:** All 194 rows traceable; all 18 maps pass `Y=0` header assertion; lake-at-rest (smooth hump & sharp step) error $< 10^{-12}\text{ m}$ with `clip_vol == 0`; `flux_mass_err < 10^{-3}` reported separately from `outlet_q_err`.

---

### WEEKS 4–6 (WP2 + GATE 1): Reproduce Published Models (`M0–M8`) & Make GO/PIVOT Decision
**Models to run (strictly within each model's valid domain!):**
1. **`baseline_garcia_alen_ibc.m` (`M8a` — all 9 weirs with published dimensional $C_d$ in $\text{m}^{1/2}/\text{s}$):**
   $$r = \frac{z_D - z_b}{z_U - z_b}, \qquad Q = \begin{cases} C_d B (z_U - z_w)^{3/2}, & 0 < r < 0.67 \\ 2.6\,C_d B (z_D - z_w)(z_U - z_w)^{1/2}, & 0.67 \le r < 1 \end{cases}$$
```matlab
function [Q, regime, r] = baseline_garcia_alen_ibc(zU, zD, zb, zw, B, Cd)
    if zU <= zw, Q = 0.0; regime = 'dry'; r = 0.0; return; end
    r = max(0.0, (zD - zb) / max(zU - zb, 1e-9));
    if r < 0.67
        Q = Cd * B * (zU - zw)^(3/2); regime = 'free';
    elseif r < 1.0
        Q = 2.6 * Cd * B * max(0.0, zD - zw) * (zU - zw)^(1/2); regime = 'submerged';
    else
        Q = NaN; regime = 'out_of_range';
    end
end
```
2. **`wols_oblique_model.m` (`M3` — W5, W6, W7 straight oblique):** Decomposes $V$ into normal $V_n = V\cos\theta$ and tangential $V_t = V\sin\theta$, with $L_c = B/\cos\theta$.
3. **`Borghei (2003, 2006)` (`M1`) & `Kabiri-Samani (2010)` (`M2`):** Oblique sharp-crested (`W5–W7`).
4. **`Yildiz & Uijttewaal (2025, 2026)` (`M4–M5`):** `Weir 2 (DoubleRect)` only (`N/A` for diagonal/sloped).
5. **`Azimi et al. (2013, 2014)` (`M6–M7`):** Sloped/ramped geometries (`W4, W8, W9`) where ramp length matches.

**Mode B Comparison Loop (`08_Research/run_week4_5_baselines.m`):**
```matlab
% Solve implicitly for zU from known Q_exp and zD:
for k = 1:height(T)
    res = @(zU) baseline_garcia_alen_ibc(zU, T.zD_m(k), 0.0, T.P_m(k), 0.50, T.Cd(k)) - T.Q_m3s(k);
    zU_pred(k) = fzero(res, [T.P_m(k) + 0.005, T.P_m(k) + 1.0]);
    err_mm(k)  = (zU_pred(k) - T.zU_exp_m(k)) * 1000;
end
% Compute Bias = mean(err_mm), MAE = mean(abs(err_mm)), RMSE = sqrt(mean(err_mm.^2)) PER WEIR!
```

**GATE 1 (WEEK 6 GO / PIVOT DECISION — NO ARBITRARY ±10% CUTOFF!):**
- **GO to WP3 (Derive New Extension)** *only if ALL hold:*
  1. Published models (`M0–M8`) are implemented cleanly with their original parameters.
  2. One or more weir classes show a **persistent, repeatable bias** across multiple discharges.
  3. That bias **exceeds combined experimental + numerical + centerline-gauge uncertainty**.
  4. A plausible physical mechanism explains it using **only known pre-solve inputs**.
- **PIVOT (Benchmark / Applicability Paper):** If existing models already explain the data within uncertainty, **stop closure derivation** and write a rigorous benchmark/applicability paper (skip Weeks 7–12).

---

### WEEKS 7–9 (WP3, Conditional on GO): Derive the Minimal Geometry-Aware Closure
**Think physics first, code second!** Derive on paper in 3 staged steps:
1. **Model A (Uniform-Head Crest Integration):**
   $$Q_A = \int_{\Gamma_c} q_w\big(H_u,\; z_c(s),\; \mathbf{n}(s),\; G(s),\; \mathcal{R}\big)\,ds$$
   Tests how much of the error disappears simply by integrating along the true 3D crest path $\Gamma_c$.
2. **Model B (Oblique Velocity Decomposition):**
   $$\mathbf{V} = V_n\mathbf{n} + V_t\mathbf{t}$$
   Tests whether splitting normal vs. tangential flow removes remaining diagonal residuals.
3. **Model C (Lateral Interaction — ONLY if A & B fail AND evidence exists):**
   Never fit an arbitrary $\delta H_\perp(y)$ to 18 maps! Only add lateral coupling if SPIV/PIV data or a validated 3D CFD run proves the mechanism (e.g., colliding nappes in `Weir 1 Duckbill`).

**Paper-and-Pencil Limiting-Case Gate:**
- $\theta \to 0^\circ$ must recover the exact perpendicular rectangular weir.
- $P \to 0$ must recover smooth channel flow ($z_U \to z_D$, $F_{\text{structure}} \to 0$).
- $L_u, L_d \to 0$ must recover the sharp/vertical weir.
- $z_U \le z_w$ must return $Q = 0$ cleanly.

---

### WEEKS 10–12 (WP4): Modular MATLAB Coding & Unit Tests
**Implement one small file at a time:**
- `06_Weir_Models/crest_line.m`: Discretizes any VAMONOS weir planform (`x_c(y), z_c(y), n_vec, ds`) from `DrawWeir.m`.
- `06_Weir_Models/geometry_aware_closure.m`: Integrates `q_mid .* ds` along the crest (`Model A` + `Model B` terms).
- `07_Validation/test_limit_cases.m`: Automated `assert` tests for dry crest, straight-weir limit ($\theta=0$), oblique crest length, and zero-ramp limit.
- **Antigravity AI Safety Rule:** Never edit governing equations or physical constants without checking units, dimensions, and running `test_limit_cases()` + `verify_sv()` immediately after.

---

### WEEKS 13–16 (WP5): Full Numerical Verification & Mesh/Time-Step Study
Run `test_wp5_suite.m` covering:
- **Grid Independence (`4` systematically refined, geometry-aligned grids):** Compute full-profile $L_2$ norms $e_{12}, e_{23}, e_{34}$, observed order $p = \ln(e_{12}/e_{23})/\ln(2)$, and $\text{GCI}_{\text{fine}} = 1.25\,e_{23}/(2^p - 1)$ (only claim asymptotic convergence if $e_{23} < e_{12}$).
- **CFL Sensitivity:** Verify `CFL = 0.2, 0.4, 0.5` yield identical steady depths (`< 0.1 mm`).
- **Conservation & Admissibility:** `flux_mass_err < 10^-3`, `clip_vol == 0`, momentum jump residual checked, and passive energy loss $H_u \ge H_d$ verified.

---

### WEEKS 16–20 (WP6): Blind Calibration & Leave-One-Weir-Out (LOWO) Validation
**Code (`08_Research/geometry_transfer.m`):**
1. **Free-Flow Transfer (Campaign 1, 89 tests, all 9 weirs):** Calibrate global parameter(s) $\boldsymbol{\beta}$ via `fminsearch` on **8 weirs**, predict the **9th held-out weir blind**. Rotate all 9 folds and report **every weir's Bias, MAE, RMSE separately**.
2. **Submerged Transfer (Campaign 2, 87 tests, Weirs 3, 4, 9 only):** Train on 2 weirs, predict the 3rd. *(Never claim submerged transferability for all 9 weirs!)*
3. **Spatial Maps (Campaign 3, 18 maps):** Compare predicted 1D section-mean profiles against measured section means, and use $I_\perp$ post-hoc to explain why 1D misses local 2D surface tilt.

---

### WEEKS 19–26 (WP7–WP8): Optional 3D CFD, External Data & Canonical Freeze
- **WP7 (Optional Targeted 3D CFD — Weeks 19–23):** Run OpenFOAM `interIsoFoam` on 3–4 cases *only* if needed to inspect velocity/pressure/recirculation. Validate CFD against VAMONOS water levels first, and label it strictly as a *numerical reference* (not experimental validation).
- **WP8 (External Validation & Freeze — Weeks 23–26):** Test your **frozen** closure (zero retuning!) against external physical datasets already in `01_Theory/literature_review/`:
  - `Kabiri-Samani et al. (2010)` (`Hydraulic behaviour of flow over an oblique weir.md`)
  - `Borghei et al. (2003)` (`wame_2003_156_2_185.md`)
  - `Tingey (2011)` (`Discharge Coefficients of Oblique Weirs.md`, 54 oblique configs)
- **Single Canonical Run:** Tag Git `v1.0-submission` and generate **all** CSV tables and **all** 300-DPI figures from **one** master script.

---

### WEEKS 27–32: JHE (ASCE) Manuscript & Submission Buffer
- **ASCE Technical Paper Rules (verify live author center before submission):**
  - Max **30 double-spaced pages** (including references, figures, tables, captions).
  - **Abstract:** $\le 300$ words (only verified numbers!).
  - **Practical Applications:** $150\text{–}200$ words explaining how engineers embed the closure in coarse 1D river models.
  - **Data Availability Statement:** Link VAMONOS Zenodo DOI (`10.5281/zenodo.5062775`) + your GitHub code release.
- **Writing Order (Prevents False Claims):** Write Sections 3–4 (Data & Methods) $\to$ Sections 5–7 (Verification & Blind Validation) $\to$ Section 8–9 (Discussion & Practical Applications) $\to$ **Introduction, Literature Review, Abstract & Conclusions last**.
- **Fallback Journals (Decided after Week 6 / Week 20):** *Journal of Hydraulic Research* (applicability/experimental insight) or *Flow Measurement and Instrumentation* (rating curves).
