# 01_Relevant_Dimensionless_Groups — Dimensionless Parameters for Weir Hydraulics

## 1. Purpose and Relevance to This Research

Dimensionless groups characterize the physical regime and determine similarity between model and prototype. They are used to classify weir behavior, compare across geometries, and identify the relevant physical mechanisms.

## 2. Governing Equations

**Froude number:**
$$Fr = \frac{V}{\sqrt{gD}} = \frac{Q}{B h \sqrt{gh}}$$

**Reynolds number:**
$$Re = \frac{V D}{\nu} = \frac{V h}{\nu}$$

**Weber number:**
$$We = \frac{\rho V^2 L}{\sigma}$$

**Relative crest height:**
$$P/y_c = P / \left(\frac{Q^2}{gB^2}\right)^{1/3}$$

**Relative crest length:**
$$L_c/B = \Lambda_p$$

**Relative head:**
$$H/L_c = H_u/L_c$$

**Submergence ratio (critical-depth based):**
$$h_z/y_c$$

## 3. Applicability to VAMONOS

| Parameter | Typical VAMONOS Value | Significance |
|---|---|---|
| $Fr$ (upstream) | 0.1–0.3 | Subcritical |
| $Fr$ (at crest) | $\approx 1$ | Critical control |
| $Re$ | $10^4$–$10^5$ | Turbulent |
| $We$ | $>100$ | Surface tension negligible |
| $P/y_c$ | $\approx 2.8$ | Weir significantly above critical depth |
| $L_c/B$ | 1.0–2.6 | Oblique weirs have longer crests |
| $H/L_c$ | 0.05–0.2 | Broad-crested range for some weirs |

## 4. Independent vs. Dependent Variables

**Independent inputs (known before solving):**
- $Q$ (discharge)
- $B$ (channel width)
- $P$ (weir height)
- $\theta$ (oblique angle)
- $L_c$ (crest length)
- $z_D$ (downstream level)

**Derived outputs (computed from inputs):**
- $y_c$ (critical depth)
- $Fr$ (Froude number)
- $H_u$ (upstream head — the unknown in Mode B)
- $V$ (velocity)

**Measured variables (from experiment):**
- $z_U$ (upstream water level)
- $z_D$ (downstream water level)
- Surface maps (Campaign 3)

## 5. Key Takeaways

- $Fr$ determines flow regime and control section location.
- $Re, We$ are high enough that viscous/surface tension effects are secondary.
- Geometric ratios ($P/y_c$, $L_c/B$, $H/L_c$) classify weir behavior.
- Do not use measured spatial variability as a priori predictor (Trap 2).