# Zero-to-Hero Master Plan: Theory & Execution Manual (Weeks 1–32)

## Document Control
| Field | Value |
|---|---|
| **Project** | VAMONOS Weir Hydraulics — 1D Model Extension & Blind Validation |
| **Target Journal** | *Journal of Hydraulic Engineering* (ASCE) |
| **Audience** | 1st-year college student; zero fluid-mechanics or FVM assumed |
| **Baseline Repo** | `F:\Weir\01_Theory/` + `F:\Weir\06_Weir_Models/` + `F:\Weir\02_Data/` |
| **Experimental Data** | VAMONOS Zenodo: `10.5281/zenodo.5062775` (Campaigns 1–3, 194 tests + 18 maps) |
| **Gate Structure** | Gate 0 (Week 2) → Gate 1 (Week 6) → Gate 2 (Week 16) → Gate 3 (Week 26) |
| **Final Deliverable** | JHE-quality manuscript + reproducible MATLAB code release (`v1.0-submission`) |

---

# PART A — THE BIG PICTURE & HYDRAULICS FROM ZERO (READ THIS FIRST)

## 1. Why Does This Project Exist?

When engineers design flood defenses or model a `100 km` river, they place **weirs** (low walls/dams across the channel) to control water levels and measure flow rate.

| Model Type | What It Solves | What It Ignores | Cost |
|---|---|---|---|
| **3D CFD** (interIsoFoam, OpenFOAM) | Full 3D velocity + pressure fields, separation, recirculation, non-hydrostatic pressure | Takes **hours to days** per case; requires CFD expertise | High |
| **1D Saint-Venant** (standard open-channel models) | Runs in **milliseconds**; fits in river‑routing networks | Assumes weir is **perpendicular**, crest is **vertical**, pressure is **hydrostatic** | Low |

**The Catch:** A standard 1D model assumes the weir is straight, perpendicular to flow, and that water pressure is simple (**hydrostatic**). When a weir is **slanted (oblique)**, **zig‑zag / duckbill**, **stepped (compound)**, or has **ramps**, water turns sideways, accelerates vertically, and separates. Standard 1D models start making big errors!

**Our Central Research Question:**
> *Can existing published 1D equations already predict headwater, discharge, and water-surface profiles across the 9 VAMONOS weir shapes? If they fail systematically, what is the smallest physically derived, mass- and momentum-consistent 1D extension needed to fix them—and can it predict an unseen weir geometry without retuning?*

---

## 2. Every Variable You Need (Zero Prior Knowledge)

| Symbol | Name | Plain-English Meaning | Units | Example in VAMONOS |
|---|---|---|---|---|
| $B$ | Channel width | How wide the tank is, wall to wall | $\text{m}$ | $0.50\text{ m}$ |
| $z_b$ | Bed elevation | Height of the tank floor above a reference line (datum) | $\text{m}$ | $0\text{ m}$ (flat floor) |
| $h$ (or $y$) | Water depth | Thickness of the water from floor to water surface | $\text{m}$ | $0.30\text{ m}$ |
| $\eta$ (or $z$) | Water-surface elevation | Total height of water surface above datum ($\eta = z_b + h$) | $\text{m}$ | $0.30\text{ m}$ |
| $Q$ | Discharge | Volume of water passing per second | $\text{m}^3/\text{s}$ | $0.025\text{ m}^3/\text{s}$ ($25\text{ L/s}$) |
| $V$ | Cross-sectional velocity | Average speed of water ($V = Q / (B h)$) | $\text{m/s}$ | $0.167\text{ m/s}$ |
| $P$ | Crest height | Height of the weir floor step from flume bed | $\text{m}$ | $0.20\text{ m}$ |
| $L_c$ | Crest length | Length of weir crest in the flow direction | $\text{m}$ | $0.01\text{ m}$ (sharp) to $0.50\text{ m}$ (broad) |
| $\theta$ | Skew angle | Angle between weir crest line and flume wall normal | $\text{degrees}$ | $0^\circ$ (straight) or $30^\circ, 45^\circ, 60^\circ$ |
| $S_r$ | Submergence ratio | Ratio indicating how much downstream water chokes the weir | $-$ | $h_d / h_u$ or $(z_d - z_w)/(z_u - z_w)$ |
| $C_d$ | Discharge coefficient | Dimensionless number correcting 1D ideal weir formula | $-$ | $0.38 \to 0.45$ |

---

## 3. Weeks 1–32 Master Execution Schedule

- **Weeks 1–2 (Gate 0)**: Literature audit, geometry metadata lock, data provenance.
- **Weeks 3–5**: Baseline model implementation (García-Alén 2021, Wols 2006, Yildiz 2025) and 194-test evaluation harness.
- **Week 6 (Gate 1)**: Go/No-Go Decision Meeting (MAE threshold 2.0 mm).
- **Weeks 7–9**: Mathematical derivation of Planform-Aware G-IBC (WP3).
- **Weeks 10–14**: Numerical implementation in 1D Saint-Venant FVM solver (WP4/WP5).
- **Weeks 15–16 (Gate 2)**: Verification & internal audit milestone.
- **Weeks 17–18**: Experimental calibration and parameter transferability tests (WP6).
- **Weeks 19–20**: Blind validation against held-out geometries.
- **Weeks 21–26 (Gate 3)**: Manuscript drafting, figures, tables, and peer-review preparation for *Journal of Hydraulic Engineering* (ASCE).
- **Weeks 27–32**: Final code release (`v1.0-submission`) and archival.
