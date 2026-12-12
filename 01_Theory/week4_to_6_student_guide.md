# Weeks 4–6 Step-by-Step Guide (Beginner-Friendly)

> **Goal of Weeks 4–6:** Before inventing any new equation, test the **existing published equations** on VAMONOS data using MATLAB, see where they succeed or fail, and make an honest **Go / No-Go** decision.

---

## 1. The Simple Physical Idea (No PhD Required)
Imagine water flowing down a rectangular flume (`B = 0.50 m` wide) toward a weir (`P = 0.20 m` tall):
- **Straight weir (`Weir 3`):** Water hits it head-on. Flow is 1D.
- **Diagonal / Duckbill weir (`Weirs 1, 5–9`):** The weir is angled. Water can both **go over** the crest and **slide sideways** along it.
- **Free vs. Submerged:**
  - *Free flow:* Downstream water is low; it doesn't affect upstream depth.
  - *Submerged flow:* Downstream water is high; it pushes back and raises upstream depth.

---

## 2. Week 4–5: The 3 Published Equations to Code

### Equation 1: García-Alén et al. (2021) — `baseline_garcia_alen_ibc.m`
**When to use:** All 9 weirs (uses each weir's published $C_d$).  
**Step 1:** Compute the bed-referenced submergence ratio:
$$r = \frac{z_D - z_b}{z_U - z_b}$$
where $z_U$ = upstream water level, $z_D$ = downstream water level, $z_b$ = bed level (`0`), $z_w$ = crest level (`0.20 m`).  
**Step 2:** Pick the branch:
- If $r < 0.67$ (free): $\quad Q = C_d B (z_U - z_w)^{3/2}$
- If $r \ge 0.67$ (submerged): $\quad Q = 2.6\,C_d B (z_D - z_w)(z_U - z_w)^{1/2}$

*(Note: $C_d$ here has units of $\text{m}^{1/2}/\text{s}$, e.g., `1.99` for Weir 3, `2.13` for Weir 4.)*

---

### Equation 2: Wols et al. (2006) — `wols_oblique_model.m`
**When to use:** Straight oblique weirs (`Weirs 5, 6, 7` at $30^\circ, 45^\circ, 60^\circ$).  
**Idea:** Split the approach velocity $V = Q / (B h_u)$ into two directions:
- **Parallel to the weir:** $V_t = V \sin\theta$ (assumed unchanged as water crosses).
- **Perpendicular (normal) to the weir:** $V_n = V \cos\theta$ (this is the part that actually goes *over* the weir along the longer crest length $L_c = B / \cos\theta$).

---

### Equation 3: Yildiz & Uijttewaal (2025, 2026)
**When to use:** **Only `Weir 2 (DoubleRect)`** (mark `N/A` for diagonal/sloped weirs).  
**Idea:** A compound weir has different crest heights/sections across the width, so lateral flow redistribution changes the effective discharge coefficient (2025) and downstream momentum balance (2026).

---

## 3. How to Write the MATLAB Comparison Script (`08_Research/run_week4_5_baselines.m`)

```matlab
% Skeleton for Weeks 4-5:
% 1. Load geometry_metadata.csv and your VAMONOS test table
% 2. For each test case (known Q, zD, geometry):
%    - Solve implicitly for upstream water level zU using fzero:
%        res = @(zU) baseline_garcia_alen_ibc(zU, zD, zb, zw, B, Cd) - Q;
%        zU_pred = fzero(res, [zw + 0.001, zw + 1.0]);
%    - Record error: err_mm = (zU_pred - zU_exp) * 1000;
% 3. Group errors by weir_id and campaign_id:
%    - Bias = mean(err_mm)
%    - MAE  = mean(abs(err_mm))
%    - RMSE = sqrt(mean(err_mm.^2))
```

---

## 4. Week 6: How to Make the Go / No-Go Decision
Look at your per-geometry `MAE` table from Weeks 4–5:
- **NO-GO (Pivot to Benchmark Paper):** If `baseline_garcia_alen_ibc` + `wols_oblique_model` already predict headwater within combined measurement + numerical uncertainty, **do not invent a new equation**. Publish a clean 1D applicability & benchmark paper.
- **GO (Derive New Planform Closure in WP4):** If you see a **persistent, geometry-dependent bias** across multiple discharges that existing models fail to explain (e.g., on `Weir 1 Duckbill` or `Weirs 8–9 DiagSlope`), then proceed to **Model A** (uniform-head crest integration) $\to$ **Model B** (oblique decomposition) $\to$ **Model C** (lateral interaction).
