# 08_Critical_Flow_over_Weirs — Critical Flow at Weir Crests

## 1. Purpose and Relevance to This Research

Critical flow ($Fr = 1$) at the weir crest provides the hydraulic control that determines discharge. This is the physical basis for broad-crested weir theory and explains why upstream head alone controls free-flow discharge.

## 2. Physical Background

As water approaches and flows over a weir, it accelerates. If the weir is high enough relative to the energy head, the flow reaches critical depth ($Fr = 1$) at or near the crest. Beyond the crest, flow becomes supercritical. The critical section acts as a control: downstream changes cannot propagate upstream past $Fr = 1$.

## 3. Definitions and Notation

| Symbol | Definition | SI Units |
|---|---|---|
| $y_c$ | Critical depth | $\text{m}$ |
| $Fr$ | Froude number | $-$ |
| $E_c$ | Critical specific energy | $\text{m}$ |
| $H_u$ | Upstream head above crest | $\text{m}$ |
| $z_c$ | Crest elevation | $\text{m}$ |

## 4. Governing Equations

**Critical depth (rectangular):**
$$y_c = \left(\frac{Q^2}{g B^2}\right)^{1/3}$$

**Critical velocity:**
$$V_c = \sqrt{g y_c} = \frac{Q}{B y_c}$$

**Critical specific energy:**
$$E_c = \frac{3}{2} y_c$$

**Energy at crest:**
$$E_{\text{crest}} = z_c + y_c + \frac{V_c^2}{2g} = z_c + \frac{3}{2} y_c$$

**Upstream energy (negligible approach velocity):**
$$E_U = z_b + H_u + P + \frac{V_U^2}{2g} \approx z_b + P + H_u$$

**Control condition (energy conservation, neglecting losses):**
$$z_b + P + H_u = z_c + \frac{3}{2} y_c = z_b + P + \frac{3}{2} y_c$$

$$H_u = \frac{3}{2} y_c \implies y_c = \frac{2}{3} H_u$$

## 5. Derivation

From specific energy minimization (see 07_Critical_Normal_and_Uniform_Flow.md):

$$\frac{dE}{dh} = 1 - \frac{Q^2}{g B^2 h^3} = 0 \implies y_c = \left(\frac{Q^2}{gB^2}\right)^{1/3}$$

At the crest, if critical flow occurs:

$$H_u = y_c + \frac{V_c^2}{2g} = y_c + \frac{g y_c}{2g} = \frac{3}{2} y_c$$

Substituting into the discharge equation:

$$Q = B y_c \sqrt{g y_c} = B \sqrt{g} \left(\frac{2H_u}{3}\right)^{3/2}$$

This is the broad-crested weir equation with theoretical coefficient $\sqrt{8g/27}$.

## 6. Assumptions

- Critical flow occurs on or near the crest.
- Energy losses between upstream and crest are negligible.
- Hydrostatic pressure at the critical section.
- Rectangular channel.

## 7. Applicability and Validity Range

Broad-crested and finite-crest weirs where $H/L_c$ is sufficient for parallel flow on the crest. Sharp-crested weirs: critical section is at the vena contracta downstream of the crest, not on the crest itself.

## 8. Limitations

- Sharp-crested weirs: nappe springs from crest edge; critical depth occurs at vena contracta, not on crest.
- Broad-crested: assumes hydrostatic pressure on crest — may not hold near upstream edge.
- Submerged flow: critical flow may not form; downstream tailwater affects crest pressure.

## 9. Connection to This Project

- `critical_depth.m`: Computes $y_c$.
- `specific_energy.m`: Confirms $E_c = 1.5 y_c$ at $Fr = 1$.
- García-Alén IBC: Free-flow equation implicitly assumes critical control at crest.
- VAMONOS hand-check: $y_c = 0.071594\text{ m}$, $Fr_c = 1.0$.

## 10. References

- Chow, V.T. (1959). *Open-Channel Hydraulics*.
- Henderson, F.M. (1966). *Open Channel Flow*.

## 11. Key Takeaways

- Critical flow at crest = hydraulic control → upstream head determines discharge.
- $H_u = \frac{3}{2} y_c$ under ideal energy conservation.
- Sharp-crested: critical section at vena contracta downstream of crest edge.
- Broad-crested: critical section on crest with hydrostatic pressure.