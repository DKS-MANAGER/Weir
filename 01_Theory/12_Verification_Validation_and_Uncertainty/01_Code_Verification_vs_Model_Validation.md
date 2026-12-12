# 01_Code_Verification_vs_Model_Validation — Verification vs. Validation

## 1. Purpose and Relevance to This Research

Verification asks "Did I code the equations correctly?" Validation asks "Do the equations match reality?" These are distinct activities with different methods and acceptance criteria. Confusing them is a common research error.

## 2. Definitions

| Activity | Question | Method | Acceptance Criterion |
|---|---|---|---|
| **Code Verification** | Did I code the math correctly? | Compare to analytical solutions | Machine precision ($10^{-12}$–$10^{-16}$) |
| **Model Validation** | Does the math match reality? | Compare to experimental data | Within measurement uncertainty |

## 3. Code Verification Tests (Current Repository)

| Test | File | Expected Result |
|---|---|---|
| E0: Critical & normal depth | `analytical_validation()` | $y_c = 0.071594\text{ m}$, $Fr_c = 1.0$ |
| E1: Standard Step Method | `verify_gvf()` | Uniform max error $\approx 10^{-16}\text{ m}$ |
| E2: Lake-at-rest | `verify_sv()` | Error $< 10^{-12}\text{ m}$, `clip_vol = 0` |
| E8: Grid independence | `grid_independence()` | $L_2$ convergence, GCI computation |

## 4. Model Validation Tests

| Test | Data | Metric |
|---|---|---|
| Headwater prediction | Campaign 1 (89 tests) | Bias, MAE, RMSE per weir |
| Submerged headwater | Campaign 2 (87 tests) | Bias, MAE, RMSE per weir |
| Spatial profiles | Campaign 3 (18 maps) | Section-mean comparison |
| LOWO blind validation | 9-fold rotation | Held-out weir prediction |

## 5. Key Distinctions

- **Verification** does not require experimental data — it uses analytical solutions.
- **Validation** requires experimental data — VAMONOS 194 tests + 18 maps.
- A code can be verified (correct implementation) but invalid (wrong physics).
- A code can be valid (matches data) but unverified (unknown if implementation is correct).

## 6. Connection to This Project

- `07_Validation/analytical_validation.m`: E0 verification.
- `04_GVF_Model/verify_gvf.m`: E1 verification.
- `05_SaintVenant_Model/verify_sv.m`: E2 verification.
- `08_Research/run_week4_5_baselines.m`: Model validation against VAMONOS.
- `08_Research/geometry_transfer.m`: LOWO blind validation (planned).

## 7. Key Takeaways

- Verification = "Did I code it right?" (analytical benchmarks).
- Validation = "Did I code the right thing?" (experimental comparison).
- Both are required for JHE-quality research.
- Never conflate verification error ($10^{-16}\text{ m}$) with validation error (mm-scale).