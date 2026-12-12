# 04_Yildiz_Compound_Weir_Models — Yildiz & Uijttewaal (2025, 2026)

## 1. Purpose and Relevance to This Research

Yildiz & Uijttewaal (2025) developed a 1D lateral redistribution correction for free-flowing compound weirs. (2026) developed a submerged momentum-balance model. These are the closest published competitors and cannot be claimed as novel.

## 2. Yildiz 2025 (Free Flow)

**Base equation (Kindsvater-Carter):**
$$Q = \frac{2}{3} C_d b_e \sqrt{2g} h_e^{3/2}$$

**Lateral correction:**
$$Q_d^* = \frac{\sigma_Q}{B g^{0.5} h_u^{1.5}}$$
$$C_L = 0.99 - 16.22 Q_d^*$$
$$Q_{\text{corr}} = C_L \cdot Q$$

**Applicability:** Compound weirs, free flow only (48 lab tests, 2.45% mean deviation).
**VAMONOS applicability:** W1, W2 only.

## 3. Yildiz 2026 (Submerged Flow)

**Approach:** Downstream momentum balance with correction $\psi$.
**Applicability:** Submerged sharp-crested compound weirs (54 lab tests).
**VAMONOS applicability:** W1, W2 only (but Campaign 2 submerged tests are W3, W4, W9 — mismatch).

## 4. Limitations

- Free-flow model (2025): not applicable to submerged tests.
- Submerged model (2026): validated on compound weirs — Campaign 2 submerged tests are on W3, W4, W9 (not compound).
- Exact $\psi$ equation requires full-text transcription (flagged in unresolved-equation register).

## 5. Key Takeaways

- Yildiz 2025/2026 are the closest JHE competitors.
- Apply to W1, W2 only — not to W3–W9.
- Cannot claim novelty for lateral redistribution or submerged momentum balance.
- Campaign 2 submerged tests (W3, W4, W9) are outside Yildiz scope.