---
layout: project
title: Torque Wrench Redesign
description: Beam analysis, material selection, and finite element analysis for MAE 3270
image: /assets/images/improvednormalstresszoom.png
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

The Fusion model has a 28.30-in overall handle length and a 28.00-in moment arm. The drive center is 0.30 in from the rear end. The handle is 0.45 in wide and 0.60 in thick. The 0.375 × 0.375-in square drive protrudes 0.50 in, with an upper 0.40-in clamped section, a lower 0.10-in free section, and a 0.03-in root fillet.

At fixed torque, deflection scales with the square of the moment arm. Increasing thickness at constant width lowers nominal handle stress from 35.56 to 29.63 ksi. The fillet smooths the junction to reduce local stress concentration. The longer handle requires more working clearance.

<figure class="mb-3">
  <a href="{{ '/assets/images/wrenchCAD.png' | relative_url }}">
    <img class="img-fluid w-100" src="{{ '/assets/images/wrenchCAD.png' | relative_url }}" alt="Isometric view of the Fusion wrench model." loading="lazy">
  </a>
  <figcaption class="small mt-2">Figure 4. Isometric view of the Fusion wrench model.</figcaption>
</figure>

<figure class="mb-3">
  <a href="{{ '/assets/images/TorqueWrenchDrawing.png' | relative_url }}">
    <img class="img-fluid w-100" src="{{ '/assets/images/TorqueWrenchDrawing.png' | relative_url }}" alt="Engineering drawing with dimensions in inches and enlarged drive detail. Select the drawing for full resolution." loading="lazy">
  </a>
  <figcaption class="small mt-2">Figure 5. Engineering drawing with dimensions in inches and enlarged drive detail. Select the drawing for full resolution.</figcaption>
</figure>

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

The handle meets all four analytical targets. A separate torsion model estimates 54.7 ksi shear and 94.7 ksi equivalent stress in the 3/8-in square drive. Its fatigue factor of 1.27 flags the drive for closer FEM review.

[Download the MATLAB calculation script]({{ '/assets/torque_wrench.m' | relative_url }})

### FEM loading and boundary conditions

The linear-elastic ANSYS static model used Maraging Steel 250 (*E* = 27.30 Mpsi, *ν* = 0.3165) and the default program-controlled mesh. ANSYS joined the two solid bodies with automatically generated bonded contact. The upper 0.40 in of the drive was fixed. A 21.429-lbf (95.32-N) force acted on the handle end face in global −Z, 28.00 in from the drive center. The handle runs along global X.

<figure class="mb-3">
  <a href="{{ '/assets/images/improvedBC.png' | relative_url }}">
    <img class="img-fluid w-100" src="{{ '/assets/images/improvedBC.png' | relative_url }}" alt="Fixed support on the upper drive (A) and transverse end-face force (B)." loading="lazy">
  </a>
  <figcaption class="small mt-2">Figure 6. Fixed support on the upper drive (A) and transverse end-face force (B).</figcaption>
</figure>

### FEM stress contours

<figure class="mb-3">
  <a href="{{ '/assets/images/improvednormalstress.png' | relative_url }}">
    <img class="img-fluid w-100" src="{{ '/assets/images/improvednormalstress.png' | relative_url }}" alt="Longitudinal X normal stress ranges from −30.93 to 35.70 ksi." loading="lazy">
  </a>
  <figcaption class="small mt-2">Figure 7. Longitudinal X normal stress ranges from −30.93 to 35.70 ksi.</figcaption>
</figure>

<figure class="mb-3">
  <a href="{{ '/assets/images/improvednormalstresszoom.png' | relative_url }}">
    <img class="img-fluid w-100" src="{{ '/assets/images/improvednormalstresszoom.png' | relative_url }}" alt="Longitudinal tensile stress peaks near the drive-to-handle junction." loading="lazy">
  </a>
  <figcaption class="small mt-2">Figure 8. Longitudinal tensile stress peaks near the drive-to-handle junction.</figcaption>
</figure>

<figure class="mb-3">
  <a href="{{ '/assets/images/improveddeformation.png' | relative_url }}">
    <img class="img-fluid w-100" src="{{ '/assets/images/improveddeformation.png' | relative_url }}" alt="Total deformation ranges from zero at the support to 1.31382 in at the loaded end." loading="lazy">
  </a>
  <figcaption class="small mt-2">Figure 9. Total deformation ranges from zero at the support to 1.31382 in at the loaded end.</figcaption>
</figure>

<figure class="mb-3">
  <a href="{{ '/assets/images/improvedvonmises.png' | relative_url }}">
    <img class="img-fluid w-100" src="{{ '/assets/images/improvedvonmises.png' | relative_url }}" alt="The peak equivalent von Mises stress is 99.07 ksi." loading="lazy">
  </a>
  <figcaption class="small mt-2">Figure 10. The peak equivalent von Mises stress is 99.07 ksi.</figcaption>
</figure>

<figure class="mb-3">
  <a href="{{ '/assets/images/vonmisescloseup.png' | relative_url }}">
    <img class="img-fluid w-100" src="{{ '/assets/images/vonmisescloseup.png' | relative_url }}" alt="Equivalent stress peaks near the fixed-to-free boundary on the drive, above the root fillet." loading="lazy">
  </a>
  <figcaption class="small mt-2">Figure 11. Equivalent stress peaks near the fixed-to-free boundary on the drive, above the root fillet.</figcaption>
</figure>

<figure class="mb-3">
  <a href="{{ '/assets/images/improvedprincipalstress.png' | relative_url }}">
    <img class="img-fluid w-100" src="{{ '/assets/images/improvedprincipalstress.png' | relative_url }}" alt="Maximum principal stress reaches 66.04 ksi under the applied load." loading="lazy">
  </a>
  <figcaption class="small mt-2">Figure 12. Maximum principal stress reaches 66.04 ksi under the applied load.</figcaption>
</figure>

### FEM results and requirements

| Metric | Beam model | FEM | Difference |
| --- | --- | --- | --- |
| Peak longitudinal stress (ksi) | 29.63 | 35.70 | +20.5% |
| Load-point deflection (in) | 1.261 | 1.31370 | +4.2% |
| Sensitivity [in/(in·lbf)] | 0.002101 | 0.002190 | +4.2% |
{: .torque-results}

The comparison uses peak X normal stress and the magnitude of the minimum Z displacement (−1.31370 in). Sensitivity is the load-point deflection divided by 600 in·lbf. Compared with the baseline FEM, peak longitudinal normal stress fell **72.9%** and load-direction deflection reached **2.84 times** the baseline. The two models combine changes in length, thickness, material, and junction geometry, so the comparison cannot isolate the effect of the fillet.

| Check | FEM-based result | Target |
| --- | --- | --- |
| Load-point deflection | 1.31370 in · Meets | ≥ 1.00 in |
| Ductile yield, von Mises | 2.40 · Meets | ≥ 2.00 |
| Edge crack, longitudinal stress | 7.69 · Meets in screen | ≥ 2.00 |
| Edge crack, principal tension | 4.16 · Meets in screen | ≥ 2.00 |
| Fatigue, longitudinal bending | 3.36 · Meets in screen | ≥ 1.50 |
| Fatigue, equivalent stress | 1.21 · Below target | ≥ 1.50 |
{: .torque-results}

The ductile yield factor uses 238 ksi divided by peak von Mises stress. Both fracture estimates use *K* = 1.12σ√(π*a*) with *a* = 0.04 in and *K*₍IC₎ = 109 ksi√in. The longitudinal estimate extends the beam calculation to FEM. The peak principal tension gives a more demanding crack-opening screen for the applied load. A full reversed-load fracture assessment also needs the opposite-load principal tension and crack orientation.

Under proportional fully reversed loading, the largest absolute longitudinal stress gives the bending-only fatigue factor. With the same 120 ksi fatigue strength, using 99.07 ksi as the equivalent alternating stress gives **1.21**, below 1.50. **Full-wrench fatigue remains unresolved.** Drive torsion, the abrupt support boundary, and bonded contact can influence the local stress and load transfer. Mesh convergence and a dedicated multiaxial fatigue assessment remain open. Handle length leaves the drive torque unchanged, and a larger fillet may have limited effect at the clamp boundary.

### Weight, cost, and material considerations

The Fusion volume is **7.712 in³**. At **0.286 lb/in³** and **$16.40/lb**, the estimated weight is **2.206 lb** and the raw material cost is **$36.17**. The Granta price range is $15.50–17.30/lb and the listed machining speed is 10 sfm. Cost and slow machining are trade-offs for the alloy’s strength and toughness.

Granta lists the alloy as recyclable, with no functional recycling and 40% recycled content in current supply. Freshwater corrosion resistance is acceptable and saltwater use is limited.

### Reflection

1. Before selling the wrench, I would evaluate grip comfort, clearance, calibration repeatability, and what happens if a user overloads it. Stock availability and the cost of aging, machining, and corrosion protection would affect the production decision.
2. I would need to learn how to specify the drive fit and tolerances, select a practical machining and heat-treatment sequence, and validate calibration and fatigue life. I would also need supplier quotes and production time estimates to set a realistic cost.
3. I would consult torque-tool test standards through the library, discuss tolerances and sequencing with a machinist and heat-treatment supplier, and work with a test lab to validate a prototype on calibrated equipment.
4. A material record and a beam model are useful starting points, but measured performance depends on the geometry, processing, and use conditions. I plan to keep learning through prototype tests, design reviews, and reviewing the standards that govern my work.
