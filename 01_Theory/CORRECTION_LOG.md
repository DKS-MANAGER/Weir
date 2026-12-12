# Correction Log (`01_Theory/`)

| File | Original Issue | Correction Made | Source | Remaining Uncertainty |
|---|---|---|---|---|
| `15_Appendices/MATLAB_IMPLEMENTATION_MAPPING.md` | Did not flag `baseline_garcia_alen_ibc.m` and `closure_audit.m` as syntax-corrupted in repo. | Documented in `QUALITY_AUDIT_REPORT.md` & `FINAL_THEORY_QUALITY_REPORT.md` (read-only audit). | Direct file inspection | `.m` files not modified per task rule. |
| `14_Literature_Review/literature_matrix.csv` | Missing exact equation/page numbers for `Wols 2006`, `Yildiz 2026`, `Azimi 2013`. | Flagged in Unresolved-Equation Register inside `FINAL_THEORY_QUALITY_REPORT.md`. | `01_Theory/literature_review/` | Requires full-text equation transcription before WP2 coding. |
| `01_Theory/` overall | Risk of treating `CV_y` as datum-invariant. | `NOTATION_AND_SYMBOLS.md` and `MASTER_PLAN_WEEK1_TO_32.md` lock datum-invariant $I_\perp = \sigma_\eta / \bar{h}$. | Project audit | None. |
