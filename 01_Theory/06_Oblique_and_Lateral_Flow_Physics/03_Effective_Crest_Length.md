# 03_Effective_Crest_Length — Effective Crest Length for Oblique Weirs

## 1. Purpose and Relevance to This Research

Effective crest length $L_c$ determines how much crest is available for discharge. For oblique weirs, $L_c = B/\cos\theta > B$. This geometric effect alone increases discharge capacity, but flow turning means discharge does not scale linearly with $L_c$ (Kabiri-Samani 2010).

## 2. Physical Background

A weir placed at an angle to the flow spans a longer distance across the channel than a perpendicular weir. The actual wetted crest length is $L_c = B/\cos\theta$. However, the flow approaching the crest is not normal to it, so the effective discharge is not simply proportional to $L_c$.

## 3. Definitions and Notation

| Symbol | Definition | SI Units | VAMONOS Values |
|---|---|---|---|
| $L_c$ | Actual crest length | $\text{m}$ | W5: 0.5774, W6: 0.7071, W7: 1.0000 |
| $B$ | Channel width | $\text{m}$ | 0.500 |
| $\theta$ | Oblique angle (relative to normal) | deg | 30°, 45°, 60° |
| $\Lambda_p$ | Crest length ratio $L_c/B$ | $-$ | 1.155, 1.414, 2.000 |

## 4. Governing Equations

**Geometric crest length:**
$$L_c = \frac{B}{\cos\theta}$$

**Crest length ratio:**
$$\Lambda_p = \frac{L_c}{B} = \frac{1}{\cos\theta}$$

**Naive discharge scaling (incorrect):**
$$Q \propto L_c \quad (\text{assumes discharge scales linearly with crest length})$$

**Kabiri-Samani (2010) finding:**
Discharge does NOT scale linearly with $L_c$ due to flow turning and side effects.

## 5. VAMONOS Values

| Weir | $\theta$ | $L_c = B/\cos\theta$ | $\Lambda_p = L_c/B$ |
|---|---|---|---|
| W5 | 30° | 0.5774 m | 1.1547 |
| W6 | 45° | 0.7071 m | 1.4142 |
| W7 | 60° | 1.0000 m | 2.0000 |

**Verification against `DrawWeir.m`:**
- W5: X = [893.7, 893.7, 605, 605], crest spans Y = 0 to 500 mm. Crest length = $\sqrt{(893.7-605)^2 + 0^2} = 288.7$ mm in X direction... Wait, `DrawWeir.m` uses X = longitudinal, Y = transverse. For oblique weir, crest runs diagonally across Y.
  
  W5 coordinates: X = [893.7, 893.7, 605, 605], Y = [0, 0, 500, 500]. This describes a plate spanning from X=893.7 at Y=0 to X=605 at Y=500. Crest length = $\sqrt{(893.7-605)^2 + (500-0)^2} = \sqrt{83225 + 250000} = \sqrt{333225} = 577.2$ mm = 0.5772 m. Matches $B/\cos 30° = 0.500/0.8660 = 0.5774$ m.

## 6. Limitations

- $L_c = B/\cos\theta$ assumes straight oblique weir with constant angle.
- For curved/downbill weirs (W1), $L_c$ must be computed by integration along the planform.
- Discharge does not scale linearly with $L_c$ — flow turning reduces effectiveness.

## 7. Connection to This Project

- `geometry_metadata.csv`: $L_c$ values for W5–W7 verified against `DrawWeir.m`.
- `wols_oblique_model.m`: Uses $L_c = B/\cos\theta$.
- Model A (proposed): Integrates $q_w(s)\,ds$ along true crest path — generalizes $L_c$ to arbitrary planforms.

## 8. References

- Kabiri-Samani et al. (2010). *JHR*.
- `DrawWeir.m` (VAMONOS ground truth).

## 9. Key Takeaways

- $L_c = B/\cos\theta$ for straight oblique weirs.
- $\Lambda_p = L_c/B$: W5=1.155, W6=1.414, W7=2.000.
- Discharge does NOT scale linearly with $L_c$ (flow turning).
- W1 duckbill requires integration along curved crest path.