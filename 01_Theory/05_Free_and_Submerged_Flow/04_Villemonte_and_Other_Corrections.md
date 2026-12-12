# 04_Villemonte_and_Other_Corrections — Submergence Corrections

## 1. Purpose and Relevance to This Research

Villemonte correction and other empirical submergence corrections adjust free-flow discharge for submerged conditions. These are relevant for comparing against García-Alén's submerged branch and Yildiz 2026 momentum balance.

## 2. Physical Background

Submergence reduces the effective head driving flow over the weir. Empirical corrections multiply the free-flow discharge by a submergence factor $\phi(S_r) < 1$.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $\phi(S_r)$ | Submergence correction factor | $-$ |
| $Q_{\text{sub}}$ | Submerged discharge | $\text{m}^3/\text{s}$ |
| $Q_{\text{free}}$ | Free-flow discharge | $\text{m}^3/\text{s}$ |
| $S_r$ | Submergence ratio | $-$ |

## 4. Governing Equations

**Villemonte correction:**
$$Q_{\text{sub}} = Q_{\text{free}} \left(1 - \left(\frac{z_D - z_w}{z_U - z_w}\right)^n\right)^{0.385}$$

where $n$ depends on weir shape (typically $n = 1.5$ for rectangular weirs).

**General submerged correction:**
$$Q_{\text{sub}} = Q_{\text{free}} \cdot \phi(S_r)$$

**García-Alén submerged branch (alternative form):**
$$Q = 2.6\,C_d B (z_D - z_w)(z_U - z_w)^{1/2}$$

This can be written as $Q = Q_{\text{free}} \cdot \phi(r)$ where:

$$\phi(r) = \frac{2.6 (z_D - z_w)(z_U - z_w)^{1/2}}{(z_U - z_w)^{3/2}} = 2.6 \frac{z_D - z_w}{z_U - z_w}$$

## 5. Limitations

- Villemonte $n$ parameter is empirical and weir-specific.
- Corrections developed for sharp-crested weirs may not apply to broad/finite-crest.
- Does not capture the physics of flow separation and recirculation under submergence.

## 6. Connection to This Project

- García-Alén submerged branch is effectively a submergence correction.
- Yildiz 2026 uses momentum balance with correction $\psi$ — different approach from empirical multiplier.
- No Villemonte implementation in current MATLAB code.

## 7. Key Takeaways

- Submergence correction: $Q_{\text{sub}} = Q_{\text{free}} \cdot \phi(S_r)$.
- Villemonte: empirical, weir-specific exponent.
- García-Alén: $\phi(r) = 2.6(z_D - z_w)/(z_U - z_w)$ — linear in downstream head.
- Yildiz 2026: momentum-based correction $\psi$ — more physically derived.