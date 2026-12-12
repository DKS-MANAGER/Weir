# 02_Mass_Conservation — Mass Conservation Auditing

## 1. Purpose and Relevance to This Research

Mass conservation is the fundamental check for any flow solver. The VAMONOS project tracks two distinct mass error metrics that must not be conflated (Trap 3).

## 2. Governing Equations

**flux_mass_err (boundary flux balance):**
$$\text{flux\_mass\_err} = \frac{|F_{1,\text{end}} - F_{1,1}|}{Q_{\text{in}}}$$

Target: $< 10^{-3}$ (0.1%).

**outlet_q_err / mass_err (cell-center discharge mismatch):**
$$\text{outlet\_q\_err} = \frac{|Q_{\text{end}} - Q_{\text{in}}|}{Q_{\text{in}}}$$

**clip_vol (artificial volume from depth clipping):**
$$\text{clip\_vol} = \sum \max(10^{-6} - y_{\text{raw}}, 0) \cdot B \cdot \Delta x$$

Target: $= 0$ on wet-bed VAMONOS runs.

## 3. Key Distinction

| Metric | What It Measures | Location in Code |
|---|---|---|
| `flux_mass_err` | Net flux difference between inlet and outlet boundaries | `shallow_water.m` line: `abs(F(1,end) - F(1,1)) / Q_in` |
| `outlet_q_err` | Discharge at last cell center vs. inlet | `shallow_water.m` line: `abs(Q(end) - Q_in) / Q_in` |

These are different quantities — never report them as the same metric.

## 4. Connection to This Project

- `shallow_water.m`: Tracks both `flux_mass_err` and `info.mass_err` (outlet_q_err).
- `verify_sv.m`: Confirms `clip_vol = 0` on lake-at-rest tests.
- `QUALITY_AUDIT_REPORT.md`: Flags the distinction as a key audit point.

## 5. Key Takeaways

- Two distinct mass error metrics — report both separately.
- Target: `flux_mass_err < 10^{-3}`, `clip_vol = 0`.
- Never conflate `flux_mass_err` with `outlet_q_err`.