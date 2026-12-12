# yildiz-uijttewaal-2026-flow-over-submerged-sharp-crested-compound-weirs-a-momentum-balance-based-approach.pdf


---
## Page 1

1Lecturer, Dept. of Civil and Environmental Engineering, Univ. of 
Liverpool, Liverpool L69 3GH, UK; Assistant Professor, Dept. of Civil 
Engineering, Mugla Sitki Kocman Univ., Mugla 48050, Türkiye; formerly, 
Researcher, Dept. of Hydraulic Engineering, Delft Univ. of Technology, 
Delft 2628 CN, Netherlands (corresponding author). ORCID: https://orcid
.org/0000-0002-0144-3562. Email: burhan.yildiz@liverpool.ac.uk
2Professor, Dept. of Hydraulic Engineering, Delft Univ. of Technol‐
ogy, Delft 2628 CN, Netherlands. ORCID: https://orcid.org/0000-0002-6043
-8026. Email: w.s.j.uijttewaal@tudelft.nl
Note. This manuscript was submitted on December 6, 2024; approved on 
June 5, 2026; published online on August 18, 2026. Discussion period open 
until January 18, 2027; separate discussions must be submitted for individual 
papers. This paper is part of the Journal of Hydraulic Engineering, © ASCE, 
ISSN 0733-9429.
Flow over Submerged Sharp-Crested Compound 
Weirs: A Momentum–Balance-Based Approach
Burhan Yildiz, Ph.D.1; and Wim S. J. Uijttewaal, Ph.D.2
Abstract: In some applications, compound weirs are implemented as adjustable structures that create additional resistance locally to help 
divert flow in rivers. To ensure proper functioning, the added resistance needs to be implemented into numerical river hydrodynamic models, 
which are typically constructed with 1D or 2D coarse meshes. Therefore, their effects should be defined through a simple formula to enable 
implementation as subgrid energy losses. This study employed an experimental approach to estimate the flow resistance of submerged 
compound weirs under varying flow rates and configurations. A 1D analytical method based on momentum balance at the downstream side 
of the weir was proposed, with a correction term included to account for neglected factors. The modeled and measured results were in strong 
alignment for almost all 54 cases. A uniform weir configuration with the largest weir area required a higher correction coefficient for accurate 
predictions. Performance testing of the model on a variety of literature data shows that this method can be applied to various kinds of weirs. 
DOI: 10.1061/JHEND8.HYENG-14451. © 2026 American Society of Civil Engineers.
Practical Applications: Engineers often use compound weirs in rivers and channels to control flow, reduce velocities, or direct water 
toward desired locations. When such structures operate under submerged conditions, they create additional flow resistance that affects 
upstream water levels. Representing these effects correctly in hydraulic models is important for reliable river and flood simulations. This study 
provides a simple analytical method that can be easily used in 1D and 2D river models to include the effects of submerged compound weirs. 
The method expresses the added resistance through a single correction factor that accounts for flow conditions and weir geometry. Because 
it is based on basic hydraulic principles, the approach can be applied without increasing model complexity or computational cost. The results 
help engineers and modelers improve the accuracy of large-scale hydraulic simulations involving compound or adjustable weirs used in flood 
management, river training, irrigation systems, and flow diversion structures.
Author keywords: Diversion structures; Compound weir; Sharp-crested weir; Submerged weir; Experimental hydraulics; 
Mathematical model.
Introduction
A variety of hydraulic structures allows for the regulation of dis-
charge and water level. Obviously, simple weirs are most common 
and designed for that purpose. For specific stage-discharge relations 
or with the unintentional overflowing of basins and structures the 
geometry can give rise to nonuniform flow distribution through or 
over the structure. A clear example is found in compound weirs 
that are used as flow diversion structures at the river flood plains 
in the Netherlands (Fig. 1). The weirs are designed as adjustable 
structures tuned for the necessary amount of flow resistance at 
one side of the river bifurcations for proper distribution of flow, 
which is an important issue especially in lowlands considering flood 
safety, water use and navigation (Kleinhans et al. 2008; Gensen 
et al. 2020). Located in the flood plains, compound weirs generally 
operate at submerged subcritical flow conditions, except for the 
initial phase of flood plain inundation. For a proper operation, their 
characteristics need to be known. This requires good understanding 
of the flow behavior for a large variety of weir geometries resulting 
in predictive modeling tools. Further, the effect of them on flow 
resistance is included into the hydrodynamic models for flood 
risk management as subgrid loss elements due to the necessity 
of selecting coarse meshes in those models (Yildiz et al. 2024). 
As of the completion date of this paper, a 3D numerical study on 
submerged flow over compound weirs with asymmetric setups had 
not been conducted in literature.
Implementing the effect of compound weirs as subgrid loss 
elements requires defining their added flow resistance by using a 
simpler approach, preferably with a 1D formula. This study there-
fore aims at understanding compound weir behavior in submerged 
conditions on the basis of known weir characteristics and validating 
this with experimental data obtained from physical scale models.
The unsubmerged or free flow over a simple weir has been stud-
ied extensively (e.g., Swamee 1988; Chanson 2004; Aydin et al. 
2011). Reliable formulas relating the upstream flow depth to dis-
charge were obtained for sharp-crested rectangular weirs (Bos 
1989) as for many other types of weirs. For compound weirs, several 
studies were conducted to estimate the flow rate formula when the 
weirs were configured symmetrically with the purpose of develop-
ing a smooth approach flow at flow rate measurement applications 
(Martinez et al. 2005; Göğüş et al. 2006; Jan et al. 2009; Lee et al. 
2012; Zahiri et al. 2014; Li et al. 2021; Nouri et al. 2023). However, 
04026042-1
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 2

Fig. 1. Downstream view of the exposed compound weirs at the Pannerden bifurcation in the Netherlands. (Image courtesy of Wikimedia 
Commons/Henk Monster.)
when the weir is configured highly asymmetrically, the flow can be 
transversely nonuniform resulting in an oblique approach flow 
direction likely to affect the stage discharge relation. Recently, 
Yildiz and Uijttewaal (2025) analyzed the free flow over nonuni-
formly configured and asymmetric compound weirs. The authors 
relate the effect of horizontal flow contraction on the streamwise 
flow with the variance in the flow rates over each weir notch. The 
results were found in reasonable agreement with the measurements 
considering the free flow conditions. However, this method has not 
yet been applied to submerged flow conditions yet. Their method 
relies on separating the flow rate for each notch and calculating 
them individually by using the well-known Kindsvater and Carter 
(1957) approach and then correcting the results if the variance of 
the flow rates through the respective openings passes a limit. This 
approach applies an energy equation upstream of a free-flowing 
weir by assuming atmospheric pressure over the aerated weir crest 
and obtained the formula below estimating the flow rate, Q           
                                Q = 2
3Cdbe 2ghe
3
2                                (1)
where g = the gravitational acceleration; be = the effective weir width; 
and he = the effective upstream flow depth. The latter two differ from 
the full weir width, b, and upstream flow depth relative to the weir 
crest, h0, respectively, by including the effects of viscosity and sur-
face tension in them. Cd is the weir coefficient accompanying the 
ignored velocity head at the approach channel and head losses. It was 
defined as a function of h0 and the weir height, P as follows:             
                             Cd = 0.602 + 0.075 h0
P                             (2)
The right-hand side coefficients of Eq. (2) decrease with the 
increase in contraction rate, which is defined as the ratio of the 
contracted width to approach flume width. Yildiz and Uijttewaal 
(2025) proposed their correction for compound weirs, CL to be 
applied as Qcorr . = CL * Q. It was estimated as
                               CL = 0.99 −16.22Qd*                               (3)
with Qd* = σQ/Bg0.5hu1.5, where σQ = standard deviation of flow 
rates over the weir notches; B = uncontracted flume width; g = 
gravitational acceleration; and hu = upstream flow depth relative to 
the flume bed.                                                                                   
The literature is scarcer regarding submerged weir flow com-
pared to the free-flowing weirs. Azimi et al. (2016) stated for sharp 
crested weirs that flow becomes submerged when the tail water 
level passes above the weir crest level. The ratio of submergence 
S, which is defined as the ratio of downstream and upstream flow 
depth relative to the crest, t/h (Fig. 2), governs the flow behavior. 
For sharp-crested rectangular weirs, at high submergence ratios, 
the flow separates from the tip of the crest and follows a jetlike 
behavior [Fig. 2(a)]. A recirculation zone forms at the lee side of the 
weir, and a mixing layer develops between the jet and recirculation 
layer which results in energy losses. Then, the flow expands and 
decelerates further downstream which creates additional energy 
losses. While the flow passes over the weir, the pressure distribution 
diverges from the hydrostatic conditions as the level of the lower 
boundary changes abruptly. However, the divergence is not as 
large as with the free flow conditions, since the curvature at the 
free surface is smaller here (Fenton 1996). At low submergences, 
however, a nappe plunges forming two recirculating zones on both 
sides of it (Wu and Rajaratnam 1996) [Fig. 2(b)]. Between these 
two stages, surface wave and breaking wave formations can also be 
observed. The energy losses at the accelerating upstream side of the 
weir are considered small compared to the ones at the lee side.
Amin et al. (2022) modeled the energy losses occurring immedi-
ately after a submerged flow passes over a sharp-crested rectangular 
weir by approximating them as turbulent jets. However, this model 
does not account for other elements contributing to energy loss 
04026042-2
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 3

Fig. 2. Flow regimes over a submerged rectangular sharp-crested weir 
at a (a) high; and (b) low submergence ratio (solid arrows indicate 
the flow direction and eddies, short-dashed lines are the approximate 
boundaries of the plunged jet).
and is highly dependent on the flow type over the weir. Previously, 
Villemonte (1947) suggested an empirical model for submerged 
flow calculations. In this model, the flow rate is calculated by using 
the upstream flow depth data as if it were a free flow [using Eqs. (1) 
and (2) for rectangular sharp-crested weirs]. Then, a reduction 
function, ϕ, was used to include the effect of submergence
                                 Qsubmerged = ϕQfree                                 (4)
The reduction function was originally developed by Villemonte 
(1947) for rectangular sharp-crested weirs given as follows:
                                  ϕ = (1 −S1.5)0.385                                  (5)
The experiments that this model relied on, covered low heads 
with 0.05 ≤h0/P ≤0.222 and low unit discharges, q, on the flume 
with 0.213 ≤q ≤4.09 l/s/m. Four discharge values were used, 
and the prediction errors of the model slightly depended on the 
discharge values. In practice, it has also been used in the form given 
here by leaving a room for a possible calibration according to the 
application conditions to overcome prediction errors
                                    ϕ = (1 −Sn)0.5                                    (6)
where n = a calibration term. By definition, ϕ becomes highly sen-
sitive when the S value is close to 1. Rajaratnam and Muralidhar 
(1969) offered a formula for this range (S > 0.9) as follows:          
                                 Q = 0.9Bt g(h −t)                                 (7)
Abou-Seida and Quraishi (1976) defined the submerged weir 
flow as the summation of a free flow with an upstream flow depth 
of h −t and orifice flow with a depth of t and head of h −t. Then, 
the authors reached a reduction function governed by S as
                               ϕ = (1 −S)0.5 1 + S
2                               (8)
Wessels (1986) and Wessels and Rooseboom (2009) provided 
the method developed for submerged rectangular sharp-crested 
weirs, which modifies the upstream flow depth instead of the flow 
rate and uses the modified flow depth to estimate the flow rate 
by using the free flow weir formulas. This method was applied to 
compound weirs by Canto (2000).
The methods developed by Villemonte (1947), Rajaratnam and 
Muralidhar (1969), Abou-Seida and Quraishi (1976), and Canto 
(2000) needs a base method to first estimate the free-flowing 
discharge of the same weir configuration at the same upstream 
conditions of the submerged case. For this purpose, the method 
developed by Yildiz and Uijttewaal (2025) was used, which was 
validated for the present weir configurations. In this free-flow 
prediction method, Eqs. (1) and (2) were used for calculating 
discharge at each flowing weir notch. Right-hand side coefficients 
of Eq. (2) were used as 0.6 and 0.066, respectively, representing the 
contraction rate (0.92) of the present application. Then, the effect 
of nonuniform discharge distribution over the crest was included, 
which is a result of lateral flow contraction upstream. For this 
effect, discharges are corrected by using Eq. (3) in the form of 
Qcorr. = CL * Q if CL is lower than 0.9. For empty weirs, Cd was 
taken as 0.66, which resulted in good estimations for free-flowing 
weir conditions. Then, the effect of submergence was included by 
applying the original Villemonte (1947) method [Eqs. (4) and (5)], 
modified Villemonte method [Eqs. (4) and (6)], the method offered 
by Rajaratnam and Muralidhar (1969) [Eqs. (4), (5), and (7)], and 
the method offered by Abou-Seida and Quraishi (1976) [Eqs. (4) 
and (8)]. The estimated flow rates at each weir notch were summed 
up to have the total discharge passing over the weir.
Tullis et al. (2007) demonstrated that their proposed relationship 
between dimensionless upstream and downstream heads predicts 
the head-discharge relationship of a submerged labyrinth weir more 
accurately than the Villemonte method. Additionally, the authors 
tested their approach on uniform weirs and found that it provided 
results as accurate as those obtained using the Villemonte method. 
Their method relies on the weir crest elevation to define model 
parameters. For compound weirs with nonuniform configurations, 
multiple weir crest elevations exist. In these cases, the average crest 
elevation of the flowing gates can be used. However, it was observed 
in the present study that it is not an efficient way and the method 
found inapplicable to the compound weirs.
Most of the models available in literature use an energy balance 
upstream and implement the effect of the downstream losses as 
a function of S. However, for the representation of deceleration 
downstream of the weir, which is essential in the flow resistance 
and thus energy loss, it is important to quantify the expansion 
losses. The parameter S does not correctly represent the deceleration 
due to the flow depth definitions in its formula. Additionally, the 
velocity magnitude over the weir should be considered in the model 
if friction and drag-related losses need to be represented. This is 
especially important when there are buttresses among the weir 
notches, as these create in addition to a wake also a larger solid 
boundary for the flow, which is often the case for compound weirs.
In 1D analyses of open channel flow, methods based on 
energy and momentum conservation principles are commonly 
employed. The energy equation is typically used between two 
04026042-3
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 4

Fig. 3. (a) Flume side view indicating the sections used in the momentum and energy conservations; and (b) flume top view indicating one of the 
control volumes used in the momentum equation.
flow sections when energy losses are negligible or can be reliably 
accounted for, such as in the approach flow upstream of a 
free-flowing weir. In case of submerged weirs, application of 
linear momentum balance at the downstream of the weir and 
energy balance at the upstream of the weir has been used to 
estimate weir equations or the resistance added by the weir. Wols 
et al. (2006) employed this approach to analyze flow over oblique 
weirs, while Ali and Uijttewaal (2013) applied it to estimate 
the hydraulic resistance of various weirlike obstacles. In the 
present study, this approach is further refined by introducing a 
correction term within the momentum balance to account for 
neglected effects such as frictional forces. The correction term 
incorporates velocity magnitudes over the weir, enabling a more 
realistic estimation of energy losses.
Approach
In the present study, a momentum-balance-based model (MBB) is 
developed to estimate energy losses at submerged compound weirs 
utilizing momentum conservation at the downstream side of the 
weir and energy conservation at the upstream side. A correction 
term is added to the momentum equation to include the neglected 
terms. A series of experiments was conducted covering nine weir 
configurations and six discharge values. The results obtained from 
traditional models and the newly developed MBB model are com-
pared with the experimental observations.
Momentum-Balance-Based Model
As mentioned in the approach section, the method relies on applying 
the momentum balance downstream of the weir, which helps 
determine the flow depth over the weir. Subsequently, an energy 
balance is applied to the upstream side of the weir to estimate the 
upstream flow depth. Using this depth value, the total energy loss 
between the upstream and downstream sections can be quantified 
considering the flow depth at the downstream is known.
This approach does not account for frictional losses. Addition-
ally, it neglects the effects of turbulent stresses and assumes hydro-
static pressure distributions. In the proposed method, a correction 
term with a tunable coefficient is introduced to incorporate these 
neglected effects into the analysis. This correction term can be 
adjusted based on the specific flow conditions, enabling a more 
comprehensive representation of energy losses.
Fig. 3 shows a typical submerged flow over a compound weir. 
The momentum equations were constructed between sections 1 and 
2 and one energy equation was constructed between sections 0 and 
1. All loss-defining terms from Section 0 to Section 2 were included 
in the momentum balance for ease of use of the model. Therefore, 
energy was assumed to be conserved between sections 0 and 1. For 
the momentum balance, the flow passing every spilling notch was 
handled separately. The mass and momentum were assumed to be 
distributed uniformly at Section (2), assuming that the mixing of 
flow was completed there. The model equations are defined in detail 
in the following.
The pressure at any section was considered hydrostatic, and all 
force terms were normalized by the specific weight of water for 
clarity. For a rectangular section, the hydrostatic force is given by 
bd2/2, where d is the flow depth and b is the section width. The 
momentum flux is expressed as β q2b/gd, where β is the momentum 
correction coefficient, g is the gravitational acceleration, and q is the 
unit discharge. The linear momentum balance between sections 1 
and 2 is applied at the same number of spilling notches. One of the 
control volumes for momentum conservation is shown in Fig. 3(b) 
and the equation is given as follows:
                
b1, id1, i
2
2
+ β1i
q1, i
2 b1i
g(d1, i −Pi)
= b2, id22
2
+ β2i
q2, i
2 b2, i
gd2
+ ψ
q1, i
2 b1i
g(d1, i −Pi)
                
(9)
where subscript 1, i = flow parameters at the weir section (section 1) 
corresponding to weir opening i; and 2, i = the corresponding down-
stream section (section 2) of the same opening. The last term on the 
right-hand side represents an added correction term accounting for 
effects that are not explicitly resolved within the 1D formulation, 
with ψ defined as an overall correction coefficient. These effects 
include skin friction and form drag over the weir and buttresses, tur-
bulent stresses, downstream mixing layer formation, and streamline 
curvature upstream of the crest. As these mechanisms are predomi-
nantly inertial in nature, their contribution to the momentum balance 
is formulated as a resisting force proportional to the square of the flow 
velocity. This representation is consistent with commonly adopted 
04026042-4
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 5

Fig. 4. Results of the sample application demonstrating that the con-
tinuity of the solution is independent of the relationship between ψ and 
β. In this example, the MBB method was applied to uniform rectangular 
sharp-crested weirs with varying weir heights. The figure shows the 
effect of ψ on the submergence ratio, S.
formulations for lumped resistance effects in open-channel flows. 
Within the 1D framework adopted here, it is not feasible to isolate 
or independently validate the individual contributions of nonhydro-
static pressure effects. As a result, these effects cannot be treated 
explicitly without introducing additional assumptions that are not 
supported by the available data. Instead, their combined influence is 
incorporated implicitly through the correction term. At high submer-
gence, flow depths are large, velocities are relatively low, free-surface 
curvature is weak, and the pressure distribution approaches hydro-
static conditions. As the flow depth over the weir decreases, increas-
ing velocities lead to stronger free-surface curvature and 
progressively larger departures from hydrostatic pressure, which are 
captured through the velocity-dependent correction term calibrated 
against experimental measurements. Further, the model’s application 
to literature data sets will be demonstrated to provide strong agree-
ment, supporting the validity of this formulation.                             
Rouse (1946) explained that when a fluid enters an abrupt expan‐
sion, the flow initially continues along its original boundary, exhibiting 
jetlike behavior for a short distance. Therefore, at Section 1, the area 
used for velocity calculations is taken as the overflow area with flow 
depth, d1, i −Pi, where Pi is the weir height at opening i. Nonetheless, 
the area used for calculating the hydrostatic pressure force corresponds 
to the entire Section 1 area, based on the full depth d1, i.
We assume the flow depth over the weir as constant over the full 
width, which makes d1, i = d1, with the notion that we check the 
validity of this assumption using the found solution afterwards. At 
Section 2, the momentum and mass are considered to be distributed 
uniformly, which makes q2 and d2 common throughout Section 
2. The width ratio, b1/b2, which is the contraction rate, θ, is the 
same at all selected control volumes. Dividing both sides by b2 and 
assuming the same β at every section, we obtain
                θd12
2 + (β −ψ)θ
q1, i
2
g(d1 −Pi) = d22
2 + β q22
gd2                (10)
When ψ ≠β, Eq. (10) can be converted into the following:
               q1, i =
d22
2 −θd12
2 + β q22
gd2
(d1 −Pi)g
θ(β −ψ)               (11)
When the downstream flow depth (d2) and unit discharge in the 
flume (q2) are known, the unknowns d1 and q1, i can be determined 
through solving the set of Eq. (11) expressions written for each 
spilling notch, coupled with the conservation of mass equation over 
the weir, provided as follows:
                                   θ
N i = 1
N
q1, i = q2                                   (12)
Eq. (11) indicates that when ψ is larger than β, the term 
((d1 −Pi)g/θ(β −ψ)) becomes negative, considering that d1 −Pi
must always be positive for a spilling notch and g and θ are positive 
quantities. Since q1, i must be a real number for any physically 
meaningful flow rate, the expression [d22/2 −θd12/2 + βq22/gd2]
must also be negative when ψ > β. This requirement imposes an 
upper bound on d12 for cases where ψ > β, expressed as follows:
                               d12 > 2
θ
d22
2 + β q22
gd2                               (13)
This constraint should be considered during the initialization 
phase of the solution algorithm for compound weirs when ψ > β. In 
cases where ψ = β, Eq. (10) should be used in place of Eq. (11) and 
coupled with the continuity equation to obtain the solution.
As the last step, the energy equation between sections 0 and 1 
can be used to estimate upstream flow depth, d0, with a constant 
flow depth assumption at Section 1. Energy heads over each weir 
opening may slightly differ. Therefore, the average of the energy 
heads was used at Section 1. Assuming the kinetic energy correction 
coefficient, α, to be the same at each section, the equation can be 
developed as follows:
                            d0 + αV02
2g = d1 + αV1, i
2
2g                            (14)
where V0 = cross-sectional average velocity at Section 0; V1, i = 
average velocity in notch i at Section 1, and V1, i
2 = the area-weighted 
average of the squared mean velocities over the crest (Section 1). 
Energy and momentum correction coefficients were used for a rec-
tangular section, as suggested by Seckin et al. (2009) (α = 1.1 and 
β = 1.03).                                                                                         
For clarity, the assumptions implicitly used throughout the 
derivation are summarized as follows:
• Flow mixing due to the weir was assumed to be complete at 
Section 2, providing a uniform profile.
• The free surface level over the weir crest was assumed to remain 
unchanged laterally.
• Momentum and energy correction coefficients were assumed to 
be the same at each rectangular section.
• Pressure distribution was assumed to be hydrostatic at 
each section.
• All neglected elements in the momentum balance (mainly fric-
tion) were assumed to be accounted for in the correction term.
The MBB model was applied to a sharp-crested weir to dem-
onstrate the effect of selection of ψ on the results. The down-
stream flow conditions were kept constant with d2 = 0.25 cm
and q2 = 0.02 m2/s for three uniform weirs of different heights 
(P = 10, 15, and 20 cm). The results were presented in terms of 
submergence ratio, S, which expresses the upstream flow depth 
in a dimensionless form. Fig. 4 shows that, regardless of whether 
ψ > β, ψ < β or ψ = β, the overall trend of the solution remains 
continuous. Further, the condition provided in Eq. (13) holds true 
when ψ > β. When ψ = β, both sides of Eq. (13) were equal and 
when ψ < β, the inequality at Eq. (13) changes sign as expected.
04026042-5
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 6

Fig. 5. A schematic flume side view (not to scale).
Application of the MBB Method to Uniform 
Rectangular Weirs
In rectangular open channels, the 1D momentum balance equa‐
tion is known to yield three roots, with two positive roots 
corresponding to subcritical and supercritical flows. Given the 
modifications applied to the momentum equation in this appli‐
cation, the mathematical characteristics of its roots may vary. 
To investigate the sensitivity of model results to the correction 
coefficient, a simple application was performed using a uniform, 
uncontracted weir. For specified weir dimensions, the method 
was applied to estimate how the results vary with submergence 
ratio. The case was solved using correction coefficient (ψ) set 
at 1, 2, and 3. The governing equations for this application are 
detailed in the Supplemental Materials.
Application of the MBB Method to Compound 
Rectangular Weirs
For a compound weir, Eq. (11) is used N times for a weir with 
N spilling gates. Along with Eqs. (12) and (14), N + 2 equations 
exist for N + 2 unknowns, which are N unit discharges at each 
opening (q1, i), upstream flow depth (d0), and the flow depth at the 
weir (d1). The inputs of the model are the weir heights (Pi), specific 
discharge at the main channel (q2 or Q as the total discharge) and the 
downstream flow depth (d2).
The modeled supercritical flow over the crest typically results 
in smaller errors for compound weirs compared to uniform weirs. 
As a result, a correction was introduced for cases where the 
Froude number exceeds 1 at a weir notch. In such cases, the 
model assumes a Froude number of 1 and recalculates the veloc‐
ity at the notch using the Froude number and flow depth. The 
effect of this limiter was noticeable in only one configuration, 
where the flow depth was too low, and the flow velocity was 
significantly high due to the assumption that momentum was 
uniformly preserved downstream across all notches, without 
accounting for flow mixing.
MATLAB R2021a (Mathworks version: 9.10.0.1739362) soft‐
ware was used for the construction and execution of the model. 
During execution, mass and momentum conservation equations 
should be solved together, which makes the equation set implicit 
when applied to compound weirs. In the present study, 14 
equations were solved together iteratively by using Levenberg–
Marquardt method (Levenberg 1944; Marquardt 1963), which 
is a least-squares algorithm. When the initializations were done 
appropriately, this algorithm had no problems in finding the 
correct roots of the present application.
Experimental Method
The experiments were conducted at the Hydraulic Engineering 
Laboratory of Delft University of Technology, utilizing the same 
equipment and setup as used by Yildiz and Uijttewaal (2025). A 
20 m long and 3 m wide rectangular horizontal flume was used with 
a smooth bed and smooth side walls (Fig. 5). The schematized weir 
structure used in this study was built on a scale 1:20 and includes 12 
notches (openings) with wooden 2 cm thick buttresses among each 
of them (Fig. 6). The weir structure was constructed to allow various 
weir heights by using thin plates of 23 cm width. The location of 
the weir was in the middle of the flume, which is 10 m away from 
the inlet and outlet. At the inlet, a submerged honeycomb and a 
floating 1 m long foam block covering the whole width were used 
to straighten the flow and dampen the surface water waves. The end 
of the foam block was positioned 9 m away from the weir crest, 
approximately 40 times the maximum flow depth. This distance was 
determined to be sufficient to dissipate any external effects on the 
flow. A tilting tailgate was used in the vertical position to have the 
same downstream condition at each case. Steady discharges were 
obtained and checked by instantaneous flow rate measurements at 
the inlet pipe by using an acoustic flowmeter. Stages were recorded 
at two locations by using laser altimeters located 5 m upstream of 
the weir and 5 m downstream of it. The average data recording time 
considering each case was 138 s. The precision at data acquisition 
was 0.01 V, which led to maximum round off errors of 0.25 mm in 
depth recordings and 0.1 l/s in discharge recordings. Considering 
the possible errors in calibration of the devices and during data 
acquisition, the total maximum errors in flow depth and discharge 
measurements were estimated as 0.5 mm and 1.5 l/s, respectively, 
with 99.9% confidence interval. The calculations regarding the 
uncertainty analysis are provided in the Supplemental Materials, 
and the results are provided in Table S1.
Nine compound weir configurations were used covering a vari-
ety of uniform, nonuniform and asymmetrically configured weirs. 
Fig. 7 shows the weir dimensions in graphical form. The tabular 
form of them is also given in Table S2. The threshold of the 
structure amounting to 3 mm at each weir notch was added to the 
weir heights. Six discharge values, ranging from 20 to 70 l/s with 
10 l/s increments, were used in the tests. The approach flow Froude 
number, which is calculated as Fr = Q/B gd03 where B is the flume 
width, was between 0.027 and 0.078 in each case. The approach 
flow Reynolds number, which is calculated as Re = V0Dh/ν where 
ν is the kinematic viscosity of water, Dh is the hydraulic diameter, 
was between 23,300 and 82,100 for each case. The detailed test 
conditions are provided in Table 1, while the geometric data are 
presented in Figs. 3, 5, 6, and 7 and Table S2.
04026042-6
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 7

Fig. 6. The view of the flume and compound weir model (C4) from downstream of the weir.
Fig. 7. Tested weir geometries in the experiments (all dimensions 
in m, the dimensions exclude the thresholds at each gate which are 
approximately 3 mm each; see Table S2 for tabular data).
Results and Discussion
The values for flow depth and discharge measurements at each case 
are provided in Yildiz and Uijttewaal (2023). They are also given in 
Table 1 along with the following calculated parameters: approach 
flow Reynolds number, Re; approach flow Froude number, Fr, h0/P
and submergence, S. The dimensionless energy loss (ΔE/E0) for 
any case can be calculated using the energy head with respect to weir 
crest elevation at Section 0 (E0) and Section 2 (E2), with head loss, 
ΔE = E0 −E2. Fig. 8 compares the ΔE/E0 of each configuration at 
varying discharge. For the same discharge, the highest and lowest 
ΔE/E0 were recorded for C3 and C1, respectively. Configurations 
C2, C6, C7 and C9, which have the same weir area, had very similar 
ΔE/E0 values at the same discharges. Configurations with higher 
weir areas (C3, C4, C5, and C8) tend to show an increase in ΔE/E0
with increasing discharge. In the remaining configurations, ΔE/E0
remains relatively unchanged as discharge increases. The most 
nonuniformly designed compound weir (C8) exhibited a distinct 
pattern compared to the others.
Application of Existing Methods
The model proposed by Tullis et al. (2007) was only applicable 
to configurations C1, C2, and C3, due to the challenges it faces 
with nonuniform geometries, as discussed earlier. As our primary 
focus is on nonuniform geometries, we excluded this method from 
further applications. Further, the method provided by Canto (2000) 
resulted with high prediction errors and was excluded from the 
analyses. Four remaining methods, i.e., Villemonte method, modi-
fied Villemonte method, Rajaratnam and Muralidhar method, and 
Abou-Seida and Quraishi method, were applied. In the application 
of these methods, an implicit method was applied to be consistent 
with the application of the MBB method. The upstream flow depth 
was estimated by accounting the flow rate and downstream flow 
depth recordings as known. To make a comparison of the model 
results, a representative weir coefficient, C*, which is a dimension-
less quantity, was calculated for each case as given as follows:
                                    C* =
q
2
3 2gh0
3
2
                                    (15)
For this representative C*, the upstream flow depth was taken 
relative to the average weir crest level of every notch. When a notch 
was not spilling, the weir height was replaced by the upstream 
flow depth to preserve consistency. Measured weir coefficients 
were estimated similarly by using the measured parameters. The 
total error in the measured C* was estimated by using an error 
propagation method considering the errors in h0 and q measure-
ments together. The maximum error combination was estimated at 
Configuration C3, which led to around 1% deviation in C* values of 
it. The calculation steps for the propagated error are provided in the 
Supplemental Materials.
Figs. 9(a–c) present the results obtained from Villemonte 
method with three different settings. The C* values derived from 
them were compared with recorded data. Fig. 9(a) shows the origi-
nal Villemonte method results without applying the correction for 
nonuniform flow, as recommended by Yildiz and Uijttewaal (2025). 
The corrected model results are shown in Fig. 9(b). Fig. 9(c) pro-
vides the outcome when the modified Villemonte method [Eq. (6)] 
was used with n = 1.5. The estimated mean and maximum absolute 
percent errors of these three comparisons are provided in Table 2. 
Data for Configuration C1, which has no weir plates at the gates 
and could not be represented by Yildiz and Uijttewaal (2025) for 
free-flowing weirs, was excluded from this analysis. Even the 
04026042-7
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 8

Table 1. Experimental conditions of the present study and the corresponding results
Weir type
Q (l/s)
d0 (cm)
d2 (cm)
Fr
Re
h0/P
S
Min.
Ave.
Max.
Min.
Ave.
Max.
C1
70.21
20.99
20.14
0.078
8.21E+04
57.63
85.62
118.26
0.96
0.96
0.96
C2
69.95
21.25
20.14
0.076
8.17E+04
1.05
1.07
1.09
0.90
0.90
0.90
C3
69.7
22.33
20.13
0.070
8.09E+04
0.45
0.46
0.47
0.68
0.69
0.69
C4
70
21.54
20.15
0.075
8.16E+04
0.41
0.76
1.12
0.78
0.83
0.88
C5
70
21.75
20.15
0.073
8.15E+04
0.42
0.66
1.14
0.75
0.79
0.86
C6
69.97
21.23
20.11
0.076
8.17E+04
0.38
1.51
3.10
0.81
0.88
0.93
C7
69.96
21.23
20.12
0.076
8.17E+04
0.38
1.50
3.06
0.81
0.88
0.93
C8
69.83
21.84
19.82
0.073
8.13E+04
0.07
12.84
79.29
0.69
0.84
0.91
C9
69.42
21.13
20.12
0.076
8.11E+04
0.38
1.49
3.08
0.83
0.89
0.94
C1
59.64
20.33
19.61
0.069
7.00E+04
55.79
82.90
114.51
0.96
0.96
0.96
C2
59.57
20.5
19.62
0.068
6.99E+04
0.98
1.00
1.01
0.91
0.91
0.91
C3
59.44
21.63
19.61
0.063
6.93E+04
0.41
0.42
0.43
0.68
0.68
0.69
C4
59.66
20.85
19.61
0.067
6.98E+04
0.36
0.70
1.05
0.78
0.83
0.88
C5
59.54
21.03
19.62
0.066
6.96E+04
0.37
0.60
1.07
0.75
0.79
0.87
C6
59.59
20.52
19.56
0.068
6.99E+04
0.34
1.43
2.96
0.81
0.89
0.94
C7
59.55
20.51
19.58
0.068
6.98E+04
0.34
1.41
2.92
0.82
0.89
0.94
C8
59.62
21.15
19.36
0.065
6.97E+04
0.04
12.40
76.76
0.69
0.85
0.91
C9
59.36
20.46
19.59
0.068
6.96E+04
0.34
1.41
2.95
0.83
0.90
0.94
C1
50.14
19.86
19.12
0.060
5.90E+04
54.47
80.96
111.84
0.96
0.96
0.96
C2
50.31
20.05
19.11
0.060
5.92E+04
0.94
0.96
0.97
0.90
0.90
0.90
C3
50.08
20.98
19.09
0.055
5.86E+04
0.37
0.38
0.38
0.66
0.67
0.67
C4
50.2
20.29
19.1
0.058
5.90E+04
0.33
0.65
0.99
0.76
0.82
0.88
C5
49.9
20.44
19.09
0.057
5.86E+04
0.33
0.56
1.01
0.73
0.78
0.87
C6
50.17
20.01
19.07
0.060
5.90E+04
0.30
1.37
2.87
0.80
0.88
0.94
C7
49.85
20
19.08
0.059
5.86E+04
0.30
1.35
2.83
0.80
0.88
0.94
C8
50
20.52
18.8
0.057
5.86E+04
0.01
12.00
74.44
0.67
0.84
0.92
C9
50.12
19.94
19.08
0.060
5.90E+04
0.30
1.35
2.85
0.81
0.89
0.94
C1
40
19.24
18.53
0.050
4.73E+04
52.74
78.40
108.32
0.96
0.96
0.96
C2
40
19.36
18.51
0.050
4.72E+04
0.87
0.89
0.90
0.91
0.91
0.91
C3
39.94
20.27
18.51
0.047
4.69E+04
0.32
0.33
0.34
0.64
0.65
0.65
C4
40
19.55
18.51
0.049
4.72E+04
0.28
0.59
0.92
0.75
0.82
0.89
C5
40
19.76
18.51
0.048
4.71E+04
0.29
0.51
0.94
0.72
0.77
0.87
C6
40
19.37
18.49
0.050
4.72E+04
0.26
1.29
2.74
0.78
0.88
0.94
C7
40
19.39
18.5
0.050
4.72E+04
0.26
1.28
2.71
0.78
0.88
0.94
C8
39.92
19.78
18.29
0.048
4.70E+04
0.29
27.71
71.72
0.67
0.85
0.92
C9
39.86
18.96
18.16
0.051
4.72E+04
0.24
1.24
2.66
0.78
0.88
0.94
C1
29.79
18.35
17.7
0.040
3.54E+04
50.26
74.73
103.26
0.96
0.96
0.96
C2
29.84
18.48
17.69
0.040
3.54E+04
0.78
0.80
0.82
0.90
0.90
0.90
C3
29.83
19.26
17.69
0.038
3.52E+04
0.25
0.26
0.27
0.60
0.61
0.62
C4
29.8
18.66
17.72
0.039
3.53E+04
0.22
0.52
0.83
0.72
0.81
0.89
C5
29.81
18.73
17.69
0.039
3.53E+04
0.22
0.43
0.84
0.69
0.76
0.88
C6
29.8
18.48
17.68
0.040
3.54E+04
0.20
1.19
2.57
0.74
0.86
0.94
C7
29.9
18.49
17.71
0.040
3.55E+04
0.20
1.17
2.54
0.75
0.87
0.94
C8
29.8
18.66
17.64
0.039
3.53E+04
0.22
26.08
67.60
0.70
0.88
0.94
C9
29.88
18.53
17.66
0.040
3.55E+04
0.21
1.19
2.58
0.73
0.85
0.93
C1
19.57
17.76
17.08
0.028
2.33E+04
48.61
72.29
99.91
0.96
0.96
0.96
C2
19.9
17.85
17.11
0.028
2.37E+04
0.72
0.74
0.75
0.90
0.90
0.90
C3
19.8
18.4
17.1
0.027
2.35E+04
0.20
0.21
0.21
0.57
0.59
0.60
C4
19.79
17.96
17.1
0.028
2.36E+04
0.17
0.46
0.76
0.68
0.79
0.89
C5
19.81
18.03
17.1
0.028
2.36E+04
0.17
0.38
0.77
0.65
0.74
0.88
C6
19.83
17.83
17.09
0.028
2.36E+04
0.16
1.11
2.44
0.70
0.85
0.94
C7
19.84
17.84
17.1
0.028
2.36E+04
0.16
1.10
2.41
0.70
0.85
0.94
04026042-8
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 9

Table 1. (Continued.)
Weir type
Q (l/s)
d0 (cm)
d2 (cm)
Fr
Re
h0/P
S
Min.
Ave.
Max.
Min.
Ave.
Max.
C8
19.81
17.97
17.06
0.028
2.36E+04
0.18
25.08
65.07
0.66
0.87
0.95
C9
20.1
17.87
17.09
0.028
2.39E+04
0.17
1.11
2.45
0.70
0.85
0.94
MAX:
0.078
8.21E+04
—
—
—
—
—
—
MIN:
0.027
2.33E+04
—
—
—
—
—
—
Note: Q = flow rate in the flume; d0 = upstream flow depth relative to the flume bed; d2 = downstream flow depth relative to the flume bed; Fr = approach 
flow Froude number; Re = approach flow Reynolds number; P = weir height; and S = submergence ratio.
Fig. 8. Variation of measured dimensionless energy losses, ΔE/E0, with 
discharge for each configuration.
Fig. 9. Comparison of the measured weir coefficients with the ones obtained from: (a) the original Villemonte model without applying the nonuniform 
flow correction; (b) the original Villemonte model with the nonuniform flow correction; and (c) the modified Villemonte model with n = 1.5 and with 
the nonuniform flow correction.
corrected Villemonte method tends to overestimate almost all C*
values except for three C8 recordings, indicating an underestima-
tion of upstream flow depth and, consequently, energy losses. The 
buttresses used in this study between the weir plates unlike the uni-
form weirs used in the experiments of Villemonte (1947) could be 
responsible for the model’s underestimation of energy losses.
The effectiveness of the nonuniform flow correction is evident, 
as it helps reducing the mean and maximum error percentages. 
The correction was active at configurations C6, C7, C8, C9, and 
only in two cases of C4. The modified Villemonte method with 
n = 1.5 [Fig. 9(c)] provided better results for each configuration 
except C8 than the original method by shifting the results closer 
to the perfect fit line. However, this move had the greatest impact 
on the results of C8, where significant underestimations occurred. 
In this configuration, the high velocities through the fully open 
gates dominate the flow field characteristics. Existing methods, 
which do not account for velocities over the crest, fail to capture 
them accurately.
04026042-9
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 10

Table 2. Absolute percent errors obtained from the C* comparison
Method
Villemonte, original, uncorrected
Villemonte, original, corrected
Villemonte, modified, n = 1.5, corrected
MBB with ψ = 1.0
Configuration
Mean
Max.
Mean
Max.
Mean
Max.
Mean
Max.
C1
—
—
—
—
—
—
1.15
1.72
C2
10.56
14.79
10.56
14.79
6.12
12.08
1.82
3.61
C3
6.03
13.31
6.03
13.31
3.32
7.20
6.34
7.88
C4
11.54
21.27
10.15
21.27
6.34
14.56
1.62
2.27
C5
11.18
22.05
11.18
22.05
4.70
13.57
0.84
2.08
C6
12.08
15.23
9.29
14.27
4.32
10.89
2.34
3.41
C7
11.78
15.25
9.05
14.31
4.31
10.94
2.53
3.81
C8
10.54
13.59
4.60
8.01
9.12
16.10
3.52
9.62
C9
11.51
16.30
8.72
15.30
4.56
11.82
2.89
4.61
Average
10.65
16.48
8.70
15.42
5.35
12.14
2.56
4.33
Note: Bold values indicates the average values which were used in assessing the model performance.
Fig. 10. Comparison of the measured weir coefficients with the ones obtained from: (a) the method provided by Rajaratnam and Muralidhar (1969); 
and (b) the method provided by Abou-Seida and Quraishi (1976) (the nonuniform flow correction for compound weirs was applied in both methods).
Further, we applied the method proposed by Rajaratnam and 
Muralidhar (1969) for high submergence ratios [Eq. (7)] and the 
method by Abou-Seida and Quraishi (1976) [Eq. (8)] to our data. 
Each model showed deviations from the measured data in a similar 
manner as observed from the original Villemonte method. The 
comparison graphs are provided in Fig. 10.
Momentum-Balance-Based Model Applied to 
Uniform Weirs
The results are provided in Tables S3–S5. At some low submer‐
gence levels, when ψ was selected small, no subcritical root 
was estimated over the crest. Since critical flow occurs over 
the crest in free-flow conditions, subcritical flow should exist 
in submerged weir flow. Therefore, the modeled supercritical 
flow over the crest is regarded as unphysical. In the derivation 
of the model, the dynamic pressure was multiplied by the flow 
area to calculate the overall correction term for simplicity. As 
flow depth decreases, the flow area over the weir crest becomes 
smaller, necessitating higher ψ values. The application limit of 
the model was defined in terms of submergence ratio based on the 
Froude number over the crest. In the specific example detailed 
in the Supplemental Materials, when assigning a limit for Froude 
number over the crest to 0.9 to avoid any unstable results, the 
applicable submergence lower limit decreased from 0.67 for 
ψ = 1 to 0.55 and 0.4 for ψ values of 2 and 3, respectively.
Momentum-Balance-Based Model Applied to 
Compound Weirs
With the necessity of using a method that includes the velocities 
over the crest for estimating flow resistance, the developed MBB 
method was used for compound weirs. It was first applied with 
correction coefficient, ψ = 0 assuming expansion losses would be 
sufficient to represent the total losses throughout the flow. The 
comparison of the predicted and measured C* coefficients is given 
in Fig. 11. The model predicts the result with rather high accuracy 
at every discharge value for C1, C2, C6, C7, and C9. For C4 and 
C5, the predictions are almost perfect at smaller discharges, but 
they slightly overestimate the data at the highest discharges. C4, 
which has smaller blocked weir area than C5 has, was predicted 
better. However, both have larger blocked areas and also larger 
ΔE/E0 values than each of C1, C2, C6, C7, and C9, which were 
better predicted than both. Only in C3, which has the largest ΔE/E0
values, a clear dependence in discharge was not observed for the 
C* estimation. When no external loss term was defined, the model 
slightly overestimated the recordings at every case of C3. For C8, 
the model slightly overestimated the measured C* values for the 
highest five flow rates. Configuration C8 had seven nonflowing 
notches where the upstream flow depths replaced the weir heights 
in estimating the average weir height for C* calculation, making 
the use of C* uncertain for this geometry. A comparison of the 
measured and modeled upstream flow depths is provided in Fig. 12 
for the same setup used to generate Fig. 11 (ψ = 0) for comparison. 
04026042-10
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 11

Fig. 11. Comparison of weir coefficients obtained from the momentum-
balance-based model with the measured ones when correction coeffi-
cient, ψ = 0.
Fig. 12. Comparison of the upstream flow depths relative to the flume 
bed, d0, obtained from the momentum-balance-based model with the 
measured ones when correction coefficient, ψ = 0.
Fig. 13. Comparison of weir coefficients obtained from the momentum-
balance-based model with the measured ones when correction coeffi-
cient, ψ = 1.0.
Both graphs showed close patterns, which justified the use of C* for 
comparing the results.
Then, larger ψ values were assigned to represent the 
remaining loss terms of the flow. For ψ = 1, the compar‐
ison of measured and modeled C* values are given in 
Fig. 13. The predictions were also evaluated quantitatively 
using percent errors, calculated with the following formula, 
% ε = 100 * C*model–C*measured /C*measured. As this correction 
term was defined as a function of the velocity over the weir, 
the configurations with larger blocked areas and thus larger 
subcritical velocities were affected the most. The previously 
well-predicted configurations like C2, C6, and C7 were not 
affected by this correction due to low velocities over the crest. 
Slightly deviating cases of C4 and C5 with no correction are 
now aligned well with the data after the correction. All cases 
of C8 except one are well-predicted, while the deviating one 
remained within the 5% error range. The modeled C* values 
of C3 are now closer to the measured ones. The model still 
underestimates C* values at every case, although the deviations 
are smaller. C3 has the largest average weir height among the 
configurations, resulting in the highest velocities over the weir 
and lowest submergence ratios. Further, the cases that include 
C3 had the largest experimental uncertainties. The C* values of 
C3 only aligned as well as the others when ψ = 2. The selection 
of correction coefficient values was based on identifying the one 
that minimized the mean and maximum values of the percent 
errors for a given configuration. This approach worked well for 
the present study, as mean and maximum value tests yielded the 
same coefficient. However, if this is not the case in future appli‐
cations, more advanced statistical methods should be employed 
for selecting the correction coefficients.
The selected values of ψ should not be compared with the skin 
friction or drag coefficients of similar boundaries, as the correction 
term in this study was defined to incorporate any kind of neglected 
issues in forming the momentum balance. Also, when formulating 
the model, the total correcting force was for convenience assumed 
to act proportional to a flow cross-section above the weir.
The proposed model ignored the lateral variation of flow depth 
over the weir, as only one value of d1 was used. The modeled 
discharges over the weir were used to estimate the velocity heads 
over each notch and showed that the variations among them are 
negligible in most of the cases. The mean of the differences between 
the highest and the lowest velocity heads was less than 1 mm. The 
maximum difference was observed as 4.5 mm for configuration 
C8 when discharge was 70 l/s. In practice, one can expect higher 
differences in highly asymmetric cases due to flow contraction 
upstream; however, this aspect is disregarded in this 1D model.
Evaluation of Model Results against Literature Data
The model’s performance was tested using data from the litera-
ture on rectangular sharp-crested submerged weirs, configured in 
various ways, including uniform, contracted, compound, and com-
pound with buttresses (Rajaratnam and Muralidhar 1969; Canto 
2000). Due to the lack of data on highly nonuniform compound 
weirs in the literature, the tests were limited to uniform and slightly 
nonuniform weir geometries. A summary of the data used in the 
comparison is given in Table 3. For comparison, the original Ville-
monte approach was also used to predict the data. The free-flowing 
weir discharge, required for the Villemonte approach, was estimated 
using the Kindsvater and Carter approach for the uniform and con-
tracted weirs and the Yildiz and Uijttewaal method for compound 
weirs. Canto (2000) tested low submergence ratios where the MBB 
method could not converge on a physical solution by using the 
same ψ value used at the higher submergence values. Therefore, we 
excluded the corresponding data from the comparison.
04026042-11
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 12

Table 3. Experimental conditions of the studies used in the MBB model performance tests
Study
Data label
Weir type
b/B
h0/P
S
Q (m3/s)
ΔE/E0
Estimated
ψ value
Rajaratnam and 
Muralidhar (1969)
—
Uniform
1
0.21–3.13
0.93–0.99
0.005–0.042
0.008–0.071
2.0
Canto (2000)
A1
Uniform
1
0.65–1.09
0.69–0.95
0.1329
0.053–0.589
2.0
A2
Uniform, end-contracted
0.700
0.74–1.06
0.45–0.88
0.1093
0.119–0.654
2.0
A3
Uniform, end-contracted
0.700
0.81–1.30
0.40–0.90
0.1287
0.099–0.682
2.0
A4
Compound, end-contracted
0.700
1.93–2.61
0.54–0.93
0.1219
0.068–0.623
2.0
A15
Compound with buttresses 
and end-contracted
0.725
1.94–2.51
0.53–0.94
0.1194
0.054–0.456
2.0
Fig. 14. Comparison of the MBB method and Villemonte method for predicting: (a) uniform, uncontracted; (b) uniform, end-contracted; and 
(c) compound, end-contracted submerged rectangular sharp-crested weir data from the literature. Data labeled RM corresponds to Rajaratnam and 
Muralidhar (1969), and data labeled C-A* corresponds to Canto (2000). The C-A15 dataset used a weir with buttresses while the others did not. See 
Table 3 for detailed information on the data.
In the experimental conditions of the present study, the buttresses 
extend downstream, reducing the area on which hydrostatic pres-
sure acts. However, in Canto’s (2000) contracted cases (A2, A3, A4, 
and A15), either no buttresses were present, or they did not extend 
downstream when they were. As a result, the MBB method was 
modified to increase the pressure area at Section 1 by expanding 
the contracted width to the full width of the flume. This was 
accomplished by adapting Eq. (11) as follows:
                q1, i =
d22
2 −d12
2 + β q22
gd2
(d1 −Pi)g
θ(β −ψ)                (16)
For uniform submerged weirs, the experimental data of Rajar-
atnam and Muralidhar (1969) and Canto (2000) were utilized. 
Fig. 14(a) shows that the MBB method predicted the data as 
accurate as the Villemonte approach when ψ = 2. The prediction 
results of the methods for the weirs with end contraction is given 
in Fig. 14(b). Again, with ψ = 2, the prediction accuracy of both 
methods matches well. Fig. 14(c) presents the prediction results 
for two data sets from Canto (2000) where compound weirs were 
used. These weirs featured three openings with a lowered center and 
significant end contractions (b/B = 0.7 and 0.725). Only Data Set 
A15 included buttresses, which were used solely to divide the weir 
crest without extending in the streamwise direction. This difference 
from the buttresses used in the present study may have affected 
lateral flow and flow resistance. For both data sets, the MBB method 
with ψ = 2 provided accurate predictions. The Villemonte method 
was accurate in predicting Data Set A4. However, with A15, it 
showed considerable underestimations.
In conclusion, the MBB method successfully predicted flow 
resistance for uniform weirs, with and without end contractions, 
04026042-12
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 13

and compound weirs, with and without buttresses. The prediction 
accuracy of the Villemonte method was acceptable at five out 
of six tested data sets. Only for a data set featuring compound 
weir with buttresses, the Villemonte method could not predict the 
measurements accurately. The correction coefficient of the MBB 
method, ψ, was constant throughout these applications. However, at 
low submergence values this value needs to be increased.
The need for a higher correction factor (ψ = 2) when applying 
the MBB method to literature data is attributed to systematic 
differences in experimental configurations and the associated flow 
structure. In Rajaratnam and Muralidhar (1969) and Canto (2000), 
buttresses were either absent or did not extend in the streamwise 
direction, promoting enhanced lateral flow redistribution and trans-
verse momentum exchange upstream of the weir. These effects lead 
to increased energy dissipation and deviations from the quasi-1D, 
hydrostatic pressure assumptions underlying the MBB formulation 
and are therefore not explicitly represented in the model.
In contrast, the upstream-extending buttresses employed in the 
present experiments constrain lateral exchange and promote a 
more aligned upstream approach flow, reducing 3D effects and 
associated losses. Under these conditions, the original correction 
factor (ψ = 1) is sufficient to reproduce the measured discharges. 
Consequently, ψ should be interpreted as a correction accounting for 
unmodelled 3D flow effects and geometric influences rather than 
as a universal constant and is expected to increase in configurations 
where lateral redistribution and contraction effects are pronounced.
Conclusion
The flow over uniform, nonuniform, and asymmetrically config-
ured compound weirs were analyzed at submerged conditions at 
various discharges. Among the tested configurations, when the 
nonuniformity in the configurations is not high, the resistances 
of the weirs were proportional to the blocked frontal area of the 
compound weirs. The highest flow resistances were observed at 
the configuration with the highest weir area (C3) and the highest 
nonuniformity (C8). The flow resistance was linked with not only 
the acceleration and deceleration losses but also the frictional and 
drag resistance occurring around the weir.
The discharge prediction methods available from literature were 
adjusted for compound weirs and tested by comparing their results 
with the measurement data. The recently proposed nonuniform 
flow correction for free-flowing weirs was found effective in 
increasing the accuracy of the methods. The prediction accuracy 
of the methods for uniform to slightly nonuniform configurations 
was acceptable. However, at the highly nonuniform configuration, 
which develops high flow velocity differences over the crest, the 
methods were unsuccessful.
The MBB model developed in this study was found more 
successful, as it decreased the mean and maximum absolute percent 
errors from 8.70% to 2.56% and from 22.05% to 9.62%, respec-
tively, compared to the original Villemonte method corrected for 
nonuniform flow as suggested by Yildiz and Uijttewaal (2025). The 
MBB model relates the head losses to the velocities over the weir 
and therefore was more successful in predicting the measurements 
regarding the highly nonuniform configuration (C8).
The performance of this new model was acceptable at almost 
all tested weir configurations with the same correction coefficient, 
ψ = 1.0. One asymmetrically configured weir geometry, C8, was 
the most sensitive to a change in correction coefficient. That is 
understandable considering the high velocities at the low-height 
weir openings in that configuration.
The performance of the MBB model was evaluated by using 
six data sets from the literature. Applying the model to these 
conditions required a modification in the pressure force term at the 
weir section, particularly when the buttresses did not extend down-
stream. The MBB model successfully predicted all of the recordings 
with a correction coefficient, ψ = 2.0. When compared to the 
Villemonte method, the MBB method produced comparable results 
for the applications including uniform weirs, contracted weirs and 
compound weirs without buttresses. However, in cases involving 
compound weirs with buttresses, the MBB method outperformed 
the Villemonte method. At considerably low submergence ratios, 
the MBB model requires an increase in the correction coefficient; 
otherwise, it converges to only supercritical roots of the flow depth 
over the weir, which are physically incorrect roots.
The approach presented in this paper provides a simple and 
effective tool for estimating the characteristics of multisegment 
compound weirs. Its application to other sharp-crested weir scenar-
ios suggests it could serve as a strong alternative to the well-known 
Villemonte method. Practicing engineers can use the energy loss 
values obtained from the model proposed here to incorporate 
them as a subgrid loss in their numerical models for solving river 
hydrodynamics, especially when the mesh resolution is insufficient 
to accurately represent the weir geometry. Though the performance 
of the proposed model has not been evaluated for broadcrested 
weirs, a similar approach is likely to work well.
Data Availability Statement
Some or all data, models, or code that support the findings of this 
study are available from the corresponding author upon reasona-
ble request.
Acknowledgments
The project was supported by the Dutch Ministry of Public Works 
(Rijkswaterstaat), Case 31147818. Part of the works of B.Y. were 
funded by TUBITAK (Award no. 1059B191900057) of Türkiye.
Author Contributions
Burhan Yildiz: Conceptualization; Data curation; Formal analysis; 
Funding acquisition; Investigation; Methodology; Resources; 
Software; Validation; Visualization; Writing – original draft;
Writing – review and editing. Wim S. J. Uijttewaal: Conceptuali-
zation; Funding acquisition; Methodology; Project administration; 
Supervision; Writing – review and editing.                                     
Supplemental Materials
Calculation steps and the results regarding the “Uncertainty Anal-
ysis in the Experiments,” “Details of the Application of the MBB 
Method to Uniform Rectangular Weirs,” and Tables S1–S5 are 
available online at Figshare repository (https://doi.org/10.6084/m9
.figshare.31213114).
References
Abou-Seida, M. M., and A. A. Quraishi. 1976. “A flow equation for 
submerged rectangular weirs.” Proc. Inst. Civ. Eng. 61 (4): 685–696. 
https://doi.org/10.1680/iicep.1976.3338.
Ali, S., and W. S. J. Uijttewaal. 2013. “Flow resistance of vegetated 
weirlike obstacles during high water stages.” J. Hydraul. Eng. 139 (3): 
325–330. https://doi.org/10.1061/(ASCE)HY.1943-7900.0000671.
04026042-13
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 

---
## Page 14

Amin, M. R., N. Rajaratnam, and D. Z. Zhu. 2022. “Flow and energy 
loss downstream of rectangular sharp-crested weirs for free and sub-
merged flows.” J. Fluids Eng. 144 (3): 031201. https://doi.org/10.1115
/1.4052049.
Aydin, I., A. B. Altan-Sakarya, and C. Sisman. 2011. “Discharge formula 
for rectangular sharp-crested weirs.” Flow Meas. Instrum. 22 (2): 
144–151.
Azimi, A. H., N. Rajaratnam, and D. Z. Zhu. 2016. “Water surface 
characteristics of submerged rectangular sharp-crested weirs.” J. 
Hydraul. Eng. 142 (5): 06016001. https://doi.org/10.1061/(ASCE)HY
.1943-7900.0001110.
Bos, M. G. 1989. Discharge measurement structures. Wageningen, 
Netherlands: International Institute for Land Reclamation and 
Improvement.
Canto, R. R. 2000. “The rating of compound sharp-crested weirs under 
modular and non-modular flow conditions.” Doctoral dissertation, 
Dept. of Civil Engineering, Stellenbosch Univ.
Chanson, H. 2004. Hydraulics of open channel flow. Amsterdam, 
Netherlands: Elsevier.
Fenton, J. D. 1996. “Channel flow over curved boundaries and a 
new hydraulic theory.” In Vol. 2 of Proc., 10th Congress. Beijing: 
International Association for Hydraulic Research.
Gensen, M. R., J. J. Warmink, F. Huthoff, and S. J. Hulscher. 2020. 
“Feedback mechanism in bifurcating river systems: The effect on 
water-level sensitivity.” Water 12 (7): 1915. https://doi.org/10.3390
/w12071915.
Göğüş, M., Z. Defne, and V. Ozkandemir. 2006. “Broad-crested weirs with 
rectangular compound cross sections.” J. Irrig. Drain. Eng. 132 (3): 272–
280. https://doi.org/10.1061/(ASCE)0733-9437(2006)132:3(272).
Jan, C.-D., C.-J. Chang, and F.-H. Kuo. 2009. “Experiments on dis-
charge equations of compound broad-crested weirs.” J. Irrig. Drain. 
Eng. 135 (4): 511–515. https://doi.org/10.1061/(ASCE)IR.1943-4774
.0000019.
Kindsvater, C. E., and R. W. Carter. 1957. “Discharge characteristics of 
rectangular thin-plate weirs.” J. Hydraul. Div. 83 (6): 1–36. https://doi
.org/10.1061/JYCEAJ.0000142.
Kleinhans, M. G., H. R. A. Jagers, E. Mosselman, and C. J. Sloff. 2008. 
“Bifurcation dynamics and avulsion duration in meandering rivers by 
one-dimensional and three-dimensional models.” Water Resour. Res. 
44 (8): W08454. https://doi.org/10.1029/2007WR005912.
Lee, J. T., H. C. Chan, C. K. Huang, and J. M. Leu. 2012. “Experiments 
on hydraulic relations for flow over a compound sharp-crested weir.” 
Int. J. Phys. Sci. 7 (14): 2229–2237.
Levenberg, K. 1944. “A method for the solution of certain non-linear 
problems in least squares.” Q. Appl. Math. 2 (2): 164–168. https://doi
.org/10.1090/qam/10666.
Li, S., J. Yang, and A. Ansell. 2021. “Discharge prediction for 
rectangular sharp-crested weirs by machine learning techniques.” 
Flow Meas. Instrum. 79 (Jun): 101931. https://doi.org/10.1016/j
.flowmeasinst.2021.101931.
Marquardt, D. W. 1963. “An algorithm for least-squares estimation of 
nonlinear parameters.” J. Soc. Ind. Appl. Math. 11 (2): 431–441. 
https://doi.org/10.1137/0111030.
Martinez, J., J. Reca, M. T. Morillas, and J. G. Lopez. 2005. “Design and 
calibration of a compound sharp-crested weir.” J. Hydraul. Eng. 
131 (2): 112–116. https://doi.org/10.1061/(ASCE)0733-9429(2005)
131:2(112).                                                                                              
Nouri, M., P. Sihag, O. Kisi, M. Hemmati, S. Shahid, and R. M. 
Adnan. 2023. “Prediction of the discharge coefficient in compound 
broad-crested-weir gate by supervised data mining techniques.” 
Sustainability 15 (1): 433. https://doi.org/10.3390/su15010433.
Rajaratnam, N., and D. Muralidhar. 1969. “Flow below deeply submerged 
rectangular weirs.” J. Hydraul. Res. 7 (3): 355–374. https://doi.org/10
.1080/00221686909500273.
Rouse, H. 1946. Elementary mechanics of fluids. New York: Dover.
Seckin, G., M. Ardiclioglu, H. Cagatay, M. Cobaner, and R. Yurtal. 2009. 
“Experimental investigation of kinetic energy and momentum correc-
tion coefficients in open channels.” Sci. Res. Essays 4 (5): 473–478.
Swamee, P. K. 1988. “Generalized rectangular weir equations.” J. 
Hydraul. Eng. 114 (8): 945–949. https://doi.org/10.1061/(ASCE)0733
-9429(1988)114:8(945).
Tullis, B. P., J. C. Young, and M. A. Chandler. 2007. “Head-
discharge 
relationships 
for 
submerged 
labyrinth 
weirs.” 
J. 
Hydraul. Eng. 133 (3): 248–254. https://doi.org/10.1061/(ASCE)0733
-9429(2007)133:3(248).
Villemonte, J. R. 1947. “Submerged-weir discharge studies.” Engineering 
News Record, December 25, 1947.
Wessels, P. 1986. “Korreksie vir die effek van versuiping op skerpk-
ruinmeetstrukture.” Doctoral dissertation, Dept. of Civil Engineering, 
Universiteit van Pretoria.
Wessels, P., and A. Rooseboom. 2009. “Flow-gauging structures in South 
African rivers. Part 2: Calibration.” Water SA 35 (1): 11–19.
Wols, B., W. S. Uijttewaal, R. J. Labeur, and G. S. Stelling. 2006. 
“Rapidly varying flow over oblique weirs.” In Proc., 7th Int. Conf. 
on Hydroscience and Engineering. Beijing: International Association 
for Hydraulic Research.
Wu, S., and N. Rajaratnam. 1996. “Submerged flow regimes of rectangu-
lar sharp-crested weirs.” J. Hydraul. Eng. 122 (7): 412–414. https://
doi.org/10.1061/(ASCE)0733-9429(1996)122:7(412).
Yildiz, B., L. Ambagts, M. F. Yossef, and E. Mosselman. 2024. 
“Evaluation of different numerical approaches to modeling flood 
flows over groynes.” Water Resour. Res. 60 (6): e2023WR036895. 
https://doi.org/10.1029/2023WR036895.
Yildiz, B., and W. Uijttewaal. 2023. “Experimental analysis of 
flow over rectangular sharp-crested compound weirs.” In Proc., 
40th IAHR World Congress 2023: Rivers-Connecting Mountains 
and Coasts. Beijing: International Association for Hydraulic 
Research.
Yildiz, B., and W. S. J. Uijttewaal. 2025. “Estimation of discharge coef-
ficients for free-flowing compound weirs with upstream horizontal 
flow contraction.” J. Hydraul. Eng. 151 (4): 04025013. https://doi.org
/10.1061/JHEND8.HYENG-14133.
Zahiri, A., X. Tang, and H. M. Azamathulla. 2014. “Mathematical 
modeling of flow discharge over compound sharp-crested weirs.” 
J. Hydro-Environ. Res. 8 (3): 194–199. https://doi.org/10.1016/j.jher
.2014.01.001.
04026042-14
© ASCE
J. Hydraul. Eng.
 J. Hydraul. Eng., 2026, 152(6): 04026042 
 Downloaded from ascelibrary.org by """Indian Institute of Technology, Kanpur""" on 12/12/26. 
Copyright ASCE; all rights reserved, including rights for text and data mining and training of artificial intelligence or similar technologies. 
