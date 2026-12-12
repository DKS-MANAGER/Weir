# 03_Wols_Oblique_Model — Wols et al. (2006) Oblique Weir Model

## 1. Purpose and Relevance to This Research

Wols et al. (2006) decomposed oblique flow into crest-normal and crest-tangential components. This model applies to VAMONOS W5–W7 and rules out claiming oblique velocity decomposition as novel.

## 2. Governing Equations

**Velocity decomposition:**
$$V_n = V\cos\theta, \quad V_t = V\sin\theta$$

**Crest length:**
$$L_c = B/\cos\theta$$

**Downstream momentum balance:**
Wols also proposed a downstream momentum balance for energy loss — exact equation requires full-text transcription (flagged in unresolved-equation register).

## 3. Angle Convention

$\theta$ is measured relative to the channel normal (perpendicular). If a paper defines $\theta$ relative to the channel axis, use $L_c = B/\sin\theta$ and $V_n = V\sin\theta$ instead.

## 4. Applicability

- Straight oblique sharp-crested weirs (W5, W6, W7).
- Free flow (primary); submerged treatment via downstream momentum (secondary).
- **NOT** applicable to compound (W1, W2), sloped (W4, W8, W9), or duckbill (W1) weirs.

## 5. Limitations

- Tangential velocity assumed unchanged.
- No lateral flow redistribution modeling.
- $C_d$ still empirical.
- Cannot claim novelty — published in 2006.

## 6. Connection to This Project

- `wols_oblique_model.m`: Implements the decomposition.
- `baseline_matrix.csv`: Maps Wols to W5, W6, W7 only.
- Model B builds on this formulation.

## 7. Key Takeaways

- Wols (2006) already published oblique velocity decomposition.
- Applies to W5–W7 only.
- Not novel — cannot claim as research contribution.