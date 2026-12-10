---
layout: project
title: Torque Wrench Redesign
description: Beam analysis, material selection, and finite element analysis for MAE 3270
image:
technologies: MATLAB, Autodesk Fusion, ANSYS
---

This MAE 3270 project evaluates a horizontally indicating, non-ratcheting torque wrench with a 3/8-inch square drive. At 600 in·lbf, the handle must deflect at least 1.00 in, with safety factors of at least 2.0 for static strength, 2.0 for fracture from a 0.04-in edge crack, and 1.5 for fatigue under fully reversed torque for 100,000 cycles.

## Baseline design

### Analytical results

I modeled the handle as a uniform, linear-elastic cantilever. The force acts across the width at the end, in the plane of the wrench. The 16-in moment arm gives a 37.50-lbf force. The handle is 0.45 in wide in the direction of bending and 0.50 in thick. The assignment specifies M42 steel with Young’s modulus 32.0 Mpsi, Poisson’s ratio 0.29, strength input 370 ksi, fracture toughness 15 ksi√in, and fatigue strength amplitude 150 ksi.

With width *h* and thickness *b*, the section moment of inertia is *I* = *bh*³/12 = 0.00379688 in⁴. The root bending stress is *T*(*h*/2)/*I*, and the load-point deflection is *FL*³/(3*EI*). For the crack check, *K* = 1.12σ√(π*a*) = 14.12 ksi√in. The fully reversed bending stress has zero mean and an amplitude equal to the peak nominal stress.

| Metric | Beam model | Target | Status |
| --- | --- | --- | --- |
| Peak tensile stress (ksi) | 35.56 | — | — |
| Load-point deflection (in) | 0.4214 | ≥ 1.00 | Fail |
| Static strength factor | 10.41 | ≥ 2.00 | Pass |
| Fracture safety factor | 1.06 | ≥ 2.00 | Fail |
| Fatigue safety factor | 4.22 | ≥ 1.50 | Pass |
{: .torque-results}

The handle-only estimate is 1.044 lb and $6.26 in raw material. The assignment’s M42 record lists the alloy as recyclable, with average machinability and acceptable freshwater corrosion resistance.

### Baseline finite element results

I ran a linear-elastic static structural analysis in ANSYS using the supplied baseline CAD, M42 steel (*E* = 32.0 Mpsi, *ν* = 0.29), and the default program-controlled mesh. I fixed nine faces on the upper 0.4 in of the square drive and applied 37.50 lbf (166.81 N) to the handle end face in global X.

The global Z normal stress ranged from **−113.94 ksi to 131.68 ksi**, with the tensile peak on the wrench body at the drive-to-handle junction. The maximum principal stress was **166.08 ksi**. At the loaded end, the maximum total deformation was **0.46303 in** and the maximum X displacement was **0.46295 in**. The two are nearly identical because the handle moves predominantly in the force direction.

<figure class="mb-3">
  <a href="{{ '/assets/images/normalstresszoomout.png' | relative_url }}">
    <img class="img-fluid w-100" src="{{ '/assets/images/normalstresszoomout.png' | relative_url }}" alt="ANSYS global Z normal stress contour across the baseline wrench, with a 907.9 MPa peak near the drive." loading="lazy">
  </a>
  <figcaption class="small mt-2">Figure 1. Global Z normal stress across the baseline wrench. The legend is in MPa.</figcaption>
</figure>

<figure class="mb-3">
  <a href="{{ '/assets/images/normalstress.png' | relative_url }}">
    <img class="img-fluid w-100" src="{{ '/assets/images/normalstress.png' | relative_url }}" alt="Close-up of the baseline drive-to-handle junction, with the tensile stress peak marked on the wrench body." loading="lazy">
  </a>
  <figcaption class="small mt-2">Figure 2. Close-up of the drive-to-handle junction, where Z normal stress peaks at 131.68 ksi.</figcaption>
</figure>

<figure class="mb-3">
  <a href="{{ '/assets/images/totaldeformation.png' | relative_url }}">
    <img class="img-fluid w-100" src="{{ '/assets/images/totaldeformation.png' | relative_url }}" alt="ANSYS total deformation contour with a maximum of 11.761 mm at the loaded end." loading="lazy">
  </a>
  <figcaption class="small mt-2">Figure 3. Total deformation peaks at 0.46303 in at the loaded end. The legend is in mm.</figcaption>
</figure>

### Comparison of beam and FEM results

| Metric | Beam model | FEM | Difference |
| --- | --- | --- | --- |
| Peak Z normal stress (ksi) | 35.56 | 131.68 | +270.3% |
| X deflection at load point (in) | 0.4214 | 0.46295 | +9.9% |
{: .torque-results}

Differences are relative to the beam predictions. The uniform cantilever predicts nominal bending stress, while the three-dimensional junction concentrates stress where the square drive meets the wrench body. That local peak may be mesh-sensitive. Mesh convergence has yet to be established.

The beam assumes a perfectly fixed section at the drive center. In ANSYS, the support acts on the upper drive faces, leaving the lower drive and junction free to deform. This added compliance and the actual geometry help explain the higher end deflection. Both calculations fall below the 1.00-in target.

## Improved design

### CAD and dimensions

**Pending dimensioned Fusion screenshots.** The preliminary design uses a 28.00-in moment arm, a 0.450-in handle width, and a 0.600-in thickness. The 0.375-in square drive protrudes 0.500 in, with a proposed 0.030-in root fillet and a 0.400-in clamped region.

Increasing the moment arm increases beam deflection with its square at fixed torque. Increasing the thickness reduces nominal bending stress. Together these changes increase deflection while reducing nominal handle stress from 35.56 to 29.63 ksi. The longer handle requires more working clearance.

### Material and design checks

The candidate is **Maraging steel, 250, maraged at 482°C**, from Granta EduPack Level 3. Its high yield strength and fracture toughness improve the handle’s structural margins, and its lower modulus increases deflection. At room temperature, the selected inputs are **27.3 Mpsi** for Young’s modulus and **0.3165** for Poisson’s ratio. Lower-bound values are **238 ksi** for yield, **245 ksi** for ultimate tensile strength, **109 ksi√in** for fracture toughness, and **120 ksi** for fatigue stress amplitude. The fatigue value is the low end of Granta’s modeled 120–154 ksi range at 100,000 cycles and *R* = −1. The yield criterion uses the yield strength, with 5–6% elongation listed in the record.

| Metric | Beam model | Target |
| --- | --- | --- |
| Peak tensile stress (ksi) | 29.63 | — |
| Load-point deflection (in) | 1.261 | ≥ 1.00 |
| Static strength factor | 8.03 | ≥ 2.00 |
| Fracture safety factor | 9.27 | ≥ 2.00 |
| Fatigue safety factor | 4.05 | ≥ 1.50 |
{: .torque-results}

The handle meets the four analytical targets at the proposed dimensions. A separate square-shaft torsion screen estimates **54.7 ksi shear** and **94.7 ksi equivalent stress** in the 3/8-in drive. The nominal drive yield factor is **2.51**, but its fatigue factor is **1.27**, below 1.50. This screen requires **142.1 ksi** fatigue strength at the estimated drive stress, or an equivalent alternating stress of **80.0 ksi** or less with the Granta lower bound. The fillet can reduce the junction concentration, while the square drive still transmits the full torque. The geometry is suitable for a first FEM iteration. The drive fatigue shortfall needs resolved local stresses and, if torsion governs, a fatigue model or torsion data appropriate to the loading.

[Download the MATLAB calculation script]({{ '/assets/torque_wrench.m' | relative_url }})

### FEM loading and boundary conditions

**Pending annotated ANSYS setup image.** Apply 21.429 lbf across the handle at the load face 28.00 in from the drive center. Fix the upper 0.400 in of the square drive as specified in the assignment.

### FEM stress contours

**Pending maximum principal stress contour and peak-location detail.** Include the stress scale and units.

### FEM results and requirements

| Metric | Beam model | FEM | Target |
| --- | --- | --- | --- |
| Peak tensile stress (ksi) | 29.63 | Pending | — |
| Load-point deflection (in) | 1.261 | Pending | ≥ 1.00 |
| Sensitivity [in/(in·lbf)] | 0.002101 | Pending | — |
| Static strength factor | 8.03 | Pending | ≥ 2.00 |
| Fracture safety factor | 9.27 | Pending | ≥ 2.00 |
| Fatigue safety factor | 4.05 | Pending | ≥ 1.50 |
{: .torque-results}

Sensitivity is the load-point deflection divided by the rated torque of 600 in·lbf.

**Pending redesign comparison.** Report the difference from the beam model for stress and displacement. Check static strength using the resolved peak von Mises stress, fracture using tension normal to the assumed crack, and fatigue using the reversed-load stress amplitude. Record the governing location for each check.

### Weight, cost, and material considerations

At **0.286 lb/in³** and **$16.40/lb**, the modeled 28-in beam portion is **2.162 lb** and **$35.46** in raw material. Including the rear overhang and square drive gives an unfilleted estimate of **2.205 lb** and **$36.17**. The Fusion volume will refine this estimate. The Granta price range is $15.50–17.30/lb, and the listed machining speed is 10 sfm. Cost and slow machining are trade-offs for the alloy’s strength and toughness.

Granta lists the alloy as recyclable, with no functional recycling and 40% recycled content in current supply. Freshwater corrosion resistance is acceptable and saltwater use is limited.

### Reflection

1. Before selling the wrench, I would evaluate grip comfort, clearance, calibration repeatability, and what happens if a user overloads it. Stock availability and the cost of aging, machining, and corrosion protection would affect the production decision.
2. I would need to learn how to specify the drive fit and tolerances, select a practical machining and heat-treatment sequence, and validate calibration and fatigue life. I would also need supplier quotes and production time estimates to set a realistic cost.
3. I would consult torque-tool test standards through the library, discuss tolerances and sequencing with a machinist and heat-treatment supplier, and work with a test lab to validate a prototype on calibrated equipment.
4. A material record and a beam model are useful starting points, but measured performance depends on the geometry, processing, and use conditions. I plan to keep learning through prototype tests, design reviews, and reviewing the standards that govern my work.

**Before publishing:** Confirm the reflection reflects my own experience and add collaborator credit if applicable.
