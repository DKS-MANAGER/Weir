# Complete Zero-to-Hero Study & Execution Workbook (Weeks 1–6)

> **Promise of this guide:** Assume you are a **1st-year college student** who has *never* taken Fluid Mechanics, *never* used Finite Volume Methods, and barely knows MATLAB. If you follow this guide week by week—reading the short explanations, doing the hand-calculation checks, and running the exact MATLAB code provided—you will **understand the physics, master the equations, and complete Weeks 1–6 of the VAMONOS Weir Project**.

---

## Before You Start: The 5-Minute Big Picture

### What is this project actually trying to do?
In a lab in Spain, researchers built a long rectangular glass-sided water tank (**flume**: `15 m` long, `0.50 m` wide, flat floor). Inside it, they placed **9 different metal barriers (weirs)**, each `0.20 m` tall and `3 mm` thick—some straight, some slanted at $30^\circ, 45^\circ, 60^\circ$, some shaped like a duckbill, some with a ramp.

They pumped water through the tank and measured **how high the water got**.

A **1D computer model** (MATLAB) pretends the water only varies along the length of the tank ($x$), ignoring sideways differences ($y$). It is **super fast** (milliseconds), whereas a full 3D simulation takes hours.

**Our real question (Weeks 1–6):**
> *Do existing published 1D equations already predict the lab measurements accurately enough? Or do they fail in a systematic way on slanted/complex weirs—giving us a real scientific reason to invent a better equation?*

---

## Part 0: Learn All the Physics & Math Words First (No Jargon Left Behind)

| Symbol | Name | Plain-English Meaning | Units | Example in VAMONOS |
|---|---|---|---|---|
| $B$ | Channel width | How wide the tank is, wall to wall | $\text{m}$ | $0.50\text{ m}$ |
| $z_b$ | Bed elevation | Height of the tank floor above a reference line (datum) | $\text{m}$ | $0\text{ m}$ (flat floor) |
| $h$ (or $y$) | Water depth | Thickness of the water from floor to water surface | $\text{m}$ | $0.29\text{ m}$ |
| $\eta$ (or $z$) | Water-surface elevation | Total height of the water surface: $\eta = z_b + h$ | $\text{m}$ | $0 + 0.29 = 0.29\text{ m}$ |
| $A$ | Flow area | Cross-section area of water: $A = B \times h$ | $\text{m}^2$ | $0.50 \times 0.29 = 0.145\text{ m}^2$ |
| $Q$ | Discharge (flow rate) | Volume of water passing every second | $\text{m}^3/\text{s}$ | $30\text{ L/s} = 0.030\text{ m}^3/\text{s}$ |
| $V$ | Mean velocity | Average speed of water: $V = Q / A$ | $\text{m/s}$ | $0.030 / 0.145 = 0.207\text{ m/s}$ |
| $g$ | Gravity | Acceleration due to gravity | $\text{m/s}^2$ | $9.81\text{ m/s}^2$ |
| $P$ (or $z_w$) | Weir height | Height of the metal barrier above the floor | $\text{m}$ | $0.200\text{ m}$ |
| $H_u$ | Head over crest | How high upstream water rises *above the top of the weir*: $H_u = z_U - P$ | $\text{m}$ | $0.293 - 0.200 = 0.093\text{ m}$ |
| $n$ | Manning's roughness | How "rough" the walls/floor are (glass is smooth $\approx 0.010\text{–}0.012$) | $\text{s/m}^{1/3}$ | $0.012$ |

### Three Key Formulas (With Hand-Worked Examples!)

#### 1. Froude Number ($Fr$) — "Is the water calm or shooting fast?"
$$Fr = \frac{V}{\sqrt{g h}}$$
- **If $Fr < 1$ (Subcritical):** Calm, deep, slow water. If you drop a pebble, ripples travel *upstream*. Downstream water **can** push back and raise upstream water.
- **If $Fr = 1$ (Critical):** Water speed equals wave speed. This happens near the top of a weir and controls the flow.
- **If $Fr > 1$ (Supercritical):** Fast, shallow, shooting water (like on the downhill side of a weir). Ripples are swept downstream—downstream water **cannot** affect upstream water.

**Hand check (`Q = 0.030 m³/s, B = 0.50 m, h = 0.25 m`):**
1. $A = 0.50 \times 0.25 = 0.125\text{ m}^2$
2. $V = 0.030 / 0.125 = 0.24\text{ m/s}$
3. $\sqrt{gh} = \sqrt{9.81 \times 0.25} = \sqrt{2.4525} = 1.566\text{ m/s}$
4. $Fr = 0.24 / 1.566 = \mathbf{0.153}$ ($< 1$, so **calm / subcritical**!).

#### 2. Critical Depth ($y_c$) — "What depth makes $Fr = 1$?"
$$y_c = \left(\frac{Q^2}{g B^2}\right)^{1/3}$$
**Hand check (`Q = 0.030 m³/s, B = 0.50 m`):**
1. $Q^2 = 0.0009$, $g B^2 = 9.81 \times 0.25 = 2.4525$
2. $Q^2 / (g B^2) = 0.0003670$
3. $y_c = (0.0003670)^{1/3} = \mathbf{0.0716\text{ m}}$ (`7.16 cm`).

#### 3. Specific Energy ($E$) — "Height energy + Speed energy"
$$E = h + \frac{V^2}{2g}$$
When water climbs up and speeds up over a weir, height energy ($h$) trades into speed energy ($V^2/2g$).

### Free Flow vs. Submerged Flow
- **Free flow:** Downstream water is low enough that it does **not** interfere with the top of the weir. Only the *upstream* water level decides how much flow passes.
- **Submerged (drowned) flow:** Downstream water rises high enough to push back over the weir crest, slowing the flow and pushing the *upstream* water level higher.

---

## Week 1 — Understand the Papers & Classify All 9 Weirs

### What to Study (Already in `F:\Weir\01_Theory\literature_review\`)
1. **`GarciaAlen_2021_Water_VAMONOS.md`:** Read the **Abstract**, **Section 2 (Experimental Setup)**, and **Table 1** (the 3 campaigns).
   - *Takeaway:* 194 total tests = **Campaign 1** (89 free-flow tests, all 9 weirs, $4\text{–}34\text{ L/s}$) + **Campaign 2** (87 free-to-submerged tests, **Weirs 3, 4, 9 only**) + **Campaign 3** (18 detailed 2D water-depth maps at $\sim 30\text{ L/s}$).
2. **`yildiz-uijttewaal-2025-...md` & `yildiz-uijttewaal-2026-...md`:** Read the **Abstract** and **Conclusions**.
   - *Takeaway:* Compound-weir 1D lateral-redistribution (2025) and submerged momentum-balance (2026) models already exist in *JHE*! We must test against them, not claim to have invented them.
3. **`Hydraulic behaviour of flow over an oblique weir.md` (Kabiri-Samani 2010):** Read the **Abstract** and **Introduction**.
   - *Takeaway:* Angling a weir makes its crest longer ($L_c > B$), but flow turning and side effects mean you can't just assume discharge scales linearly with $L_c$.
4. **`Skokan_2026_Water_Applicability.md`:** Read the **Abstract** and **Conclusions**.
   - *Takeaway:* Hydrostatic 2D SWE limits under submergence are already studied; use downstream depth relative to critical depth ($h_z / y_k$) as a non-circular submergence descriptor.

### What to Do in `F:\Weir\`
1. **Check `02_Data/geometry_metadata.csv`** against the drawings in `02_Data/VAMONOS/Processed_data/Processed_data/Weir*/W*_Geometry.pdf`. Make sure every weir has:
   - `P_m = 0.200`, `B_m = 0.500`, crest angle `theta_c_deg`, crest length `Lc_m`, `Lambda_p = Lc/B`, and ramp lengths `L_up_m, L_down_m`.
2. **Check `01_Theory/baseline_matrix.csv`:** Confirm which published model applies to which weir (mark `N/A` when a model doesn't fit that shape!).
3. **Freeze a Git checkpoint:**
   - Remember: in GitHub Desktop (or terminal), tag/commit your starting state as `baseline_pre_literature_revision` so you can always prove what changed.

### Week 1 Done Check
- [ ] You can explain in 2 sentences the difference between Campaign 1, 2, and 3.
- [ ] You know why we cannot claim *"first 1D oblique/compound momentum model"* (Wols 2006 + Yildiz 2025/2026 already exist).
- [ ] `geometry_metadata.csv` and `baseline_matrix.csv` are verified.

---

## Week 2 — Build the Clean Dataset & Fix the Sideways-Variation Metric

### Why You Must Understand "Datum" and `I_perp`
Suppose at one location along the tank, the 8 sideways water measurements are `[0.290, 0.292, 0.294, ...]` m:
- **Standard deviation ($\sigma_\eta$):** How spread out the water surface is across the width (in meters).
- **Mean water depth above the floor ($\bar{h}$):** Average depth above $z_b = 0$.
- **Datum-invariant transverse index:**
  $$I_\perp(x) = \frac{\sigma_\eta(x)}{\bar{h}(x)}$$
  - Why better than old `CV_y = std(z)/mean(z)`? If someone measures height from sea level (`100 m`) instead of the tank floor (`0 m`), `mean(z)` becomes `100.29 m` and `CV_y` shrinks to almost zero! Dividing by **depth above the floor** ($\bar{h}$) fixes that bug.

### What to Do in `F:\Weir\`
1. **Transcribe Campaigns 1 & 2** from **Appendix Tables A1 and A2** of `GarciaAlen_2021_Water_VAMONOS.md` into `02_Data/VAMONOS_194/vamonos_cases_194.csv` with columns:
   - `case_id, campaign_id, weir_id, Q_m3s, Hu_exp_m, Hd_bc_m, regime, source_table`
   - *Rule:* Never silently treat a distant outlet gate level as the local tailwater depth right behind the weir.
2. **Double-check Coordinate Axes in Campaign 3 (18 maps):**
   - `raw X-axis` = **transverse** (`~48–450 mm`, central span across the 500 mm flume — NOT touching the sidewalls!).
   - `raw Y-axis` = **longitudinal** (`0 mm` = **downstream**, `~1156 mm` = **upstream**).
   - Model flow goes left-to-right (`x = 0` upstream → `x = 1.2 m` downstream), so **`x_model = 1.2 - raw_Y_m`**.
3. **Check Centreline vs. Width-Averaged Bias (`|η_centreline - η̄|`):**
   - Campaigns 1 & 2 measured along the **centerline** (`X ≈ 250 mm`), whereas 1D models predict the **width average**.
   - Run this quick MATLAB snippet to measure that difference on all 18 Campaign 3 maps:
   ```matlab
   setup_project();
   files = dir('02_Data/VAMONOS/Processed_data/Processed_data/*/W*Test*_Result.txt');
   for k = 1:numel(files)
       t = read_vamonos_data(fullfile(files(k).folder, files(k).name));
       x_up = max(t.x_long_section_m);                 % most upstream station
       idx_sec = abs(t.x_long_m - x_up) < 0.03;        % points at that section
       eta_mean = mean(t.z_mean_m(idx_sec));
       [~, jc] = min(abs(t.y_trans_m(idx_sec) - 0.25));% closest to centerline
       z_pts = t.z_mean_m(idx_sec);
       eta_cl = z_pts(jc);
       fprintf('%-42s | |cl - mean| = %.2f mm\n', t.title, abs(eta_cl - eta_mean)*1000);
   end
   ```

### Week 2 Done Check
- [ ] You understand why `raw Y` is longitudinal and `raw X` is transverse.
- [ ] `vamonos_cases_194.csv` has Campaign 1 (89 rows) and Campaign 2 (87 rows) separated cleanly.
- [ ] You recorded the centerline-vs-width-averaged upstream bias for all 18 maps.

---

## Week 3 — Audit the Existing MATLAB Solvers (Trust, But Verify!)

### Learn What "Verification" Means (vs. "Validation")
- **Verification:** *"Did I code the math correctly?"* (Compare MATLAB against exact hand formulas, like `yc = 0.0716 m` and still water staying flat!).
- **Validation:** *"Does the math match the real lab tank?"* (Compare MATLAB against VAMONOS data!).

### Learn the Two Mass-Error Numbers in `shallow_water.m`
1. **`flux_mass_err`:** $|F_{\text{out}} - F_{\text{in}}| / Q_{\text{in}}$ — actual water volume entering vs. leaving the tank per second. **Target: `< 1e-3` (0.1%).**
2. **`outlet_q_err`:** $|Q_{\text{end}} - Q_{\text{in}}| / Q_{\text{in}}$ — discharge at the last cell center vs. inlet. **Never call this the same as `flux_mass_err`!**

### Run Your Week 3 Verification Suite in MATLAB
Open MATLAB, set folder to `F:\Weir`, and run:
```matlab
cd('F:\Weir');
setup_project();
analytical_validation();   % E0: Checks yc = 0.071594 m & yn = 0.121060 m
verify_gvf();              % E1: Checks Standard Step Method
verify_sv();               % E2: Checks smooth-hump & sharp-step lake-at-rest!
grid_independence();       % E8: Full-profile L2 convergence on Weir 4
```

### What You Should See (Pass Criteria)
- `E0 PASSED`: `yc = 0.071594 m`, `Frc = 1.000000`, `yn = 0.121060 m`
- `E1 PASSED`: Uniform max error $\approx 10^{-16}\text{ m}$
- `WP0 E2 PASSED`: Smooth-hump & discontinuous-step lake-at-rest error $< 10^{-12}\text{ m}$, `clip_vol = 0`
- `grid_independence()`: Check how much the full water-surface profile changes as `dx` halves (`0.020 -> 0.010 -> 0.005 m`).

---

## Weeks 4–5 — Code & Compare the Published 1D Models (`M0–M8`)

> **Golden Rule:** Before you try to invent a new equation, you **must** test the best existing equations fairly!

### Model 1 (`M8a`): García-Alén et al. (2021) Sharp Piecewise IBC
**File:** `06_Weir_Models/baseline_garcia_alen_ibc.m`  
*(Fix your broken file by replacing its entire content with the clean MATLAB code below!)*

**The Math:**
1. Compute bed-referenced submergence ratio:
   $$r = \frac{z_D - z_b}{z_U - z_b}$$
2. Pick the sharp branch (no `tanh` smoothing!):
   - Free ($0 < r < 0.67$): $Q = C_d B (z_U - z_w)^{3/2}$
   - Submerged ($0.67 \le r < 1$): $Q = 2.6\,C_d B (z_D - z_w)(z_U - z_w)^{1/2}$
   *(Note: $C_d$ here has units of $\text{m}^{1/2}/\text{s}$ — e.g., `1.99` for Weir 3, `2.13` for Weir 4.)*

```matlab
function [Q, regime, r] = baseline_garcia_alen_ibc(zU, zD, zb, zw, B, Cd)
% BASELINE_GARCIA_ALEN_IBC Exact sharp piecewise Garcia-Alen et al. (2021) law.
%   Cd has SI units of m^(1/2)/s (e.g., 1.99 for Weir 3, 2.13 for Weir 4).
    if zU <= zw
        Q = 0.0; regime = 'dry'; r = 0.0; return;
    end
    r = max(0.0, (zD - zb) / max(zU - zb, 1e-9));
    if r < 0.67
        Q = Cd * B * (zU - zw)^(3/2);
        regime = 'free';
    elseif r < 1.0
        Q = 2.6 * Cd * B * max(0.0, zD - zw) * (zU - zw)^(1/2);
        regime = 'submerged';
    else
        Q = NaN; regime = 'out_of_range';
    end
end
```

**Hand check (`zU = 0.293 m, zD = 0.153 m, zb = 0, zw = 0.200 m, B = 0.50 m, Cd = 1.99`):**
1. $r = 0.153 / 0.293 = 0.522 < 0.67 \implies$ **free flow**.
2. $z_U - z_w = 0.093\text{ m}$, $(0.093)^{3/2} = 0.02836$.
3. $Q = 1.99 \times 0.50 \times 0.02836 = \mathbf{0.0282\text{ m}^3/\text{s}}$ (`28.2 L/s`, very close to W3Test1's measured `29.1 L/s`!).

---

### Model 2 (`M3`): Wols et al. (2006) Oblique Velocity Decomposition
**File:** `06_Weir_Models/wols_oblique_model.m`  
**Who it applies to:** Straight diagonal weirs (**Weirs 5, 6, 7** at $\theta = 30^\circ, 45^\circ, 60^\circ$).

**Plain-English Idea:** When water hits a slanted wall at angle $\theta$:
- Part of its velocity runs **straight into** the crest ($V_n = V \cos\theta$) and climbs *over* it.
- Part of its velocity slides **sideways along** the crest ($V_t = V \sin\theta$) and stays roughly unchanged.
- Because the weir is slanted, its actual crest length is **longer** than the channel width: $L_c = B / \cos\theta$.

```matlab
function [Vn, Vt, Lc] = wols_oblique_decompose(Q, B, hu, theta_deg)
% WOLS_OBLIQUE_DECOMPOSE Crest-normal and crest-parallel approach velocity.
    theta = deg2rad(theta_deg);
    V = Q / max(B * hu, 1e-9);
    Vn = V * cos(theta);
    Vt = V * sin(theta);
    Lc = B / max(cos(theta), 1e-6);
end
```

---

### Model 3 (`M4–M5`): Yildiz & Uijttewaal (2025, 2026) — **Weir 2 Only**
- **2025 (Free flow):** Compound multi-notch weirs (lateral redistribution correction).
- **2026 (Submerged flow):** Downstream momentum balance with correction $\psi$.
- Mark **`N/A`** for diagonal and sloped weirs (`Weirs 4–9`) so you never compare a model outside its valid domain!

---

### How to Predict Upstream Water Level (`Mode B`) Using `fzero`
In MATLAB, `fzero` finds the number `zU` that makes a function equal zero. For example, if you know `Q_exp = 0.02907` and `zD = 0.15284`:
```matlab
res = @(zU) baseline_garcia_alen_ibc(zU, 0.15284, 0.0, 0.200, 0.50, 1.99) - 0.02907;
zU_pred = fzero(res, [0.205, 0.500]);   % bracket around realistic upstream height
err_mm  = (zU_pred - 0.29314) * 1000;   % compare with measured upstream level
fprintf('Predicted zU = %.4f m | Error = %+.2f mm\n', zU_pred, err_mm);
```

### Error Metrics You Must Compute (For Each Weir Separately!)
For every weir and regime, compute:
- **Bias (mm):** `mean(zU_pred - zU_exp) * 1000` (positive = model predicts *too high*, negative = *too low*).
- **MAE (mm):** `mean(abs(zU_pred - zU_exp)) * 1000` (average miss distance).
- **RMSE (mm):** `sqrt(mean((zU_pred - zU_exp).^2)) * 1000` (punishes big misses).

---

## Week 6 — The Scientific GO / PIVOT Decision

Put all your Week 4–5 results into **one table** (`published_model_comparison.csv`) grouped by **Weir** and **Regime (Free vs. Submerged)**, then ask **one honest question**:

> **Does any existing published model already predict the measurements within the combined measurement + numerical uncertainty?**

- **Decision = GO (Derive a New Closure in Weeks 7–9):**
  - *Only if* you see a **persistent, repeatable bias** in one or more geometry classes (e.g., Duckbill `W1`, Diagonal-Sloped `W8–W9`) that **exceeds** the combined measurement + numerical uncertainty across multiple discharges, AND you can point to a **real physical reason** (not just noise!).
- **Decision = PIVOT (Publish a Rigorous Benchmark / Applicability Paper):**
  - *If* the published models (`García-Alén`, `Borghei`, `Kabiri-Samani`, `Wols`, `Azimi`, `Yildiz`) already explain the VAMONOS data within uncertainty—**do not force a fake new equation.** A clean, honest benchmark paper is stronger science than an overfitted formula.
