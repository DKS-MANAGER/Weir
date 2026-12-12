# 06_Measurement_Uncertainty — VAMONOS Measurement Uncertainty

## 1. Purpose and Relevance to This Research

Measurement uncertainty determines the threshold for model acceptance and the Go/No-Go decision. VAMONOS uncertainty is documented in García-Alén et al. (2021).

## 2. Uncertainty Values

| Source | Uncertainty | Description |
|---|---|---|
| Campaign 3 | 1.3 mm | Maximum uncertainty (García-Alén 2021, Section 2) |
| Campaign 1–2 | ~5 mm | Analog limnimeter reading (estimated) |
| Numerical solver | ~1 mm | Solver tolerance + discretization |
| Combined | ~6 mm | Measurement + numerical |

## 3. Campaign-Specific Uncertainty

**Campaign 1 (89 tests):** Analog limnimeter at centerline, 700 mm upstream of weir. Reading uncertainty estimated ~2–5 mm.

**Campaign 2 (87 tests):** Analog limnimeter, same locations as Campaign 1. Same uncertainty.

**Campaign 3 (18 maps):** Automatic positioner with hydraulic piston. Uncertainty reduced to maximum 1.3 mm via 124–130 measurement points per test.

## 4. Connection to This Project

- Week 6 threshold: 6 mm combined uncertainty.
- $I_\perp = \sigma_\eta/\bar{h}$: Post-hoc diagnostic, not uncertainty estimate.
- Centerline vs. width-averaged bias: Quantifies representativeness error of centerline measurements.

## 5. Key Takeaways

- Campaign 3 uncertainty: 1.3 mm (documented).
- Campaign 1–2 uncertainty: ~5 mm (estimated from analog limnimeter).
- Combined measurement + numerical: ~6 mm.
- Week 6 Go/No-Go uses 6 mm threshold.