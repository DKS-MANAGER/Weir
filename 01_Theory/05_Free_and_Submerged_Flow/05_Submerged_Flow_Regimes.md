# 05_Submerged_Flow_Regimes — Submerged Flow Regime Classification

## 1. Purpose and Relevance to This Research

Different submerged flow regimes have different flow physics (plunging nappe, surface jet, attached flow). This affects which discharge equation applies and how downstream water influences upstream headwater.

## 2. Physical Background

As downstream depth increases relative to crest height, the flow regime changes:
1. Free flow: nappe springs clear, atmospheric pressure below nappe.
2. Partially submerged: downstream above crest but nappe still separates.
3. Fully submerged: nappe completely drowned, jet-like behavior.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $H_d$ | Downstream head above crest | $\text{m}$ |
| $H_u$ | Upstream head above crest | $\text{m}$ |
| $S_r$ | Submergence ratio $H_d/H_u$ | $-$ |

## 4. Governing Equations

**Regime boundaries (approximate, weir-dependent):**
- Free flow: $H_d < 0$ (downstream below crest)
- Partially submerged: $0 < H_d < H_u$ and $r < 0.67$ (García-Alén)
- Submerged: $0.67 \le r < 1$ (García-Alén)
- Drowned: $r \ge 1$ (downstream level above upstream — no flow over crest)

## 5. Regime Characteristics

| Regime | Flow Pattern | Pressure Under Nappe | Discharge Control |
|---|---|---|---|
| Free | Nappe springs clear | Atmospheric | $H_u$ only |
| Partially submerged | Nappe touches downstream water | Transitional | $H_u$ dominant, $H_d$ secondary |
| Submerged | Jet-like, recirculation zone | Supra-atmospheric | $H_u$ and $H_d$ |

## 6. Limitations

- Regime boundaries are empirical and weir-specific.
- $r = 0.67$ threshold (García-Alén) is not universal.
- No velocity or pressure measurements in VAMONOS Campaign 2 to verify regime boundaries.

## 7. Connection to This Project

- Campaign 2 covers free-to-submerged transition on W3, W4, W9.
- `internal_weir.m` uses $r = 0.67$ threshold with `tanh` blend.
- Regime classification determines which branch of each model to apply.

## 8. Key Takeaways

- Free → partially submerged → fully submerged as downstream rises.
- $r = 0.67$ is García-Alén's empirical threshold.
- Regime determines model branch selection.
- No regime verification data in VAMONOS (no velocity/pressure).