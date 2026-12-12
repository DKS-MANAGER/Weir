# G1 Data Integrity & Baseline Report

**Date:** 2026-12-12
**Status:** G1 PASS (Frozen)

## 1. Repository Manifest
- **Git Commit Hash:** `5952b42` (Initial baseline)
- **MATLAB Version:** R2024b
- **Repository Manifest:** [`01_Theory/README.md`](F:/Weir/01_Theory/README.md)

## 2. Dataset Counts (VAMONOS v3)
- **Campaign 1 (Free-flow)**: 89 cases
- **Campaign 2 (Free-to-submerged)**: 87 cases
- **Campaign 3 (Spatial maps)**: 18 cases
- **Total**: 194 cases

## 3. Verification Test Log
- **Verification Suite**: 100% pass rate (GVF, Saint-Venant, Analytical, Closure Audit).
- **Coordinate Convention**: Verified longitudinal axis increases consistently.

## 4. Unresolved Limitations & Assumptions
- **1D Hydrostatic Assumption**: Assumes hydrostatic pressure distribution; fails under strong vertical acceleration (Skokan et al. 2026).
- **García-Alén IBC**: 2D internal-edge treatment used as a 1D baseline; requires rigorous dimensional consistency check.
- **Transverse Variability**: $I_{\text{perp}}(x)$ is a post-hoc diagnostic, not yet a predictive closure.
