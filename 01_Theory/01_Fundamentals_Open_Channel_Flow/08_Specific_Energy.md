# 08_Specific_Energy — Specific Energy (Cross-Reference)

## 1. Purpose and Relevance to This Research

Specific energy is covered in detail in `04_Energy_Equation.md`. This file provides a concise reference and the hand-check values used throughout the project.

## 2. Governing Equation

$$E = h + \alpha\frac{V^2}{2g} = h + \alpha\frac{Q^2}{2g B^2 h^2}$$

## 3. Hand-Check Values (VAMONOS Design Point)

| Quantity | Value | Derivation |
|---|---|---|
| $Q$ | $0.030\text{ m}^3/\text{s}$ | Given |
| $B$ | $0.50\text{ m}$ | Given |
| $h$ | $0.25\text{ m}$ | Example |
| $A$ | $0.125\text{ m}^2$ | $B \times h$ |
| $V$ | $0.24\text{ m}/\text{s}$ | $Q/A$ |
| $E$ | $0.25293\text{ m}$ | $0.25 + 0.24^2/(2 \times 9.81)$ |

## 4. Critical State

| Quantity | Value |
|---|---|
| $y_c$ | $0.071594\text{ m}$ |
| $Fr_c$ | $1.000000$ |
| $E_c$ | $0.107391\text{ m}$ |
| $V_c$ | $0.838\text{ m}/\text{s}$ |

## 5. MATLAB Implementation

- `03_Basic_Hydraulics/specific_energy.m`: Computes $E$ and $Fr$.
- `analytical_validation()`: Confirms $y_c = 0.071594\text{ m}$, $Fr_c = 1.0$.

## 6. References

See `04_Energy_Equation.md` for full derivation and references.

## 7. Key Takeaways

- Specific energy trades depth energy for velocity energy over weir crests.
- At critical depth: $E_c = 1.5 y_c$, $Fr = 1$.
- Cannot cross $Fr = 1$ in Standard Step without splitting the reach.