# 07_Limits_of_Independent_Crest_Strip_Models — Limitations of Strip Integration

## 1. Purpose and Relevance to This Research

Independent crest strip integration (treating each weir segment as an independent 1D weir and summing discharges) is a common simplification. This document explains its limitations — critical for Model A (uniform-head crest integration) and for understanding why compound/oblique weirs need more sophisticated treatment.

## 2. Physical Background

The strip integration approach assumes:
$$Q = \int q_w(H_u, z_c(s))\,ds$$

This assumes each crest element discharges independently based on local head, with no lateral interaction between adjacent strips. This breaks down when:
- Flow turns laterally between strips.
- Nappes from adjacent segments collide.
- Downstream water depth varies laterally.
- Crest segments are at different elevations (compound weirs).

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $\Gamma_c$ | Crest centerline curve | $-$ |
| $s$ | Coordinate along crest | $\text{m}$ |
| $q_w(s)$ | Local unit discharge | $\text{m}^2/\text{s}$ |
| $H_u(s)$ | Local upstream head | $\text{m}$ |
| $z_c(s)$ | Local crest elevation | $\text{m}$ |

## 4. Governing Equations

**Independent strip integration:**
$$Q = \int_{\Gamma_c} C_d(s) H_u(s)^{3/2}\,ds$$

**Limitation:** Assumes $H_u(s)$ is uniform across all strips and no lateral flow between strips.

**Reality for compound/oblique weirs:**
- $H_u$ varies laterally due to approach flow nonuniformity.
- Flow redistributes between segments.
- Nappe interaction at segment boundaries.

## 5. Specific Limitations by Weir Type

| Weir Type | Strip Integration Valid? | Reason |
|---|---|---|
| W3 (Rect, perpendicular) | Yes | Uniform flow, single crest |
| W5–W7 (Oblique plate) | Partially | Need velocity decomposition first |
| W1 (Duckbill) | No | Curved planform, nappe collision |
| W2 (DoubleRect) | Partially | Two segments, lateral redistribution |
| W4, W8, W9 (Sloped) | Partially | Crest slope affects pressure distribution |

## 6. Connection to This Project

- Model A: Tests uniform-head crest integration ($H_u$ constant along crest).
- Model B: Adds oblique velocity decomposition.
- Model C: Lateral interaction — only if A & B fail AND evidence exists.
- `baseline_matrix.csv`: Maps strip-integration models appropriately.

## 7. Key Takeaways

- Strip integration assumes independent crest elements — invalid for compound/oblique weirs with lateral interaction.
- Model A tests how much error disappears with geometric integration alone.
- Lateral redistribution (Yildiz 2025) addresses this for compound weirs — already published.