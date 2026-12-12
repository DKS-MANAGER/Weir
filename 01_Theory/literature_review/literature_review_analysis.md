# Literature Review & Analysis (`01_Theory/literature_review/`)

**Converted Full-Text Markdown Files:**
- `GarciaAlen_2021_Water_VAMONOS.md` (18 pages, *Water* 13(16), 2152)
- `Skokan_2026_Water_Applicability.md` (29 pages, *Water* 18(21), 2725)

---

## 1. García-Alén et al. (2021) — *Modelling Weirs in Two-Dimensional Shallow Water Models*
- **Experimental Setup (VAMONOS):** $15\text{ m} \times 0.50\text{ m} \times 0.50\text{ m}$ horizontal ($S_0 = 0$) flume; 9 stainless-steel weir geometries ($P = 0.200\text{ m}$, $3\text{ mm}$ thick); 194 total tests across 3 campaigns:
  - **Campaign 1 (89 tests):** Free flow, all 9 weirs, $Q \approx 4\text{–}34\text{ L/s}$, centerline limnimeter.
  - **Campaign 2 (87 tests):** Free-to-submerged transitions, Weirs 3, 4, 9 only ($Q \approx 10, 20, 30\text{ L/s}$).
  - **Campaign 3 (18 tests):** Detailed 2D water-depth maps ($\sim 125$ points, central span $\approx 48\text{–}450\text{ mm}$), $Q \approx 30\text{ L/s}$, free & partially submerged.
- **2D SWE Findings:**
  - Topography representation (`MAE = 4.8–11.4 mm` in Campaign 1) tends to overestimate headwater depth.
  - Internal boundary condition (`r = (z_D - z_b)/(z_U - z_b)`, switching at `r = 0.67`, dimensional `Cd` e.g. `1.99` for W3, `2.13` for W4) gives `MAE = 0.4–2.4 mm` in Campaign 1 free flow, but degrades under submergence.
  - Skewed/compound geometries produce strong 2D/3D patterns that hydrostatic SWE struggles to reproduce locally.

---

## 2. Skokan et al. (2026) — *Applicability Limits for Using 2D Shallow-Water Models to Predict Discharge over Fixed-Crest Weirs*
- **Scope:** Evaluates when 2D hydrostatic SWE reliably predicts fixed-crest weir discharge under varying submergence.
- **Key Findings:**
  - Identifies configuration-specific transition ratios of downstream submergence depth to critical depth ($h_z / y_k \approx 0.70\text{–}0.77$ for Case A, $\approx 0.97$ for Case B).
  - Poorer predictions at lower submergence are linked to unresolved vertical contraction and non-hydrostatic pressure effects.
- **Implication for Our 1D Study:**
  - Confirms that hydrostatic-model limitations under submergence are already established in 2D; our 1D study must not claim to be the first to discover hydrostatic limitations, and should use $h_z / y_k$ as a non-circular submergence descriptor.

---

## 3. Competing 1D Baselines (Paywalled / Institutional Access)
- **Wols et al. (2006):** Decomposes oblique-weir flow into crest-normal and crest-parallel components with upstream energy + downstream momentum conservation.
- **Yildiz & Uijttewaal (2025, *JHE* 151(4)):** Free-flowing compound weirs (48 cases); 1D lateral redistribution correction from notch-discharge variance (`2.45%` mean deviation).
- **Yildiz & Uijttewaal (2026, *JHE* 152(6)):** Submerged sharp-crested compound weirs (54 cases); 1D downstream momentum balance + correction term (TU Delft embargo listed to 18 Feb 2027).

---

## 4. Synthesis & Research Gap
- **Gap:** Evaluate whether **Model A** (uniform-head crest integration) and **Model B** (Wols-type normal/tangential decomposition) explain the VAMONOS finite-crest, sloped, duckbill, and diagonal geometries—or leave persistent, geometry-dependent residuals exceeding combined measurement + numerical uncertainty.


---

## 5. Additional Converted Papers (`01_Theory/literature_review/`)
- **Yildiz & Uijttewaal (2025, *JHE* 151(4)):** `yildiz-uijttewaal-2025-...md` (13 pp) — Free-flowing compound weirs (48 cases); 1D lateral redistribution correction from notch-discharge variance (`2.45%` mean deviation).
- **Yildiz & Uijttewaal (2026, *JHE* 152(6)):** `yildiz-uijttewaal-2026-...md` (14 pp) — Submerged sharp-crested compound weirs (54 cases); 1D downstream momentum balance + correction term.
- **Kabiri-Samani et al. (2010, *JHR* 48(5)):** `Hydraulic behaviour of flow over an oblique weir.md` (6 pp) — Oblique weir angle, effective length, guide vanes, inclined aprons, and threshold submergence.
- **Borghei et al. (2003, *WAME* 156(2)):** `wame_2003_156_2_185.md` (7 pp) — Oblique rectangular sharp-crested weir experiments.
- **Tingey (2011, USU M.S. Thesis):** `Discharge Coefficients of Oblique Weirs.md` (63 pp) — 54 oblique-weir configurations (sharp, half-round, quarter-round crests) — candidate external validation dataset.
- **Azimi et al. (2012/2013, *JIDE* 139(1)):** `azimi-et-al-2012-...md` (9 pp) — Finite-crest weirs with upstream/downstream ramps.
- **Felder & Chanson (2012, *JIDE* 138(12)):** `felder-chanson-2012-...md` (7 pp) — Free-surface, velocity, and non-hydrostatic pressure distributions on broad-crested weirs.
- **Ali & Uijttewaal (2014, *HESS* 18):** `hess-18-1-2014.md` (14 pp) — 1D momentum-based expansion-loss/drag formulation for submerged oblique weir-like obstacles.
