# 03_Geometric_Similarity — Geometric Similarity

## 1. Purpose and Relevance to This Research

Geometric similarity ensures that model and prototype have the same shape at different scales. For VAMONOS, all weirs share $B = 0.50\text{ m}$ and $P = 0.200\text{ m}$ but differ in planform shape — geometric similarity does NOT hold across the 9 weir geometries.

## 2. Governing Ratios

**Geometric similarity requires:**
$$L_{r,1} = L_{r,2} = L_{r,3} = \text{constant scale factor}$$

**VAMONOS geometric descriptors:**
| Weir | $P/B$ | $L_c/B$ | $\theta$ | Similar to others? |
|---|---|---|---|---|
| W1 | 0.400 | 2.624 | 0° | No (duckbill) |
| W2 | 0.400 | 2.000 | 0° | No (compound) |
| W3 | 0.400 | 1.000 | 0° | Baseline |
| W4 | 0.400 | 1.000 | 0° | Same as W3 + ramp |
| W5 | 0.400 | 1.155 | 30° | No (oblique) |
| W6 | 0.400 | 1.414 | 45° | No (oblique) |
| W7 | 0.400 | 2.000 | 60° | No (oblique) |
| W8 | 0.400 | 1.155 | 30° | W5 + slope |
| W9 | 0.396 | 1.414 | 45° | W6 + slope |

## 3. Key Takeaways

- All weirs share $P/B = 0.4$ (except W9 at 0.396).
- $L_c/B$ ranges from 1.0 to 2.624.
- Geometric similarity does NOT hold across weir types — each is a distinct geometry.
- Leave-One-Weir-Out validation is appropriate (each weir is geometrically distinct).