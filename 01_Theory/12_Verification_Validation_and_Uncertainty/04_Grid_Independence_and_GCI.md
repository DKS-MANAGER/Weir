# 04_Grid_Independence_and_GCI — Grid Independence and GCI

## 1. Purpose and Relevance to This Research

Grid independence verification ensures that numerical results are not affected by grid resolution. The Grid Convergence Index (GCI) quantifies discretization uncertainty.

## 2. Governing Equations

**Observed order of accuracy:**
$$p = \frac{\ln(e_{12}/e_{23})}{\ln(2)}$$

**Grid Convergence Index (fine grid):**
$$\text{GCI}_{\text{fine}} = \frac{1.25 \cdot e_{23}}{2^p - 1}$$

where $e_{12}$ = L2 norm between grid 1 and 2, $e_{23}$ = between grid 2 and 3.

**Asymptotic convergence condition:**
$$e_{23} < e_{12}$$

## 3. Recommended Grid Study

| Grid | $\Delta x$ (m) | Purpose |
|---|---|---|
| Grid 1 | 0.020 | Coarse |
| Grid 2 | 0.010 | Medium |
| Grid 3 | 0.005 | Fine |
| Grid 4 | 0.0025 | Very fine (verification) |

## 4. Connection to This Project

- `08_Research/grid_independence.m`: Grid independence study.
- `09_Results/tables/grid_independence.csv`: Results storage.
- `MASTER_PLAN_WEEK1_TO_32.md`: E8 grid independence test.

## 5. Key Takeaways

- Four systematically refined grids for GCI computation.
- Claim asymptotic convergence only if $e_{23} < e_{12}$.
- GCI quantifies discretization uncertainty for validation comparison.