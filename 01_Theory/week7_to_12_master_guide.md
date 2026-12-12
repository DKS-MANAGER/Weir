# Complete Zero-to-Hero Study & Execution Workbook (Weeks 7–12)

> **Prerequisite:** You finished **Weeks 1–6** ([week1_to_6_master_guide.md](file:///F:/Weir/01_Theory/week1_to_6_master_guide.md)) and got a **GO** at Week 6 (meaning published models left a repeatable, geometry-dependent error larger than combined measurement + numerical uncertainty).  
> *If you got **PIVOT** at Week 6:* skip deriving a new equation and go straight to tightening validation, plots, and writing the benchmark paper!

---

## Weeks 7–9: Derive the Math Before You Touch MATLAB (WP3)

### Concept 1: What Is a "Control Volume"? (1st-Year Explanation)
Draw an **imaginary transparent box** around the weir:
- **Left face (Upstream, `-`):** Water enters with discharge $Q^-$, depth $h^-$, and momentum $M^-$.
- **Right face (Downstream, `+`):** Water leaves with discharge $Q^+$, depth $h^+$, and momentum $M^+$.
- **Metal weir inside the box:** Pushes backward on the water with force $F_{\text{structure}}$.

Two simple laws apply to that box:
1. **Mass balance (no water disappears):**
   $$Q^- = Q^+ = Q_w$$
2. **Momentum balance (Newton's 2nd Law for water):**
   $$M^+ - M^- = F_{\text{structure}} + F_{\text{other}}$$
   where for a rectangular channel of width $B$:
   $$M = \frac{Q^2}{B h} + \frac{1}{2} g B h^2$$
   *(First term = moving momentum; second term = water pressure pushing on the box face.)*

> **Golden Rule:** Never invent all three (`Q_w`, a separate head-loss formula, AND a separate `F_structure`) independently—they will contradict each other! Always derive them together.

---

### Concept 2: Build the Closure in 3 Small Steps (Not One Giant Formula!)

#### Step 1 — Model A: Uniform-Head Crest Integration
Pretend the water level $H_u$ is flat across the tank width just upstream of the weir. Split the metal crest line into tiny strips of length $ds$ along the actual shape:
$$Q_A = \int_{\Gamma_c} q_w\big(H_u,\; z_c(s),\; \mathbf{n}(s),\; G(s),\; \mathcal{R}\big)\,ds$$
- **What this tests:** How much of the weir's behaviour is explained *purely* by its longer/curved crest shape and local slope?

#### Step 2 — Model B: Oblique Velocity Decomposition
If Model A still misses on diagonal weirs (`Weirs 5, 6, 7`), split the approach velocity $\mathbf{V}$ into:
- **Normal to the crest ($V_n$):** Crosses the crest and enters the weir energy/discharge law.
- **Parallel to the crest ($V_t$):** Slides sideways along the crest (conserved in the simplest Wols-type model).

#### Step 3 — Model C: Lateral Interaction (ONLY If A & B Still Fail!)
A 1D model has no sideways momentum equation—so **never** invent a random $\delta H_\perp(y)$ fudge factor! Only add a lateral-interaction term if:
- Models A and B still leave a clear, repeatable error (e.g., on `Duckbill` or `DoubleRect`), **AND**
- External velocity data (SPIV/PIV/ADV) or a validated 3D CFD simulation confirms the physical mechanism (e.g., colliding nappes in the middle of a duckbill weir).

---

### Concept 3: Limiting-Case Checks (The "Sanity Test" Every New Equation Must Pass!)
Before writing a single line of solver code, plug simple numbers into your new equation **on paper**:
1. **Straight-weir limit ($\theta = 0^\circ$):** Does your new formula collapse back into the standard perpendicular rectangular weir equation? *(If not, your math has a bug!)*
2. **Zero-height limit ($P \to 0$):** If the weir disappears, does $z_U \to z_D$ and $F_{\text{structure}} \to 0$?
3. **Zero-ramp limit ($L_u = L_d = 0$):** Does a sloped weir smoothly reduce to a sharp/vertical weir?
4. **Dry limit ($z_U \le z_w$):** Does $Q_w = 0$ with no `NaN` or division by zero?

**Weeks 7–9 Done Check:**
- [ ] One-page control-volume derivation note written and checked for units on every term.
- [ ] All 4 limiting cases pass on paper.
- [ ] Minimum number of physical parameters listed (no random extra fitting knobs!).

---

## Weeks 10–12: Turn Your Math into Clean, Tested MATLAB Code (WP4)

### Build Only 3 Small Modules First (One at a Time!)

#### Module 1: `06_Weir_Models/crest_line.m` (Describes the Weir Shape)
Breaks any weir into $N$ tiny straight strips along its crest so MATLAB can integrate it numerically with `trapz`:
```matlab
function [s, x_c, z_c, n_vec, ds] = crest_line(weir_id, B, P, N)
% CREST_LINE Return N discretized crest points along a VAMONOS weir planform.
    y = linspace(0, B, N);
    switch weir_id
        case 3 % Rectangular perpendicular
            x_c = 0.395 * ones(size(y));
            z_c = P * ones(size(y));
            theta = 0;
        case 5 % Diagonal 30 deg
            theta = deg2rad(30);
            x_c = 0.306 + y * tan(theta);
            z_c = P * ones(size(y));
        otherwise
            error('Add geometry vertices for weir_id=%d from DrawWeir.m', weir_id);
    end
    ds = hypot(diff(x_c), diff(y));
    s = [0, cumsum(ds)];
    n_vec = repmat([cos(theta), -sin(theta)], N, 1);
end
```

#### Module 2: `06_Weir_Models/geometry_aware_closure.m` (Model A Integration)
Integrates unit discharge `q_w` along the crest strips using `sum(q_strip .* ds)`:
```matlab
function Q = geometry_aware_closure(zU, zD, zb, weir_id, B, P, Cd_n)
% GEOMETRY_AWARE_CLOSURE Model A: uniform-head crest-line integration.
    if zU <= P
        Q = 0.0; return;
    end
    [~, ~, z_c, ~, ds] = crest_line(weir_id, B, P, 200);
    z_mid = 0.5 * (z_c(1:end-1) + z_c(2:end));
    r = max(0.0, (zD - zb) / max(zU - zb, 1e-9));

    if r < 0.67
        q_mid = Cd_n .* max(0.0, zU - z_mid).^(3/2);
    elseif r < 1.0
        q_mid = 2.6 * Cd_n .* max(0.0, zD - z_mid) .* max(0.0, zU - z_mid).^(1/2);
    else
        q_mid = zeros(size(z_mid));
    end
    Q = sum(q_mid .* ds);
end
```

#### Module 3: `07_Validation/test_limit_cases.m` (Automated Unit Tests!)
Run this **every time** you change an equation:
```matlab
function test_limit_cases()
    setup_project();
    B = 0.50; P = 0.20; zb = 0.0; Cd = 1.99;

    % Test 1: Dry crest gives Q = 0
    assert(geometry_aware_closure(0.18, 0.10, zb, 3, B, P, Cd) == 0, 'Dry test failed');

    % Test 2: Straight weir (weir_id=3) matches Garcia-Alen sharp baseline exactly
    Q_new  = geometry_aware_closure(0.293, 0.153, zb, 3, B, P, Cd);
    Q_base = baseline_garcia_alen_ibc(0.293, 0.153, zb, P, B, Cd);
    assert(abs(Q_new - Q_base) < 1e-10, 'Straight-weir limit failed');

    % Test 3: Oblique crest (weir_id=5) is longer than straight crest at same head
    Q_diag = geometry_aware_closure(0.293, 0.153, zb, 5, B, P, Cd);
    assert(Q_diag > Q_new, 'Oblique crest length check failed');

    fprintf('ALL WEEK 10-12 LIMIT TESTS PASSED (Q_rect=%.5f, Q_diag30=%.5f m3/s)\n', Q_new, Q_diag);
end
```

---

### Safe Workflow When Using Antigravity AI
1. **One file at a time:** Never ask the AI to rewrite the whole solver in one shot.
2. **You own the physics:** Check units, signs, and limiting cases yourself before accepting any code.
3. **Always run `test_limit_cases()` + `verify_sv()`** after every edit.
4. **Commit small, working checkpoints** to Git (e.g., `"WP4: add crest_line and Model A integration"`).

### Weeks 10–12 Done Check
- [ ] `crest_line.m` matches the exact `DrawWeir.m` coordinates for all applicable weirs.
- [ ] `geometry_aware_closure.m` passes all 3 limiting-case assertions in `test_limit_cases.m`.
- [ ] Git commit tagged before moving to Weeks 13–16 (full numerical verification & grid/CFL study).
