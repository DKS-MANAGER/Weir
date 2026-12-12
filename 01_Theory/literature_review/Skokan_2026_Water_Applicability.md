# Skokan_2026_Water_Applicability.pdf


---
## Page 1

Academic Editor: Mouldi Ben Meftah
Received: 29 September 2026
Revised: 22 October 2026
Accepted: 29 October 2026
Published: 31 October 2026
Copyright: © 2026 by the authors. 
Licensee MDPI, Basel, Switzerland. 
This article is an open access article 
distributed under the terms and 
conditions of the Creative Commons 
Attribution (CC BY) license.
Article
Applicability Limits for Using 2D Shallow-Water Models to 
Predict Discharge over Fixed-Crest Weirs
Jiří Skokan 
, Miroslav Špano, Stanislav Kotaška *, Pavel Zubík and Aleš Dráb
Institute of Water Structures, Faculty of Civil Engineering, Brno University of Technology, 
602 00 Brno, Czech Republic; jiri.skokan@vut.cz (J.S.); miroslav.spano@vut.cz (M.Š.); pavel.zubik@vut.cz (P.Z.); 
ales.drab@vut.cz (A.D.)
* Correspondence: kotaska.s@fce.vutbr.cz; Tel.: +420-541-147-755
Abstract
Fixed-crest weirs are widely used hydraulic structures that control river discharge capacity 
and influence upstream water surface profiles. Accurate prediction of their rating curves 
is essential during flood events; however, two-dimensional (2D) shallow-water equation 
(SWE) models are often applied without clearly established criteria defining their range of 
reliable use. This study evaluates the performance of a 2D SWE model under varying sub-
mergence conditions using laboratory experiments, depth-averaged numerical simulations, 
theoretical analysis, and velocity measurements. Agreement between measured and simu-
lated hydraulic characteristics met the adopted accuracy criterion only above a transition 
ratio of submergence depth to critical depth over the weir crest, estimated statistically as 
0.70–0.77 for Case A and 0.97 for Case B (95% confidence interval 0.91–1.04). Below this 
transition, errors increase rapidly due to unresolved vertical contraction and non-hydrostatic 
effects. In both cases, the transition occurred at a lower relative submergence depth than 
that required by the classical parallel-flow criterion proposed by earlier researchers, and 
was closer to the theoretical force-balance estimate, which indicates approximately equal 
submergence and critical depths. These findings establish a physically supported range of 
reliable 2D SWE applications and provide practical guidance for hydraulic modelling of 
submerged weir flows.
Keywords: two-dimensional (2D); ungated weir; shallow-water equations (SWE); relative 
submergence depth; submergence ratio
1. Introduction
Fixed crest weirs, historically defined by many authors [1–4], are widely used in water 
management systems to regulate flow, control the elevation of the water’s surface upstream, 
and mitigate flood risks in river channels, often equipped with control gates. Reliable 
prediction of their discharge capacity remains an important requirement for both design 
and operational water management. Figure 1 shows a submerged weir with fully opened 
gates during the 2019 flood event.
Water 2026, 18, 2725
https://doi.org/10.3390/w18212725

---
## Page 2

Water 2026, 18, 2725
2 of 29
 
Figure 1. Low weir with opened control gates during the 2019 flood event [5].
Traditionally, the capacity of weirs has been determined using analytical formu-
lations [6,7], empirical relationships [8–10] and one-dimensional (1D) hydraulic mod-
els [11,12]. Although effective in many situations, these approaches may have difficulty 
representing strongly varying flow conditions associated with complex river and weir 
geometries. 2D SWE models are powerful tools for simulating free-surface and mixed 
free-surface-pressurized [13] flows in rivers and floodplains, assuming hydrostatic pressure 
distribution and negligible vertical velocity vector components. While these assumptions 
are generally appropriate for gradually varied open channel flow, their validity becomes 
uncertain in regions characterized by strong streamline curvature and rapid depth varia-
tion, such as flows over weirs, where vertical flow contraction and non-hydrostatic effects 
become significant.
Previously, Knapp [14] investigated hydraulic conditions under which flow over a 
weir may reasonably satisfy the assumptions of hydrostatic theory. He determined the 
required submergence ratio for approximately parallel flow and hydrostatic pressure (thus 
the applicability of shallow water flow theory).
Both historical and contemporary investigations have examined similar weir configu-
rations using experimental and numerical approaches. Similar types of weirs are attracting 
interest from engineers and researchers, but solutions are limited to the use of costly ex-
perimental (empirical) methods [15–20] or detailed three-dimensional (3D) mathematical 
models [21–23], approaches that are not yet commonplace in large-scale water management 
practice and flood control.
Several studies have demonstrated the applicability of 2D SWE models to simulate 
flow over weirs. For instance, Říha et al. [24] evaluated the performance of a 2D SWE model 
in simulating flow over trapezoidal broad-crested weirs, highlighting the importance of ac-
curately representing the weir geometry and roughness coefficients, but did not perform an 
analysis of the effect of submergence. Similarly, Ying and Wang [25] assessed the capability 
of a 2D SWE model to simulate spillway flows with complex geometries, showing that the 
model could reasonably capture essential flow features. Dressler [26] obtained differential 
https://doi.org/10.3390/w18212725

---
## Page 3

Water 2026, 18, 2725
3 of 29
equations for shallow flow in a curved projection for rounded weirs and separation; the 
study lacked experimental validation.
Brunner et al. [27] performed validation of a 2D SWE model, HEC-RAS, to evaluate 
transcritical flow (typical on the weir crest). Validation testing was performed for flow over a 
bump for a single submergence ratio. Indicating capabilities of the 2D SWE model to resolve 
the elevation of the water surface on a weir-like structure (bump) with a submergence ratio 
below that specified by Knapp [14] and consequently Skalička [11]. However, the test did 
not establish how model performance varies with submergence.
García-Alén et al. [28] conducted an experimental study comparing numerical results 
from a 2D SWE model with physical measurements for nine different weir geometries. 
Their findings indicated that the model did not perform well under both unsubmerged 
and submerged conditions; the reason is apparently a failure to meet the assumption of an 
approximately hydrostatic pressure distribution (lower submergence itself does not assure 
parallel flow [11,14]). This limitation is relevant for fixed crest weirs, where submergence 
ratios can vary significantly.
Current research provides only limited guidance regarding the applicability of 2D 
SWE models to ungated fixed-crest weirs, particularly with respect to submergence effects. 
Nevertheless, these models are widely employed in engineering practice, often without 
independent assessment of their validity range. This study addresses this knowledge 
gap by identifying the flow conditions for which 2D SWE predictions remain reliable for 
reproducing the rating curve of an ungated fixed-crest weir and by investigating the physical 
mechanisms responsible for model deterioration. The evaluation is based on a combination 
of laboratory experiments and 2D depth-averaged shallow water numerical simulations.
2. Test Cases
Two fixed-crest weir configurations were investigated to evaluate the performance of 
depth-averaged 2D SWE models over a broad range of submergence conditions. Case A 
represents a two-bay fixed-crest weir with a central pier and two spillways with a prototype 
width of 2 × 16 m (physical model’s spillway is 2 × 0.32 m wide). Case B represents a 
wider fixed-crest structure with a prototype spillway width of 21 m (physical section model 
is 0.4 m wide) and a lowered flap gate. Both structures reflect configurations commonly 
encountered on regulated rivers in Central Europe. They can be controlled with gates (case 
A) or flap gates (case B) that are not considered in the calculation.
The investigated geometries include an approach channel that conveys subcritical 
flow under normal conditions, transitioning to near-critical conditions as water accelerates 
toward the crest, a weir crest, and a 2.2 m (case A—prototype, physical model 0.044 m) and, 
respectively, 3.2 m (case B—prototype, physical section model 0.188 m) deep downstream 
stilling basin to dissipate energy during high flow events. In both cases, without sufficient 
submergence, the approaching overflow nappe accelerates toward critical flow conditions 
at the crest. Together, the investigated geometries provide a suitable basis for evaluating 
model behavior under varying hydraulic conditions.
The two configurations were selected to assess whether the identified 2D SWE perfor-
mance transition remains consistent across different geometries and hydraulic conditions. 
Laboratory measurements and numerical simulations were performed for both cases. In 
addition, Case B included Laser Doppler Anemometry (LDA) measurements, allowing 
direct comparison between measured velocity distributions and depth-averaged velocities 
predicted by the numerical model. These measurements provide additional insight into the 
flow mechanisms controlling model performance. Figure 2 presents the prototype geometry 
used in Case A, while Figure 3 shows the geometry investigated in Case B.
https://doi.org/10.3390/w18212725

---
## Page 4

Water 2026, 18, 2725
4 of 29
 
Figure 2. Schematic representation of the longitudinal profile geometry for Case A.
 
Figure 3. Schematic representation of the longitudinal profile geometry for Case B.
3. Methods
This study evaluates the predictive capabilities of a 2D SWE model for flow over fixed-
crest weirs. The evaluation is based on four independent methodological components: 
laboratory measurements, depth-averaged numerical simulations, a theoretical analysis of 
parallel flow conditions, and, for Case B only, Laser Doppler Anemometry (LDA) measure-
ments of the velocity field. While laboratory measurements were conducted for both cases, 
LDA measurements were performed exclusively for Case B and were used to examine the ex-
tent to which the measured velocity field can be represented by a depth-averaged approach.
Within each test case, the experimental and numerical approaches employed identical 
geometries, measurement locations, and boundary conditions, enabling direct comparison 
between measured, simulated, and theoretically predicted hydraulic behavior.
The methodological workflow, therefore, consists of five parallel elements:
Theoretical analysis, based on the parallel flow criterion and force-specific equivalence 
considerations;
Experimental analysis, using a geometrically scaled physical model of a fixed crest weir;
Velocity field measurements, using LDA in Case B to obtain detailed local velocity distri-
butions and evaluate the depth-averaged velocity assumption of the 2D SWE model;
Numerical analysis, employing a 2D SWE model; and
Validation metrics, for model performance evaluation through direct comparison between 
numerical predictions and corresponding experimental measurements.
Each component was conducted independently, after which the resulting datasets 
were evaluated collectively through direct comparison of headwater elevations, discharge 
coefficients, and associated prediction errors.
https://doi.org/10.3390/w18212725

---
## Page 5

Water 2026, 18, 2725
5 of 29
3.1. Theoretical Analysis
The prediction of flow over fixed crest weirs using depth-averaged 2D SWE requires that 
the assumptions of the SWE framework remain valid. 2D SWE models rely on hydrostatic 
pressure distribution and negligible vertical velocity, implying that the flow above the crest 
is approximately parallel. This condition depends primarily on the submergence ratio hz /hk , 
where hk is the theoretical unsubmerged critical depth at the crest and hz is the relative 
submergence depth (relative to the weir crest). The theoretical critical depth hk , assuming 
hydrostatic pressure and a uniform velocity distribution, can be calculated as [29]:
ℎ𝑘=
3√𝛼𝑄2
𝑔𝐵2 .
(1)
where 𝛼 is the kinematic energy coefficient (assumed as 𝛼 = 1), Q is discharge, g is gravita-
tional acceleration, and B is weir width (assuming rectangular flow area).
3.1.1. Conditions Required for SWE Applicability
Knapp [14] proposed a criterion describing conditions under which flow over a weir 
may be approximated using hydrostatic theory (Figure 4):
hz /hk ≥ 2.
(2)
 
Figure 4. Knapp’s parallel flow scheme [14].
This threshold has traditionally been used to determine whether parallel flow theory 
applies to weir flow, as it limits the influence of nappe curvature and vertical flow contraction. 
However, this value is considered conservative for modern numerical models.
3.1.2. Force-Balance Estimate of Required Submergence
A simplified theoretical estimate of the required submergence can be derived from the 
specific force equivalence acting upstream (FQ ,1 and F𝜌 ,1 ) from hk and downstream (FQ ,2 
and F𝜌 ,2 ) from hz directly at the weir crest section (Figure 5). The specific force equivalence 
compares two operational states under identical unit discharge—the unsubmerged reference 
state at critical depth (hk ) and the submerged state at local depth (hz ). This allows us to 
neglect frictional, contraction and expansion forces and to estimate only the condition where 
backward forces (FQ ,2 and F𝜌 ,2 ) are equal to or dominant over the upstream forces (FQ ,1 
and F𝜌 ,1 ). Assuming unit width, the specific force equilibrium yields the following:
F𝜌 ,1 + FQ ,1 = F𝜌 ,2 + FQ ,2 .
(3)
https://doi.org/10.3390/w18212725

---
## Page 6

Water 2026, 18, 2725
6 of 29
 
Figure 5. Theoretical parallel flow scheme (F𝜌 ,i = gravitational forces, FQ ,i = momentum forces; 
frictional forces are neglected).
The individual components can be expanded to the full specific force equivalence in 
the hydrostatic momentum equation:
1
2ρgℎ2
𝑘+ βρQ𝑣𝑘= 1
2ρgℎ2
𝑧+ βρQ𝑣𝑧.
(4)
By substituting the flow rate Q and dividing by the density 𝜌:
1
2𝑔ℎ2
𝑘+ 𝛽ℎ𝑘𝑣2
𝑘= 1
2𝑔ℎ2
𝑧+ 𝛽ℎ𝑧𝑣2
𝑧.
(5)
By factoring out hk and hz and dividing both sides by the momentum correction factor 𝛽:
ℎ𝑘(𝑣2
𝑘+ 𝑔ℎ𝑘
2𝛽) = ℎ𝑧(𝑣2
𝑧+ 𝑔ℎ𝑧
2𝛽).
(6)
By algebraic rearranging and labelling the left side as f 1 and the right side as f 2 :
ℎ𝑧
ℎ𝑘
=
𝑣2
𝑧+ 1
2𝑔ℎ𝑧
𝑣2
𝑘+ 1
2𝑔ℎ𝑘
.
(7)
𝑓1 = ℎ𝑧
ℎ𝑘
and 𝑓2 =
𝑣2
𝑧+ 1
2𝑔ℎ𝑧
𝑣2
𝑘+ 1
2𝑔ℎ𝑘
.
(8)
where Q is discharge, 𝜌 is fluid density, g is gravitational acceleration, 𝑣𝑘= √1
𝛼𝑔ℎ𝑘 is critical 
velocity (assuming unit width and 𝛼 = 1), vz = Q/hz is relative submerged depth velocity 
(assuming unit width) and 𝛽 is momentum correction factor (assumed as 𝛽 = 1).
This relation provides a simplified estimate of submergence conditions under which 
hydrostatic behavior may become dominant. With respect to mass conservation and assum-
ing unit width, the downstream velocity can be expressed in terms of submergence depth 
ratio f 1 as:
𝑣𝑧= ℎ𝑘𝑣𝑘
ℎ𝑧
= 𝑣𝑘
𝑓1
.
(9)
Substituting vk 2 = ghk into Equation (9) and hz = f 1 hk into f 2 from Equation (8):
𝑓2 =
𝑔ℎ𝑘+ 1
2𝑔ℎ𝑘
(
𝑣𝑘
𝑓1 )
2
+ 1
2𝑔(𝑓1ℎ𝑘)
=
3
2𝑔ℎ𝑘
𝑔ℎ𝑘
𝑓2
1 + 1
2𝑓1𝑔ℎ𝑘
.
(10)
Dividing by ghk simplifies f 2 to function of f 1 :
𝑓2 =
3
2
𝑓2
1 + 𝑓1
.
(11)
https://doi.org/10.3390/w18212725

---
## Page 7

Water 2026, 18, 2725
7 of 29
To determine the intersection where the functions f 1 = f 2 , equate f 1 to Equation (11) 
and multiply both sides of Equation (11) with denominator ( 2
𝑓2
1 + 𝑓1):
𝑓1( 2
𝑓2
1
+ 𝑓1) = 3.
(12)
With algebraic rearranging and multiplying with f 1 , terms are gathered into polynomial 
form:
𝑓3
1 −3𝑓1 + 2 = 0.
(13)
By factoring the cubic polynomial Equation (13) yields:
(𝑓1 −1)2(𝑓1 + 2) = 0.
(14)
Equation (14) yields two polynomial roots f 1 = hz /hk = 1 and −2. Note that hz is defined 
as the submergence depth relative to the weir crest. While negative relative depths (hz < 0) 
can physically occur, mathematically, the root f 1 = −2 is discarded as non-physical. Thus, the 
physical domain of the specific force equivalence is strictly f 1 > 0, where f 1 = hz /hk = 1. This 
simplified theoretical analysis suggests that a quasi-hydrostatic flow regime may develop 
already at:
ℎ𝑧
ℎ𝑘
≈1.
(15)
which is considerably less restrictive than the value proposed by Knapp’s [14] original 
criterion (Section 2.1). The intersection follows from the assumed critical depth hk , relative 
submergence depth hz , hydrostatic pressure, and uniform velocity profiles; it is an idealized 
force-balance estimate, not independent experimental validation of hydrostatic flow at 
this ratio.
3.2. Experimental Analysis
Since gravitational forces dominate the investigated free surface flows, dynamic simi-
larity was established using Froude scaling [30]:
Fr = 𝑣2
gh = idem
(16)
Water surface elevations were measured using point gauges with an accuracy of ±0.1 
mm. Headwater elevations were measured at stationing located 0.7 m (case A) and 0.5 m 
(case B) upstream of the weir’s crest at the channel centerline. Relative submergence 
depth elevations were measured at stationing located 0.6 m (case A) and 0.9 m (case B) 
downstream of the weir’s crest at the channel centerline, which is beneath the stilling basin. 
Across the measured headwater range, h ∈ ⟨0.0156–0.207⟩ m, the estimated measurement 
error in h is up to 1%. To preserve hydraulic similarity and avoid transitional flow effects, 
most investigated conditions satisfied the minimum Reynolds number requirement for 
fully turbulent flow. The Reynolds number must satisfy Re ≥ 3000 [30], which in the case 
A physical model corresponds to a minimum discharge of Q ≥ 0.0021 m3 ·s−1 BUT [31] 
with evaluated Weber number We = 12.8, which is above minimum threshold of We ≥ 11 
where surface tension may become significant. For the absolute minimum discharge in 
case A corresponding to Q ≥ 0.0011 m3 ·s−1 the We = 5.1, which is below the recommended 
threshold of We ≥ 11, this may distort the results as the surface waves may be damped [30,32]. 
This condition was retained in the analysis but is interpreted with caution because viscous 
and surface-tension effects may influence the flow. For case B, the Re = 6080 for a minimum 
discharge Q ≥ 0.0068 m3 ·s−1 which corresponds to We = 32.7.
https://doi.org/10.3390/w18212725

---
## Page 8

Water 2026, 18, 2725
8 of 29
3.2.1. Physical Model of a Two-Bay Fixed-Crest Weir (Case A)
The Case A configuration was reproduced using a 1:50 Froude-scaled physical model 
constructed within a 17 m long and 3.5 m wide hydraulic channel (Figure 6) [31]. The 
structure was assembled using materials selected to reproduce the hydraulic characteristics 
of the prototype geometry and associated river reach. The model of the weir crest was made 
of polished concrete, piers and abutments were made of sheet metal, and the stilling basin 
was made of plastic. The channel model was made of bricks and covered with concrete. The 
bed of the river was made of sand. Although riverbed scour had appeared in the upstream 
channel, they have a negligible effect on the weir discharge capacity [31]. Near the weir 
structure itself, the geometry was securely fixed in place. 
 
Figure 6. Experimental setup of the weir (case A)—channel (left), weir and piers (right) BUT [31].
3.2.2. Physical Model of a Fixed-Crest Weir with Flap Gate (Case B)
The Case B geometry was reproduced using a 1:17 sectional physical model installed 
in a laboratory flume, which was 10 m long and 0.4 m wide (Figure 7). Individual model 
parts were 3D printed from Polyethylene Terephthalate Glycol (PTG) material and glued 
together. The experimental flume walls were made from glass, and the bottom was from 
polished stainless steel. 
 
Figure 7. Experimental setup of the weir (case B).
https://doi.org/10.3390/w18212725

---
## Page 9

Water 2026, 18, 2725
9 of 29
In addition to standard hydraulic measurements, detailed velocity measurements were 
obtained using Laser Doppler Anemometry (LDA). Velocity profiles were measured at 
selected vertical sections positioned 70 mm from the transparent sidewall of the flume. 
These measurements were performed at specific boundary conditions summarized in 
Section 4.3, with boundary conditions (inflow discharge Q and outflow depth h) specified 
in (Section 3.4).
3.3. Velocity Field Measurements (LDA)
To independently assess the velocity field predicted by the depth-averaged SWE model, 
detailed velocity measurements were performed in Case B using 2D Laser Doppler Anemom-
etry (2D LDA). Measurements were obtained in longitudinal (x-velocity) and vertical (z-
velocity) components in selected vertical profiles. The total velocity vector was the result of 
the vector sum of the x and z-velocity components. The LDA measurement system consisted 
of a FlowExplorer DPSS 300 2D unit, which contains two DPSS lasers (diode-pumped solid-
state lasers) emitting at wavelengths of 532 nm (green) and 561 nm (yellow), each with an 
adjustable power of up to 300 mW. A 300 mm front lens was used. The system also included 
a BSA F600 2D processor and a control computer running BSA Flow Software v.6.60. All 
components were made by Dantec Dynamics [33]. Additional particle seeding of water was 
not necessary, as the water in the laboratory circuit contained enough suitable particles.
Velocity measurements were conducted at selected vertical profiles located 70 mm 
from the flume sidewall. This position allows for measurements much closer to the model’s 
surface and to the water free surface interface than when using reference vertical lines in 
the channel plane of symmetry (Figure 8). To verify that the sidewall did not influence the 
measurements, profiles measured 70 mm from the transparent wall were compared with 
corresponding profiles in the channel center. The profiles showed negligible deviations 
for the tested conditions, supporting the conclusion that the measurement location was 
within the turbulent core and was not measurably affected by the channel sidewall. In the 
HEC-RAS 2D model [29], boundary resistance is represented through Manning’s roughness 
assigned to computational cell faces; the model does not explicitly resolve the lateral velocity 
boundary layer at the flume walls. Thus, the LDA comparison supports the measurement 
location, while sidewall friction is not represented as a separately resolved effect in the 
numerical model. For each selected profile (vertical section), 10 to 14 measurement points 
were selected, evenly distributed along the height above the model surface down to the 
water surface. At each measurement point, the velocity component in the direction of 
flow was measured using a green laser, which allowed for reconstruction of the vertical 
velocity distribution near the weir crest and in the subsequent stilling basin. The vertical 
velocity component was also measured simultaneously at each measurement point except 
for the immediate vicinity of the model surface and the water free surface interface using a 
yellow laser. Measurements were performed under four hydraulic conditions representing 
unsubmerged, partially submerged, and submerged flow regimes. The corresponding inlet 
discharges ranged from 0.0072 to 0.0458 m3 ·s−1 , and the investigated submergence ratios 
covered the interval from hz /hk = −0.62 to hz /hk = 1.67.
For each measurement point, velocity samples were recorded during an acquisition 
period of 30 s, resulting in a record of several thousand validated velocity samples. The 
recorded Doppler signals were processed using BSA Flow Software, yielding time-averaged 
velocity values and velocity fluctuations, at each measurement point, separately for the 
horizontal and vertical components of velocity.
https://doi.org/10.3390/w18212725

---
## Page 10

Water 2026, 18, 2725
10 of 29
 
Figure 8. LDA measurement.
The measured velocity profiles were subsequently compared with streamwise depth-
averaged velocities predicted by the 2D SWE model. The resulting measurements were used 
to determine under which hydraulic conditions a depth-averaged representation remains 
adequate. The velocity measurements provide an independent dataset for interpreting the 
trends observed in the hydraulic performance analysis.
3.4. Numerical Analysis
The incompressible depth-average mass and momentum equations were solved in 
the 2D domain Ω, using the HEC-RAS 2D finite-volume solver (FVM), which employs a 
Eulerian–Lagrangian scheme (SWE-ELM) [29,34]. The formulation is based on hydrostatic 
pressure and depth-averaged momentum conservation with negligible vertical accelerations, 
consistent with conventional shallow-water theory [29].
Subgrid turbulence was represented using the conservative form of the parabolic 
Smagorinsky-Lilly eddy viscosity model, in which turbulent viscosity is proportional to 
local shear velocity, depth, strain rate, and mesh size [29,34] in the form:
𝜈𝑡= 𝐷𝑢∗ℎ+ (𝐶𝑠Δ)2|𝑆|
(17)
where 𝜈t is turbulent viscosity, D is the diffusion coefficient tensor (with mixing coefficients 
set to DL = 0.3 and DT = 0.1), u* is shear velocity, h is depth, CS is the Smagorinsky coefficient 
(set to 0.05), Δ is the side length of a quad mesh element, and |S| is the strain rate tensor. 
This approach provides additional numerical diffusion but does not explicitly resolve 3D 
velocity structures. The HEC-RAS geometry used the same physical dimensions as the 
corresponding laboratory model: 1:50 prototype scale for Case A and 1:17 for Case B 
(Figure 9). Numerical predictions were compared directly with measurements from those 
physical models. Bed topography is represented as a continuous bathymetric surface with 
elevations ranging from approximately ±0.00 to 0.26 m (case A) respectively ±0.00 to −0.20 
(case B), as indicated by the color scale. The upstream channels exhibit gentle curvature 
and a gradually varying bed slope, providing a realistic approach to flow conditions. The 
weir structure from case A forms the primary hydraulic control and consists of a crest, 
https://doi.org/10.3390/w18212725

---
## Page 11

Water 2026, 18, 2725
11 of 29
abutments, and a central pier. For case B, the structure is formed from a crest and flap gate 
in a lowered position. Downstream of the crest, the bed rises sharply to form an energy 
dissipation basin before transitioning to a more uniform tailwater reach. This geometric 
configuration ensures that all key hydraulic characteristics (approach alignment, possible 
horizontal flow contraction, crest geometry, and tailwater control) are represented with 
sufficient fidelity for accurate 2D SWE hydraulic simulations.
 
(a) 
 
(b) 
Figure 9. Weir and channel geometries: (a) Case A; (b) Case B.
The computational domain was discretized using quadrilateral cells with resolution 
ranging from 20 to 200 cells per channel width. Mesh convergence was evaluated by grid 
convergence index (GCI) [35] and additionally the variation in the dimensionless ratio of 
headwater h to weir crest width b as h/b as a function of domain Ω (Figure 10) discretization 
rate Δi /Δbase (where Δi is the applied computational domain quad resolution from 0.02 ×
0.02 m up to 0.0025 × 0.0025 m and Δbase is the base computational domain quad resolution 
0.02 × 0.02 m). The governing equations, discretization procedures, numerical solver, and 
user interface are implemented in the HEC-RAS 7.0.1 computational system. All other 
model parameters not explicitly defined were kept at their default settings [29].
The effect of bottom and wall shear stress 𝜏b is modeled using the Gauckler–Manning 
coefficient n, whose value was assigned to the wetted surface of the computational domain 
Ω [29]. Gauckler–Manning coefficient values were selected for case A from the results of 
experimental research BUT [31] (Figure 11); for case B, a constant value of n = 0.01 was 
selected, generally representing hydraulically smooth laboratory flume surfaces [36,37]. 
The Gauckler–Manning coefficient was held constant throughout all computations without 
further calibration.
https://doi.org/10.3390/w18212725

---
## Page 12

Water 2026, 18, 2725
12 of 29
(a) 
(b) 
Figure 10. Extent of Ω domain and applied boundary conditions: (a) Case A; (b) Case B.
Figure 11. Gauckler–Manning coefficient n based on physical model for case A.
Conditions applied at the domain Ω boundaries followed by the experimental configu-
ration (Figure 8). At the inlet boundary ΓI , discharge Q and energy grade line Ie = 0.001 
(case A) and Ie = 0.002 (case B) were prescribed. The energy grade line was adjusted to 
these values to respect the extrapolated energy line slope downstream of the inlet boundary 
ΓI . At the outflow boundary ΓO , the water depth h was specified according to each discharge 
condition. A free-slip condition was applied along solid boundaries ΓW [34]. A complete 
set of boundary values used in the simulations is given in Table 1. The model was initialized 
with zero depth of water and zero velocity throughout the domain, i.e., h (x, y) = 0 and v 
(x, y) = 0. Simulations were continued until steady conditions were reached, as assessed 
by a stable discharge Q outflow boundary ΓO , water surface elevations and velocities that 
remained constant over time.
https://doi.org/10.3390/w18212725

---
## Page 13

Water 2026, 18, 2725
13 of 29
Table 1. Boundary condition values.
(A) Case A
(B) Case B
𝚪I 
𝚪O 
𝚪I 
𝚪O 
Q(x, y, 
t)
Ie 
h(x, y, t)
Q(x, y, t) *
Ie 
series of h(x, y, t) *
(m3 /s)
(m)
(m3 /s)
0.002
0.0011
0.001
0.015
0.0068
#
0.0023
0.025
0.0083
•
0.0034
0.032
0.0104
Δ
0.0057
0.042
0.0131
▴
0.0079
0.051
0.0172
□
0.0113
0.062
0.0211
■
0.0170
0.075
0.0258
 
0.0217
0.084
0.0299
 
0.0283
0.091
0.0364
+
0.0339
0.097
0.0420
×
0.0396
0.102
0.0488
 
0.0441
0.105
* Boundary conditions for case B, symbols correspond to discharge Q
For mesh convergence analysis, in case A, boundary conditions from Table 1 were 
used. In case B, specific boundary conditions were selected to cover selected flow regimes 
(Table 2). 
Table 2. Boundary conditions for case B mesh convergence.
𝚪I 
𝚪O 
Flow Regime
Q(x, y, t)
Ie 
h(x, y, t)
hz /hk 
submergence
(m3 /s)
0.002
(m)
0.0072
0.121
−0.62
unsubmerged
0.0147
0.176
0.69
partially submerged
0.0228
0.222
1.19
submerged
0.0458
0.322
1.67
submerged
3.5. Validation Metrics
Model performance was evaluated through direct comparison between numerical 
predictions and corresponding experimental measurements obtained for Cases A and B. All 
measurements and comparisons are made under the assumption of steady flow and results 
correspond to time-averaged data. Four complementary validation criteria were employed:
3.5.1. Mesh Convergence and Headwater Elevation Error
For mesh convergence analysis, the estimated percentage error in the h/b ratio is 
evaluated, following standard grid-convergence index (GCI) reporting practice [35], and 
additionally in relation to the rate of discretization as:
ℎ/𝑏error =
|(ℎ/𝑏)Δ𝑖−(ℎ/𝑏)Δ𝑖+1|
(ℎ/𝑏)Δ𝑖
·100
(18)
https://doi.org/10.3390/w18212725

---
## Page 14

Water 2026, 18, 2725
14 of 29
where (ℎ/𝑏)Δ𝑖—h/b ratio from currently applied computational domain quad resolution, 
(ℎ/𝑏)Δ𝑖+1—h/b ratio from previously applied computational domain. The objective of the 
convergence analysis was to identify a mesh resolution for which further grid refinement 
produced negligible changes in the computed solution while maintaining reasonable com-
putational efficiency. The CGI was in both cases reported from the last three finest grids. It 
is assumed that the velocity field converges with the convergence of the h/b ratio.
Simulated upstream headwater elevations were compared at an identical gauge location 
as in the experimental model.
3.5.2. Discharge Coefficient CD 
The discharge coefficient for each discharge was computed as [36]:
𝐶𝐷= 3
2·
𝑄
𝑏·√2𝑔·ℎ0
3/2
(19)
where h0 is the energy head calculated as:
ℎ0 = ℎ+ 𝑣2
0
2𝑔
(20)
where v0 is the approach velocity at the headwater h gauge location, and b is the width of the 
crest. Computed discharge coefficients were subsequently compared with experimentally 
derived values.
3.5.3. Relative Discharge Coefficient CD ,error 
Relative deviations between numerical and experimental discharge coefficients were 
evaluated using:
𝐶𝐷,error = |𝐶𝐷,SWE −𝐶𝐷,EXP|
𝐶𝐷,EXP
·100
(21)
where CD ,SWE is the discharge coefficient from the 2D SWE-ELM model (Section 4.2) and 
CD ,EXP is the discharge coefficient from the physical model (Section 4.1).
3.5.4. Velocity Field Validation Using LDA Measurements
For Case B, depth-averaged velocities were compared with LDA measurements ob-
tained under representative unsubmerged, partially submerged, and submerged flow condi-
tions. Streamwise (vx ) and vertical (vz ) velocity vectors were compared with 2D SWE-ELM 
model depth-averaged according to ISO standard [38]. The relative error between the 
depth-averaged LDA and 2D SWE-ELM calculations was assessed as:
𝑣error = |𝑣𝑥,SWE −𝑣𝑥,LDA|
𝑣xLDA
·100
(22)
where vx ,SWE is the depth-averaged x-velocity from the 2D SWE model (Section 4.4) and 
vx ,LDA is the depth-averaged x-velocity from LDA measurements (Section 4.4).
To support the transition threshold (hz /hk ≥ 1) to streamwise-dominant motion (paral-
lel flow). Ratios |vz ,LDA /vx ,LDA | of depth-averaged streamwise (vx ,LDA ) and vertical (vz ,LDA ) 
velocities from LDA measurements were evaluated for each stationing.
3.5.5. Statistical Identification of the Transition Ratio of the hz /hk Threshold
The accuracy criterion was defined as an absolute CD,error not exceeding 5%. For 
both Case A (12 points) and Case B (68 points), prediction outcomes were classified as 
either successful (∣error∣≤ 5%) or unsuccessful (∣error∣ > 5%). The transition ratio hz /hk 
was estimated separately for Cases A and B using a binary change-point model. The 
https://doi.org/10.3390/w18212725

---
## Page 15

Water 2026, 18, 2725
15 of 29
change point was selected by maximum likelihood as the threshold that best separated 
the successful and unsuccessful observations [39]. This approach was selected because 
the objective was to determine the location of a transition boundary rather than to fit a 
continuous probability–response relationship.
Uncertainty was estimated using 5000 bootstrap resamples of the observations, and 
the 2.5th and 97.5th percentiles of the bootstrap estimates were used as the 95% confidence 
interval (CI) [40]. A threshold was reported only when the change point was identifiable 
within the observed range of hz /hk and supported by the bootstrap analysis.
3.5.6. Interpretation of the Identified Submergence Threshold
The submergence ratio hz /hk together with the relative submergence depth Froude 
number Frz = vz 2 /(ghz ) were used to interpret variations in model performance across 
different hydraulic regimes.
4. Results and Discussion
The predictive capability of the 2D SWE-ELM model was assessed using hydraulic, 
numerical, and velocity-based performance indicators:
Evaluation of mesh convergence to eliminate numerical discretization errors (Section 4.1), 
comparison of simulated and measured rating curves h(Q), comparison of discharge coef-
ficients CD from the numerical model and the physical experiment, evaluation of the CD 
relative error in the entire range of discharges (Section 4.2), statistical identification of the 
transition ratio hz /hk with bootstrap confidence intervals (Section 4.3), validation of the 
2D SWE-ELM velocity field against LDA measurements (Section 4.4) and identification of 
submergence threshold (Section 4.5).
4.1. Mesh Independence
Grid convergence was achieved at a cell size of 0.01 m for Case A and 0.004 m for Case 
B (which is approximately 100 cells per channel width), corresponding to a refinement ratio 
of Δ4 /Δbase = 0.1 (case A) or 0.2 (case B). Further refinement to a smaller cell size (Δ5 /Δbase ) 
produced changes of less than 1.5% for case A and 1% for case B in the dimensionless 
headwater ratio h/b, as shown in Figure 12. Because additional refinement produced 
only marginal changes in the solution, these resolutions were adopted for all subsequent 
simulations. Case A contained a total of 103 438 cells and Case B a total of 91 000 cells. The 
calculated CGI for the chosen refinement ratios is between 0.01 and 2.55% for both cases 
and the asymptotic range of convergence (ARC) is satisfied. The ARC values are close to 1 
(Table 3) [34].
4.2. Headwater Elevation and Discharge Coefficients
Comparison of measured and simulated headwater elevations h (Figure 13) together 
with discharge coefficients CD (Figure 14a) indicates that the numerical model reproduces 
the experiments accurately at high submergence ratios hz /hk , whereas at low submergence 
ratios the prediction errors progressively exceed the adopted ± 5% accuracy criterion 
(Figure 14b). For Case A, the relative discharge coefficient error CD,error exceeded 20% 
under zero submergence conditions and increased further as relative submergence depth hz 
decreased. The largest discrepancy occurred for the smallest discharge investigated, where 
the relative error CD,error reached approximately 157% (off scale in Figure 14b), although, in 
this state, the values of Re = 1500 and We = 5.1 are so low that the results may be affected 
by surface tension [30,32]. A similar trend was observed for Case B, where the adopted 
accuracy criterion was no longer satisfied once the submergence ratio hz /hk decreased. The 
https://doi.org/10.3390/w18212725

---
## Page 16

Water 2026, 18, 2725
16 of 29
transition ratios separating the accurate and inaccurate regimes are determined statistically 
for both cases in Section 4.3.
Table 3. GCI report [34].
Case
𝚪I 
𝚪O 
𝚫I (m)
p
Pr𝚫 =0 
GCI
ARC
Q(x, y, t)
Ie 
h(x, y, t)
0.02
0.01
0.005
𝚫0.005–0.01 
𝚫0.01–0.02 
(m3 /s)
(m3 /s)
(h/b)𝚫i
(%)
A
0.0011
0.001
0.015
0.16503
0.16919
0.17030
1.90
0.17071
0.30
1.11
0.93
0.0023
0.025
0.15291
0.15669
0.15770
1.90
0.15807
0.29
1.09
0.93
0.0034
0.032
0.13700
0.14047
0.14140
1.90
0.14174
0.30
1.12
0.93
0.0057
0.042
0.12025
0.12347
0.12430
1.95
0.12459
0.29
1.12
0.97
0.0079
0.051
0.10100
0.10625
0.10760
1.96
0.10807
0.54
2.10
0.97
0.0113
0.062
0.08360
0.08719
0.08810
1.97
0.08841
0.44
1.73
0.98
0.0170
0.075
0.06263
0.06563
0.06640
1.95
0.06667
0.51
1.96
0.97
0.0217
0.084
0.04900
0.05156
0.05225
1.90
0.05250
0.60
2.24
0.93
0.0283
0.091
0.03823
0.04063
0.04125
1.94
0.04147
0.67
2.55
0.96
0.0339
0.097
0.02700
0.02844
0.02880
1.99
0.02892
0.53
2.10
0.99
0.0396
0.102
0.01991
0.02094
0.02121
1.91
0.02131
0.58
2.19
0.94
0.0441
0.105
0.01215
0.01250
0.01259
1.95
0.01262
0.31
1.20
0.97
B
0.0072
0.002
0.121
0.11544
0.11593
0.11627
1.82
0.11703
0.81
1.17
0.96
0.0147
0.176
0.18186
0.18260
0.18309
2.00
0.18407
0.67
1.00
1.00
0.0228
0.222
0.24191
0.24240
0.24273
1.98
0.24339
0.34
0.51
1.00
0.0458
0.322
0.44387
0.44389
0.44390
1.85
0.44393
0.01
0.01
0.97
 
(a) 
(b) 
 
(c) 
(d) 
Figure 12. Mesh-convergence analysis: (a) h/b for Case A; (b) relative change in h/b Case A, (c) h/b 
for Case B, (d) relative change in h/b Case B.
https://doi.org/10.3390/w18212725

---
## Page 17

Water 2026, 18, 2725
17 of 29
 
(a) 
(b) 
Figure 13. Comparison of measured and simulated upstream water levels: (a) Case A (# h(hz /hk ) 
physical experiment [31], • h(Q) physical experiment [31], — h(hz /hk ) 2D SWE-ELM model, h(Q) 
2D SWE-ELM model); (b) Case B (symbols [• Δ ▴□■
    + ×] represent physical experiments 
for different discharges (as seen in Table 1), — 2D SWE-ELM model).
 
(a) 
(b) 
Figure 14. Comparison of discharge coefficients and associated relative errors: (a) CD comparison 
(• CD compared to case A experiment [31], # CD compared to case B experiment, — confidence line, 
−−− + 5%, + 10%); (b) CD ,error from experiment (• CD from the 2D SWE-ELM model compared to 
physical case A experiment [31], # CD from the 2D SWE-ELM model compared to physical case B 
experiment).
4.3. Statistical Evaluation of the Transition Ratio hz /hk 
The transition ratio hz /hk , at which the agreement between the 2D SWE-ELM model 
and the physical experiments changes from predominantly unsuccessful to predominantly 
successful with respect to the ±5% accuracy criterion, was identified using the procedure 
described in Section 3.5.5. The results are summarized in Table 4 and Figure 15.
https://doi.org/10.3390/w18212725

---
## Page 18

Water 2026, 18, 2725
18 of 29
Table 4. Observations meeting the ±5% criterion (number meeting/total number) in bins of hz /hk , 
and the estimated transition.
hz /hk 
Case A
Case B
< 0
0/4
1/17
0–0.75
0/3
2/14
0.75–1.0
5/5
0/6
≥1.0
no data (max. 0.81)
30/31
Estimated transition ratio
0.70–0.77 
(transition interval)
0.97 (95% CI 0.91–1.04)
Figure 15. CD ,error from experiment with the identified transition ratios (• CD from the 2D SWE-ELM 
model compared to physical case A experiment [31], # CD from the 2D SWE-ELM model compared 
to physical case B experiment, – – – 5% accuracy criterion, — case B transition (hz /hk = 0.97) with its 
95% bootstrap confidence interval 0.91–1.04 shown as the dark band, light band: case A transition 
interval 0.70–0.77 between the highest failing and the lowest passing observation; case A observations 
above 10% are not shown).
In Case A, the transition was constrained to the interval 0.70–0.77, bounded by the 
highest failing and the lowest passing observation. No Case A observations were available 
above this interval; the highest ratio observed was hz /hk = 0.81. Owing to the small sample, 
the Case A result is therefore an interval rather than a point estimate.
In Case B, the success fraction increased from 3/37 below to 30/31 above the estimated 
change point at hz /hk = 0.97 (95% CI 0.91–1.04; see Table 4 and Figure 15). Successes and 
failures nevertheless overlapped: seven observations exceeded the 5% error criterion with 
six between 0.75 and 0.91 and one at 1.75, while three observations below the change point 
met it. The change therefore represents a shift in the likelihood of achieving the target 
accuracy, not an absolute boundary. The Case B estimate is consistent with the theoretical 
force-balance value hz /hk ≈ 1 (Section 3.1.2), whereas the classical criterion hz /hk ≥ 2 [14] 
lies far outside its confidence interval.
https://doi.org/10.3390/w18212725

---
## Page 19

Water 2026, 18, 2725
19 of 29
4.4. Velocity Validation Using LDA Measurements
To investigate the hydraulic mechanisms governing SWE-ELM model performance, nu-
merically resolved depth-averaged velocities were compared with Laser Doppler Anemom-
etry (LDA) measurements obtained from the physical model of Case B. Unlike headwater 
elevations and discharge coefficients, which provide integral measures of model accuracy, 
velocity measurements provide direct information about the internal flow structure and 
its compatibility with depth-averaged modelling. The comparison therefore serves not 
only as a validation of the numerical model but also as an experimental assessment of 
the flow conditions required for reliable SWE-ELM predictions. The measurements were 
performed for four representative hydraulic conditions covering the entire investigated 
range of submergence ratios, from unsubmerged (hz /hk = −0.62) to fully submerged flow 
(hz /hk = 1.67). For each condition, vertical profiles of velocity were measured at selected 
stationing and compared with depth-averaged velocities predicted by the 2D SWE-ELM 
model. Total velocity magnitude was additionally compared with the streamwise velocity 
component to assess the significance of secondary flow motion. In all comparisons between 
computed and measured velocities (Figures 16–23), further significant velocity deviations 
occur in the flow region at stationing 0.310 to 0.852 m, where the SWE-ELM model is, 
naturally, unable to resolve the streamline separation and the hydraulic jump.
For the unsubmerged and partially submerged regimes hz /hk = −0.62 and 0.69 
(Figures 16–19), the largest discrepancies between measured and simulated velocities were 
observed. The measured velocity profiles exhibited pronounced vertical gradients that 
were not reproduced by the depth-averaged 2D SWE-ELM model. In both cases, noticeable 
differences between the measured total velocity magnitude and the streamwise velocity 
component indicate the presence of significant vertical motion and flow contraction effects. 
These flow structures are associated with strong streamline curvature, enhanced vertical 
momentum exchange, and non-hydrostatic pressure distribution, features that are not ex-
plicitly represented within the SWE-ELM framework. Although the discrepancies were less 
pronounced for the partially submerged condition hz /hk = 0.69 (Figures 18 and 19), sub-
stantial deviations from the depth-averaged predictions remained evident. The measured 
flow field therefore indicates that flow contraction effects remain important under both 
hydraulic conditions and contribute to the observed disagreement between measured and 
simulated velocity distributions.
 
Figure 16. Comparison of x-velocity components for Q(ΓI ) = 0.0072 m3 /s and h(ΓO ) = 0.121 
m (hz /hk = −0.62, unsubmerged regime; # LDA measurement, ▬ depth-averaged LDA, ▬ 2D 
SWE-ELM model).
https://doi.org/10.3390/w18212725

---
## Page 20

Water 2026, 18, 2725
20 of 29
 
Figure 17. Comparison of total velocity and x-velocity components from LDA measurement for 
Q(ΓI ) = 0.0072 m3 /s and h(ΓO ) = 0.121 m (hz /hk = −0.62, unsubmerged regime; # x-velocity, 
▬ total velocity).
 
Figure 18. Comparison of x-velocity components for Q(ΓI ) = 0.0147 m3 /s and h(ΓO ) = 0.176 m 
(hz /hk = 0.69, partially submerged regime; # LDA measurement, ▬ depth-averaged LDA, ▬ 2D SWE-
ELM model).
 
Figure 19. Comparison of total velocity and x-velocity components from LDA measurements for 
Q(ΓI ) = 0.0147 m3 /s and h(ΓO ) = 0.176 m (hz /hk = 0.69, partially submerged regime; # x-velocity, 
▬ total velocity).
 
Figure 20. Comparison of x-velocity components for Q(ΓI ) = 0.0228 m3 /s and h(ΓO ) = 0.222 m
(hz /hk = 1.19, submerged regime; # LDA measurement, ▬ depth-averaged LDA, ▬ 2D 
SWE-ELM model).
https://doi.org/10.3390/w18212725

---
## Page 21

Water 2026, 18, 2725
21 of 29
 
Figure 21. 
Comparison of total velocity and x-velocity components from LDA measure-
ments for Q(ΓI ) = 0.0228 m3 /s and h(ΓO ) = 0.222 m (hz /hk = 1.19, submerged regime; # x-
velocity, ▬ total velocity).
 
Figure 22. Comparison of x-velocity components for Q(ΓI ) = 0.0458 m3 /s and h(ΓO ) = 0.322 m
(hz /hk = 1.67, submerged regime; # LDA measurement, ▬ depth-averaged LDA, ▬ 2D 
SWE-ELM model).
 
Figure 23. Comparison of total velocity and x-velocity components from LDA measurement 
for Q(ΓI ) = 0.0458 m3 /s and h(ΓO ) = 0.322 m (hz /hk = 1.67, submerged regime; # x-velocity, 
▬ total velocity).
Significantly, an improved agreement was obtained for the submerged conditions cor-
responding to hz /hk = 1.19 and 1.67 (Figures 20–23). Under both conditions, the measured 
velocity profiles exhibited substantially reduced vertical variability and approached the 
depth-averaged velocities predicted by the 2D SWE-ELM model. Furthermore, differences 
between the measured total velocity magnitude and the streamwise velocity component 
became small to negligible, indicating that vertical velocity components were progressively 
https://doi.org/10.3390/w18212725

---
## Page 22

Water 2026, 18, 2725
22 of 29
suppressed. As a result, the flow field became increasingly dominated by streamwise motion 
and approached conditions compatible with depth-averaged representation. The highest 
agreement was achieved for the most submerged condition, hz /hk = 1.67 (Figures 22 and 23), 
where the numerical predictions closely followed the measured velocity profiles throughout 
the investigated depth, and the velocity vector was oriented almost entirely in the streamwise 
direction. The observed flow structure is therefore consistent with the assumptions under-
lying the 2D SWE-ELM equations. These observations are qualitatively consistent with 
the improved agreement observed at higher submergence, but they do not independently 
establish the transition ratio.
The gradual evolution of the measured velocity field from strongly contracted con-
ditions to a predominantly streamwise flow regime provides a physical explanation for 
the observed variation in SWE-ELM performance. As the tailwater level increases, the free 
nappe is progressively suppressed, and vertical accelerations decrease. This reduces stream-
line curvature and promotes a more hydrostatic pressure distribution. Agreement between 
simulations and measurements improves as the flow increasingly satisfies the assumptions 
underpinning depth-averaged modelling. Finally, the LDA measurements demonstrate 
that the applicability of the SWE-ELM model should be interpreted primarily in terms of 
flow structure rather than solely in terms of discharge prediction error. While satisfactory 
agreement in water level or discharge may occasionally occur at lower submergence ratios, 
the velocity measurements reveal that the underlying flow physics can already deviate 
substantially from the assumptions of depth-averaged theory. The transition identified near 
hZ /hk ≈ 1.0 (Section 4.3) therefore represents not only an empirical accuracy threshold but 
also a physically based boundary separating non-parallel 3D flow from conditions that can 
be adequately represented using SWE-ELM.
The trend of decreasing errors between the depth-averaged LDA and the calculation 
as the hz /hk ratio increases is evident from Figure 24. The largest deviations occur at 
station x = 0.181 to 0.852, where the 2D SWE-ELM model is unable to resolve streamline 
curvature within the range hz /hk from –0.67 to 0.69 and it fails to capture hydraulic jump 
momentum development for all regimes. In the range hz /hk from 1.19 to 1.67, it can be seen 
that the deviations continue to decrease at all stations, as the flow becomes dominant in the 
streamwise direction.
Figure 24. Comparison of depth-averaged x-velocity errors (# hz /hk = −0.62, • hz /hk = 0.69, 
□ hz /hk = 1.19, ■ hz /hk = 1.67).
Figure 25 supports the threshold hz /hk ≈ 1 defining generally streamwise-dominant and 
parallel motion as the ratio |vz ,LDA /vx ,LDA | decreases. In conjunction with Figures 21 and 23, 
it can be seen that near the weir crest at stationing x from −0.1 to 0.4, for hz /hk = −0.62 and 
0.69, there is a significant vertical component causing the two most pronounced errors in 
the 2D SWE-calculated velocities (Figure 24). For hz /hk ratios of 1.19 and 1.67, the vertical 
component is weaker (Figure 25) and for hz /hk = 1.67 this results in lower discrepancy 
https://doi.org/10.3390/w18212725

---
## Page 23

Water 2026, 18, 2725
23 of 29
between depth-averaged LDA and 2D SWE model velocities (Figure 24). In the regime of 
hz /hk = 1.19, the relatively low ratio |vz ,LDA /vx ,LDA | (Figure 25) does not correlate as well 
with the velocity errors verror (Figure 24) since at station x = 0.181, there is a significant 
streamline separation from the flap gate (Figure 20), which the 2D SWE model is unable 
to capture. In the hz /hk = 1.67 condition, a weaker separation above the flap gate is also 
present (Figure 22), but the momentum transfer is apparently not as pronounced and the 
error in the 2D SWE velocity is reduced (Figure 24).
Figure 25. Comparison of depth-averaged x and z-velocity ratios |vz ,LDA /vx ,LDA | (# hz /hk = −0.62, 
• hz /hk = 0.69, □ hz /hk = 1.19, ■ hz /hk = 1.67).
4.5. Identified Submergence Threshold
The results indicate that the predictive performance of the 2D SWE-ELM model is 
controlled primarily by the submergence ratio hz /hk . Figure 26a shows that Knapp’s [14] 
classical criterion for hydrostatic flow conditions hz /hk ≥ 2 is considerably more rigorous 
than both the theoretical estimate derived in this study hz /hk ≈ 1 and the statistically 
identified transition ratios, hz /hk = 0.70–0.77 for Case A and hz /hk = 0.97 (95% CI 0.91–1.04) 
for Case B (Section 4.3). Case B represents a laterally uniform flume configuration with 
predominantly longitudinal flow; therefore, significant lateral flow effects are not expected, 
and this case does not assess lateral flow variations. Its relevance is that the terrain-based, 
depth-averaged 2D SWE-ELM model reproduces the overflow response without prescribing 
an empirical discharge coefficient. This differs from conventional approaches based on a 1D 
weir equation, which require the selection of such a coefficient. Case B therefore evaluates 
the model’s performance for the tested overflow conditions, rather than demonstrating an 
advantage in resolving lateral effects or superiority over a 1D model.
The combined numerical and experimental results indicate that satisfactory agreement 
between simulations and measurements is maintained down to approximately hz /hk ≈ 0.75 
in Case A and hz /hk ≈ 1 in Case B (Section 4.3), below which vertical flow contraction effects 
increasingly influence hydraulic behavior, and the governing assumptions underlying the 
SWE-ELM formulation become progressively less representative of the actual hydraulic 
conditions. Theoretical estimates and laboratory observations exhibit consistent trends 
across the investigated range of relative submergence depth Froude numbers Frz and sub-
mergence ratios, indicating good overall agreement between theoretical expectations and 
observed hydraulic response within the investigated domain (Figure 26b).
https://doi.org/10.3390/w18212725

---
## Page 24

Water 2026, 18, 2725
24 of 29
 
(a) 
(b) 
Figure 26. Parallel flow limits: (a) 2D SWE-ELM model applicability limits (— implicit solution 
of Equation (2), # f 1 and □ f 2 from case A physical experiment BUT [31] computed from Equa-
tions (8)–(14), • f 1 and ■ f 2 from case B physical experiment computed from Equations (8)–(14); 
(b) Compliance of results from the theoretical approach and physical experiment (— implicit solution 
of Equation (2), # f 1 and □ f 2 from case A physical experiment BUT [30] computed from Equations 
(8)–(14), • f 1 and ■ f 2 from case B physical experiment computed from Equations (8)–(14).
The identified transition criteria should be interpreted in the context of the adopted 
model parameterization, which employed physically representative roughness values and 
standard HEC-RAS turbulence and diffusion coefficients, and a free-slip wall condition. A 
systematic sensitivity analysis of alternative parameter settings was beyond the scope of 
the present work.
The mesh-convergence analysis showed that further refinement changed the dimen-
sionless headwater ratio h/b by less than 1.5% for Case A and 1% for Case B (Section 3.5.1; 
Table 3; Figure 12b). This supports the selected mesh resolutions for the evaluated head-
water results, although it does not independently demonstrate mesh convergence of all 
local velocity structures near the weir. The turbulence and diffusion settings were retained 
at their standard HEC-RAS values and were not varied. HEC-RAS guidance describes 
calibration of mixing parameters using spatially distributed velocity measurements [29]. 
In this study, the LDA measurements were used to evaluate model performance, not to 
calibrate those parameters. The effect of alternative turbulence settings on the reported 
transition ratios therefore remains unquantified.
The LDA measurements show vertical velocity gradients and flow structures that are 
not represented by the depth-averaged model. These observations are consistent with 
limitations associated with the hydrostatic, depth-averaged formulation, but they do not 
isolate the contribution of the hydrostatic assumption from other sources of model error. 
Accordingly, the observed discrepancies cannot be attributed uniquely to this assumption. 
A comparison with a non-hydrostatic or Boussinesq-type depth-averaged model, or with a 
3D CFD reference for a low-submergence condition, would help distinguish these effects.
5. Conclusions
This study investigated the hydraulic conditions under which the 2D SWE-ELM model 
can reliably predict flow over fixed-crest weirs. The investigation combined laboratory 
measurements, depth-averaged numerical simulations, theoretical analysis, and detailed 
https://doi.org/10.3390/w18212725

---
## Page 25

Water 2026, 18, 2725
25 of 29
velocity measurements using LDA. Two prototype weir configurations representative of 
regulated Central European rivers were examined over a broad range of tailwater conditions.
The results demonstrate that the submergence ratio hz /hk provides a useful parameter 
for defining the range within which the 2D SWE-ELM approach can adequately represent the 
flow. For both investigated weir configurations, satisfactory agreement between measured 
and simulated discharge and water levels was obtained above a statistically estimated 
transition ratio, hz /hk = 0.70–0.77 for Case A and hz /hk = 0.97 (95% CI 0.91–1.04) for Case B, 
with the evaluated hydraulic characteristics generally remaining within the adopted ±5% 
accuracy criterion. In Case B, the transition represents a shift in the probability of meeting 
the criterion rather than a sharp boundary: 3 of 37 observations below and 30 of 31 above 
the change point met it. Below this range, the prediction accuracy deteriorated rapidly. 
Under zero-submergence conditions, the discharge coefficient error exceeded 20% for case 
A, while the error for pure unsubmerged overflow exceeded 150%.
The velocity measurements provide additional insight into the physical origin of 
this deterioration. Under unsubmerged and partially submerged conditions, the LDA 
measurements revealed pronounced vertical velocity gradients and substantial differences 
between the total velocity magnitude and the streamwise velocity component. These features 
indicate a significant contribution of vertical and 3D flow effects that cannot be explicitly 
resolved by a depth-averaged formulation. With increasing relative submergence depth, the 
velocity field became progressively dominated by the streamwise component, accompanied 
by improved agreement between the measured and simulated velocities. The velocity 
observations provide qualitative context for interpreting the change in model performance, 
but do not independently establish its transition ratio or isolate the contribution of non-
hydrostatic effects.
The experimentally identified transitions (hz /hk = 0.70–0.77 for Case A and 0.97 for Case 
B) are considerably lower than the submergence ratio associated with the classical parallel 
flow criterion proposed by Knapp [14]. The present results therefore indicate that modern 
finite-volume 2D SWE models can provide satisfactory predictions under substantially lower 
submergence than suggested by this classical criterion. The Case B change-point estimate 
is numerically close to the idealized specific-force reference value hz /hk = 1. Given the 
assumptions and omissions of that comparison (Section 3.1.2), this numerical agreement is 
suggestive and does not independently validate the physical transition. The consistent trends 
obtained from discharge measurements, water-level observations, theoretical analysis, and 
LDA measurements strengthen the interpretation that the identified threshold represents a 
transition from strongly contracted, vertically structured flow towards conditions that can 
be adequately represented by a depth-average model.
Based on the estimated change point in Case B (hz /hk = 0.97, 95% CI 0.91–1.04) and 
the observed success rate above this value (30 of 31 observations), a practical criterion of 
hz /hk ≥ 1 is recommended for 2D SWE terrain-model simulations of weir overflow. This 
recommendation is empirical rather than absolute and should be regarded as a guideline 
for achieving the desired level of accuracy. Its applicability to Case A remains uncertain 
because no observations were available above the transition region. Although all available 
Case A observations above hz /hk = 0.77 met the acceptance criterion, this dataset cannot 
verify whether the criterion would also be met at higher submergence ratios (hz /hk ≥ 1). For 
lower submergence ratios, increased uncertainty in predicted discharge and water levels 
should be expected, particularly where strong vertical contraction and non-hydrostatic flow 
effects are present.
The findings provide a physically supported basis for defining the applicability range 
of 2D SWE-ELM modelling of fixed-crest weirs and demonstrate the value of combining 
hydraulic measurements with velocity-field observations when assessing depth-averaged 
https://doi.org/10.3390/w18212725

---
## Page 26

Water 2026, 18, 2725
26 of 29
model limitations. Further research should investigate a wider range of crest geometries, 
approach-flow conditions, roughness characteristics, turbulence formulations, and tailwater 
regimes, and compare the SWE-ELM and SWE-EM solvers to determine the extent to which 
the identified transition can be generalized to other fixed-crest weir configurations and 2D 
SWE model formulations.
Author Contributions: J.S.: conceptualization, data curation, formal analysis, funding acquisition, 
investigation, resources, software, visualization, writing—original draft, review and editing. S.K.: 
methodology, project administration, validation, visualization, writing—original draft, review and 
editing. P.Z.: data curation, visualization, writing—review and editing. M.Š.: data curation, writing—
review and editing, funding acquisition. A.D.: supervision, writing—review and editing. All authors 
have read and agreed to the published version of the manuscript.
Funding: This research was funded by Brno University of Technology project FAST-S-25-8824, “Opti-
mization of components and appurtenant structures on dams in relation to their safety.”.
Data Availability Statement: The datasets presented in this article are not readily available because 
the data are part of an ongoing study. Requests to access the datasets should be directed to the 
corresponding author (kotaska.s@fce.vutbr.cz).
Conflicts of Interest: The authors declare no conflicts of interest.
Abbreviations
The following abbreviations are used in this manuscript:
b
Width of the weir crest (m)
B
Weir width (m)
CD 
Discharge coefficient (—)
CD ,error 
Relative deviation between the SWE and experimental discharge coefficients (—)
CD ,EXP 
Discharge coefficient from the physical model (—)
CD ,SWE 
Discharge coefficient from the 2D SWE model (—)
CS 
Smagorinsky coefficient (—)
D
Diffusion coefficient tensor (—)
DL 
Mixing coefficient longitudinal (—)
DT 
Mixing coefficient transversal (—)
f 1 
Left-hand function in the force-balance analysis (—)
f 2 
Right-hand function in the force-balance analysis (—)
F𝜌 ,1 
Gravitational force per unit width, upstream state (N/m)
F𝜌 ,2 
Gravitational force per unit width, downstream state (N/m)
FQ ,1 
Momentum force per unit width, upstream state (N/m)
FQ ,2 
Momentum force per unit width, downstream state (N/m)
Fr
Froude number (—)
Frz 
Relative submergence depth Froude number (—)
g
Gravitational acceleration (m/s2 )
h
Headwater depth (m)
ℎ
Water depth in the eddy-viscosity relation (m)
H
Bed elevation (m)
h0 
Energy head (m)
hk 
Critical depth (m)
hz 
Submergence depth relative to the weir crest (m)
h/b
Ratio of headwater depth to crest width (—)
h/b,error 
Percentage change in h/b between successive grids (—)
(h/b)Δ i , (h/b)Δi+ 1 
h/b from the current and the previously applied grid (—)
hz /hk 
Submergence ratio (—)
Ie 
Energy grade line at the inlet boundary ΓI (—)
n
Gauckler–Manning coefficient (s/m1/3 )
https://doi.org/10.3390/w18212725

---
## Page 27

Water 2026, 18, 2725
27 of 29
p
Order of convergence (—)
PrΔ = 0 
Richardson extrapolation at zero grid spacing (—)
Q
Discharge (m3 /s)
Re
Reynolds number (—)
|S|
Strain rate tensor (1/s)
t
Time (s)
u
Velocity magnitude (m/s)
u∗ 
Dimensionless shear velocity (—)
v
Mean cross-section velocity (m/s)
v0 
Approach velocity (m/s)
verror 
Relative error of depth-averaged x-velocity (—)
vk 
Critical velocity (m/s)
vx 
Longitudinal (x-direction) velocity component (m/s)
vx ,LDA 
Depth-averaged x-velocity from LDA measurements (m/s)
vz ,LDA 
Depth-averaged z-velocity from LDA measurements (m/s)
vx ,SWE 
Depth-averaged x-velocity from the 2D SWE model (m/s)
vz 
Vertical (z-direction) velocity component (m/s)
We
Weber number (—)
x
Longitudinal (x-direction) coordinate (m)
y
Transversal (y-direction) coordinate (m)
z
Vertical (z-direction) coordinate (m)
𝛼
Kinetic energy coefficient (—)
𝛽
Momentum correction factor (—)
Δ
Side length of a quad mesh element (m)
Δi /Δbase 
Mesh refinement ratio (—)
Γ
Boundary of the domain Ω (—)
ΓI 
Inlet boundary (—)
ΓO 
Outflow boundary (—)
ΓW 
Solid wall boundary with a free-slip condition (—)
𝜈t 
Turbulent viscosity (m2 /s)
Ω
2D computational domain (—)
𝜌
Fluid density (kg/m3 )
𝜏b 
Bottom and wall shear stress (N/m2 )
1D, 2D, 3D
One-, two-, three-dimensional
ARC
Asymptotic range of convergence
BSA
Burst Spectrum Analyzer
CFD
Computational Fluid Dynamics
CGI
grid convergence index
CI
Confidence interval
ČSN EN ISO 748
Czech Technical Standard implementing European Standard
DPSS
Diode-pumped solid-state
FVM
Finite-volume solver
GCI
Grid convergence index (%)
HEC-RAS
Hydrologic Engineering Center River Analysis System
ISO
International Organization for Standardization
IWR
Institute for Water Resources
LDA
Laser Doppler Anemometry
PTG
Polyethylene Terephthalate Glycol
SWE
Shallow-water equations
SWE-ELM
2D shallow-water equations with the Eulerian–Lagrangian scheme
SWE-EM
2D shallow-water equations with the Eulerian–Momentum scheme
ÚNMZ
Czech Office for Standards, Metrology and Testing
USACE
U.S. Army Corps of Engineers
https://doi.org/10.3390/w18212725

---
## Page 28

Water 2026, 18, 2725
28 of 29
References
1.
Jambor, F. Mögliche Erhöhung und Entwicklung der festen Wehrschwelle sowie Gestaltung der damit verbundenen Wehrkon-
struktion, insbesondere des Sektorwehres. Die Bautech. 1959, 36, 221–228. (In Germany)
2.
Felkel, L. Wasserspiegelmessungen an Einer Festen Wehrschwelle; Mitteilungsblatt der Bundesanstalt für Wasserbau: Karlsruhe, 
Germany, 1960. (In Germany)
3.
Laco, V. Research of Flow around Low Weir; VÚV Bratislava: Bratislava, Slovakia, 1963. (In Slovak)
4.
Doležal, L. Flow over a Low Weir of a Round Profile Study; VÚV Praha: Prague, Czech Republic, 1971. (In Czech)
5.
Hranice na Moravě. Město Hranice. 2026. Available online: https://www.mesto-hranice.cz/clanky/povodne-fotogalerie (accessed 
on 1 September 2026).
6.
Castro-Ogaz, O. Curvilinear flow over round-crested weirs. J. Hydraul. Res. 2008, 46, 543–547. [CrossRef]
7.
Heidarpour, M.; Habili, J.M.; Haghiabi, A.H. Application of potential flow to circular-crested weir. J. Hydraul. Res. 2010, 46, 
699–702. [CrossRef]
8.
Bos, M.G. Discharge Measurement Structures; International Institute for Land Reclamation and Improvement: Wageningen, The 
Netherlands, 1989.
9.
Chanson, H.; Montes, J.S. Overflow characteristics of circular crested weirs: Effects of inflow conditions. J. Irrig. Drain. Eng. 1998, 
124, 152–162. [CrossRef]
10.
Gebhardt, M.; Pfrommer, U.; Belzner, F.; Eisenhauer, N. Backwater effects of Jambor weir sill. J. Hydraul. Res. 2012, 50, 334–349. 
[CrossRef]
11.
Skalička, J. Calculation of the discharge through the weir at high submergence ratio. Vodn. Hospodářství 1981, 9, 237–242. 
(In Czech)
12.
Morris, H.M.; Wiggert, J.M. Applied Hydraulics in Engineering; Ronald Press Company: New York, NY, USA, 1972; 629p.
13.
Cea, L.; López-Núñez, A. Extension of the two-component pressure approach for modeling mixed free-surface-pressurized flows 
with the two-dimensional shallow water equations. Int. J. Numer. Methods Fluids 2020, 93, 628–652. [CrossRef]
14.
Knapp, F.H. Überfall und Durchfluss im Wasserbau: Eine Angewandte Hydraulik auf Physikalischer Grundlage; Verlag G. Braun: 
Karlsruhe, Germany, 1963. (In Germany)
15.
Schmocker, L.; Halldórsdóttir, B.R.; Hager, W.H. Effect of Weir Face Angles on Circular-Crested Weir Flow. J. Hydraul. Eng. 2011, 
137, 637–643. [CrossRef]
16.
Haddadi, H.; Rahimpour, M. A discharge coefficient for a trapezoidal broad-crested side weir in subcritical flow. Flow Meas. 
Instrum. 2012, 26, 63–67. [CrossRef]
17.
Nourani, B.; Arvanaghi, H.; Salmasi, F. Effects of different configurations of sloping crests and upstream and downstream ramps 
on the discharge coefficient for broad-crested weirs. J. Hydrol. 2021, 603, 126940. [CrossRef]
18.
Ulu, A.E.; Aydin, M.C.; Önen, F. Experimental and numerical analysis of weir structures in open channel flows. J. Sci. Technol. 
2021, 11, 51–59. [CrossRef]
19.
Shamkhi, M.S.; Tuama, R.J.; Azeez, M.K. Experimental and 3D numerical simulations of flow over a rounded edge-broad crested 
weir. AIP Conf. Proc. 2023, 2806, 040035. [CrossRef]
20.
Ahmadi, A.; Azimi, A.H. Effects of ramp slope and discharge on hydraulic performance of submerged hump weirs. Flow Meas. 
Instrum. 2024, 96, 102520. [CrossRef]
21.
Aein, N.; Njarchi, M.; Hazaveh, S.M.M.; Najafizadeh, M.M.; Zeighami, E. Simulation and prediction of discharge coefficient of 
combined weir–gate structure. Proc. Inst. Civ. Eng.—Water Manag. 2020, 173, 238–248. [CrossRef]
22.
Yildiz, A.; Yarbasi, G.E.; Yarar, A.; Marti, A.I. Modelling of broad crested weirs by using dynamic similarity and CFD. Rom. J. Ecol. 
Environ. Chem. 2020, 2, 86–98. [CrossRef]
23.
Malekzadeh, F.; Salmasi, F.; Abraham, J.; Arvanaghi, H. Numerical investigation of the effect of geometric parameters on discharge 
coefficients for broad crested weirs with sloped upstream and downstream faces. Appl. Water Sci. 2022, 12, 4–15. [CrossRef]
24.
Říha, J.; Duchan, D.; Zachoval, Z.; Erpicum, S.; Archambeau, P.; Pirotton, M.; Dewals, B. Performance of a shallow-water model 
for simulating flow over trapezoidal broad-crested weirs. J. Hydrol. Hydromech. 2019, 67, 322–328. [CrossRef]
25.
Ying, X.; Wang, S.S.Y. Evaluation of 2D shallow-water model for spillway flow with a complex geometry. J. Hydraul. Res. 2010, 48, 
265–268. [CrossRef]
26.
Dressler, R.F. New nonlinear shallow flow equations with curvature. J. Hydraul. Res. 1978, 16, 205–222. [CrossRef]
27.
Brunner, G.W.; Sanchez, A.; Molls, T.; Parr, D.A. HEC-RAS Verification and Validation Tests; U.S. Army Corps of Engineers (USACE), 
Institute for Water Resources (IWR), Hydrologic Engineering Center (HEC): Davis, CA, USA, 2020.
28.
García-Alén, G.; García-Fonte, O.; Cea, L.; Pena, L.; Puertas, J. Modelling Weirs in Two-Dimensional Shallow Water Models. Water 
2021, 13, 2152. [CrossRef]
29.
Brunner, G.W. Hydraulic Reference Manual; U.S. Army Corps of Engineers (USACE), Institute for Water Resources (IWR), 
Hydrologic Engineering Center (HEC): Davis, CA, USA, 2020.
https://doi.org/10.3390/w18212725

---
## Page 29

Water 2026, 18, 2725
29 of 29
30.
Čábelka, J.; Gabriel, P. Mathematical and Physical Modeling in Hydraulic Engineering; Academia: Prague, Czech Republic, 1987. 
(In Czech)
31.
BUT. Hydraulic Model Research of Weir with Small Hydroelectric Power Plant on Bečva River in Hranice; Brno University of Technology, 
Faculty of Civil Engineering: Brno, Czech Republic, 1984. (In Czech)
32.
Peakall, J.; Warburton, J. Surface tension in small hydraulic river models—The significance of the Weber number. J. Hydrol. 1996, 
35, 199–212.
33.
Dantec Dynamics. Measurement Principles of LDA. Available online: https://www.dantecdynamics.com/solutions/fluid-
mechanics/laser-doppler-anemometry-lda/measurement-principles-of-lda/ (accessed on 1 March 2026).
34.
Vreugdenhil, C.B. Numerical Methods for Shallow-Water Flow; Kluwer Academic Publishers: Dordrecht, The Netherlands, 1998.
35.
Roache, P.J. Perspective: A method for uniform reporting of grid refinement studies. J. Fluids Eng. 1994, 116, 405–413. [CrossRef]
36.
French, H.R. Open-Channel Hydraulics, 2nd ed.; McGraw-Hill: Singapore, 1987; 739p.
37.
Yen, B.C. Channel Flow Resistance: Centennial of Manning’s Formula, 2nd ed.; Water Resources Publications: Colorado, CO, USA, 
2004; 453p.
38.
ČSN EN ISO 748; Hydrometry—Measurement of Liquid Flow in Open Channels—Velocity Area Methods Using Point Velocity 
Measurements. Czech Standardization Agency: Prague, Czech Republic, 2023. (In Czech)
39.
Hinkley, D.V. Inference about the change-point in a sequence of random variables. Biometrika 1970, 57, 1–17. [CrossRef]
40.
Efron, B.; Tibshirani, R.J. An Introduction to the Bootstrap; Chapman & Hall: New York, NY, USA, 1993.
Disclaimer/Publisher’s Note: The statements, opinions and data contained in all publications are solely those of the individual 
author(s) and contributor(s) and not of MDPI and/or the editor(s). MDPI and/or the editor(s) disclaim responsibility for any injury 
to people or property resulting from any ideas, methods, instructions or products referred to in the content.
https://doi.org/10.3390/w18212725
