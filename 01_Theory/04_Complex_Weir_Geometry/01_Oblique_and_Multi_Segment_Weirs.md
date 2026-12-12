# Oblique, Compound, and Sloped Weir Hydraulics

## 1. Oblique Weir Angle & Crest Length
For a straight oblique weir at angle $\theta$ relative to the channel-normal (perpendicular) direction:
$$L_c = \frac{B}{\cos\theta}$$
**Caution:** Always verify the angle convention in `DrawWeir.m` and external papers (some define $\theta$ relative to the channel axis, giving $B/\sin\theta$). Never apply a $\cos\theta$ discharge multiplier without deriving normal/tangential velocity decomposition (Wols et al., 2006; Kabiri-Samani et al., 2010).

## 2. Compound & Multi-Segment Weirs
- `Weir 1 (Duckbill)` and `Weir 2 (DoubleRect)` have multiple crest segments where lateral flow contraction and nappe collision can occur.
- Yildiz & Uijttewaal (2025, 2026) address sharp-crested compound weirs via notch-discharge variance (free) and downstream momentum balance (submerged).

## 3. Finite-Crest & Sloped Weirs
- `Weir 4 (RectSlope)`, `Weir 8 (Diag30Slope)`, and `Weir 9 (Diag45Slope)` have finite downstream ramps ($L_d = 0.396\text{ m}$ for W4), requiring comparison against Azimi et al. (2013, 2014) within matched crest-length/ramp regimes.
