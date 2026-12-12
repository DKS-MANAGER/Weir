# 07_When_a_New_Closure_Is_Justified — Go/No-Go Decision Criteria

## 1. Purpose and Relevance to This Research

The Week 6 Gate determines whether to derive a new closure (GO) or publish a benchmark/applicability paper (PIVOT). This decision must be evidence-based, not arbitrary.

## 2. GO Criteria (ALL must hold)

| # | Criterion | Evidence Source |
|---|---|---|
| 1 | Published models (M0–M8) implemented cleanly with original parameters | `run_week4_5_baselines.m` |
| 2 | One or more weir classes show persistent, repeatable bias across multiple discharges | `published_model_comparison.csv` |
| 3 | Bias exceeds combined measurement + numerical uncertainty (~6 mm) | MAE > 6 mm |
| 4 | Plausible physical mechanism using pre-solve inputs only | Theory derivation |
| 5 | Bias is geometry-dependent (not uniform across all weirs) | Per-weir error table |

## 3. PIVOT Criteria (ANY triggers pivot)

| # | Criterion |
|---|---|
| 1 | All MAE ≤ 6 mm across all weirs/regimes |
| 2 | Bias is uniform across all weirs (global parameter issue) |
| 3 | No physically explainable mechanism for residuals |
| 4 | Residuals depend on post-solve measurements |

## 4. Decision Outcomes

| Decision | Action | Skip Weeks |
|---|---|---|
| **GO** | Derive Model A → B → (C if evidence) | None |
| **PIVOT** | Publish benchmark/applicability paper | 7–12 |

## 5. Key Takeaways

- Decision is evidence-based, not arbitrary (±10% cutoff is not used).
- 5 GO criteria must ALL be met.
- PIVOT is a valid, strong scientific outcome — not failure.
- Benchmark paper is stronger science than an overfitted formula.