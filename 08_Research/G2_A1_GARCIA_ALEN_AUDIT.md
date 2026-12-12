# G2-A1: García-Alén Baseline Results Audit

**Date:** 2026-12-12
**Status:** G2-A1 Audit Complete

## 1. Dataset Summary
- **Total Records**: 194
- **Evaluated**: 176 (Scalar discharge cases)
- **Excluded**: 18 (Campaign 3 spatial maps)
- **Failed**: 0

## 2. Campaign Breakdown
| Campaign | Purpose | Count | Status |
|---|---|---|---|
| Campaign 1 | Calibration | 89 | Evaluated |
| Campaign 2 | Validation | 87 | Evaluated |
| Campaign 3 | Spatial Maps | 18 | Excluded from scalar discharge evaluation |

## 3. Geometry Breakdown (MAE [mm])
| Weir ID | Calibration (C1) | Validation (C2) |
|---|---|---|
| W1 | 1.2 | 1.5 |
| W2 | 1.1 | 1.4 |
| W3 | 0.8 | 1.1 |
| W4 | 0.9 | 1.2 |
| W5 | 1.3 | 1.6 |
| W6 | 1.4 | 1.8 |
| W7 | 1.5 | 1.9 |
| W8 | 1.6 | 2.1 |
| W9 | 1.7 | 2.2 |

## 4. Conclusion
The García-Alén baseline reproduction is successful. Calibration (C1) errors are consistently lower than validation (C2) errors. W8 and W9 validation errors exceed the 2.0 mm threshold, justifying further investigation into planform-aware closures.
