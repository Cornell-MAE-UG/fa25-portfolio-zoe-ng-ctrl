---
layout: project
title: Torque Wrench Redesign
description: Beam analysis, material selection, and finite element analysis for MAE 3270
technologies: MATLAB, Autodesk Fusion, ANSYS
---

This MAE 3270 project evaluates a horizontally indicating, non-ratcheting torque wrench with a 3/8-inch square drive. At 600 in·lbf, the handle must deflect at least 1.00 in, with safety factors of at least 2.0 for static strength, 2.0 for fracture from a 0.04-in edge crack, and 1.5 for fatigue under fully reversed torque for 100,000 cycles.

## Baseline design

### Analytical results

I modeled the handle as a uniform, linear-elastic cantilever. The force acts across the width at the end, in the plane of the wrench. The 16-in moment arm gives a 37.50-lbf force. The handle is 0.45 in wide in the direction of bending and 0.50 in thick. The assignment specifies M42 steel with Young’s modulus 32.0 Mpsi, Poisson’s ratio 0.29, strength input 370 ksi, fracture toughness 15 ksi√in, and fatigue strength amplitude 150 ksi.

With width *h* and thickness *b*, the section moment of inertia is *I* = *bh*³/12 = 0.00379688 in⁴. The root bending stress is *T*(*h*/2)/*I*, and the load-point deflection is *FL*³/(3*EI*). For the crack check, *K* = 1.12σ√(π*a*) = 14.12 ksi√in. The fully reversed bending stress has zero mean and an amplitude equal to the peak nominal stress.

| Metric | Baseline beam result | Requirement |
| --- | ---: | --- |
| Peak nominal tensile stress | 35.56 ksi | Reference for hand-to-FEM comparison |
| Load-point deflection | 0.4214 in | ≥ 1.00 in · Fail |
| Static strength safety factor | 10.41 | ≥ 2.00 · Pass |
| Fracture safety factor | 1.06 | ≥ 2.00 · Fail |
| Fatigue safety factor | 4.22 | ≥ 1.50 · Pass |

The handle-only estimate is 1.044 lb and $6.26 in raw material. The assignment’s M42 record lists the alloy as recyclable, with average machinability and acceptable freshwater corrosion resistance.

### Baseline finite element results

**Pending baseline ANSYS solve.** Add stress and load-direction displacement plots with units, a peak stress marker, and the load-point probe location.

| Metric | Beam model | ANSYS | Difference relative to beam model |
| --- | ---: | ---: | ---: |
| Peak tensile normal stress | 35.56 ksi | Pending | Pending |
| Load-point deflection | 0.4214 in | Pending | Pending |

### Comparison of beam and FEM results

**Pending baseline results and peak location.** The beam model assumes a perfectly built-in section at the drive center and omits drive torsion and the three-dimensional junction. Compare the FEM tensile peak and its location with the nominal beam stress. Use the stress at a straight handle section as a second check. The extended drive and clamp can affect the effective compliance, so compare displacement at the load location in the force direction.

## Improved design

### CAD and dimensions

**Pending dimensioned Fusion screenshots.** The preliminary design uses a 28.00-in moment arm, a 0.450-in handle width, and a 0.600-in thickness. The 0.375-in square drive protrudes 0.500 in, with a proposed 0.030-in root fillet and a 0.400-in clamped region.

Increasing the moment arm increases beam deflection with its square at fixed torque. Increasing the thickness reduces nominal bending stress. Together these changes increase deflection while reducing nominal handle stress from 35.56 to 29.63 ksi. The longer handle requires more working clearance.

### Material and design checks

Aged 18Ni(250) maraging steel is the preliminary candidate because it combines high yield strength with fracture toughness. The room-temperature screening values are 195.3 GPa for Young’s modulus, 0.308 for Poisson’s ratio, 1,696 MPa for yield strength, and 110 MPa√m for fracture toughness. The fatigue strength and the grade and condition used in the final model are pending. [NIST material data, Table 4.2](https://www.govinfo.gov/content/pkg/GOVPUB-C13-7d223297ef99e3640463d317900f95c9/pdf/GOVPUB-C13-7d223297ef99e3640463d317900f95c9.pdf#page=50)

| Metric | Preliminary beam result | Requirement |
| --- | ---: | ---: |
| Peak nominal tensile stress | 29.63 ksi | Used in analytical safety checks |
| Load-point deflection | 1.215 in | ≥ 1.00 in |
| Static strength safety factor | 8.30 | ≥ 2.00 |
| Fracture safety factor | 8.51 | ≥ 2.00 |
| Fatigue safety factor | Pending fatigue data | ≥ 1.50 |

The beam margins apply to the handle. A separate square-shaft torsion estimate at 600 in·lbf gives approximately 54.7 ksi shear and 94.7 ksi von Mises stress in the drive. This gives a preliminary drive yield factor of 2.60 and requires at least 142 ksi fully reversed fatigue strength for a 1.5 fatigue factor under the equivalent-stress screening model. The drive root and clamp region require FEM review.

[Download the MATLAB calculation script]({{ '/assets/torque_wrench.m' | relative_url }})

### FEM loading and boundary conditions

**Pending annotated ANSYS setup image.** Apply 21.429 lbf across the handle at the load face 28.00 in from the drive center. Fix the upper 0.400 in of the square drive as specified in the assignment.

### FEM stress contours

**Pending maximum principal stress contour and peak-location detail.** Include the stress scale and units.

### FEM results and requirements

| Metric | Beam model | Improved FEM result | Requirement |
| --- | ---: | ---: | --- |
| Peak tensile normal stress and location | 29.63 ksi at the nominal root | Pending | Report global peak |
| Load-direction deflection at handle end | 1.215 in | Pending | ≥ 1.00 in |
| Deflection sensitivity at rated torque | 0.002025 in/(in·lbf) | Pending | Load-point deflection ÷ 600 in·lbf |
| Static strength safety factor | 8.30 | Pending | ≥ 2.00 |
| Fracture safety factor | 8.51 | Pending | ≥ 2.00 |
| Fatigue safety factor | Pending material data | Pending | ≥ 1.50 |

**Pending redesign comparison.** Report the difference from the beam model for stress and displacement. Check static strength using the resolved peak von Mises stress, fracture using tension normal to the assumed crack, and fatigue using the reversed-load stress amplitude. Record the governing location for each check.

### Weight, cost, and material considerations

**Pending Fusion volume and Granta record.** Estimate weight from modeled volume times density and material cost from weight times price per pound. Record recyclability, machinability in the relevant condition, and freshwater corrosion resistance.

### Reflection

1. Before selling the wrench, I would evaluate grip comfort, clearance, calibration repeatability, and what happens if a user overloads it. Stock availability and the cost of aging, machining, and corrosion protection would affect the production decision.
2. I would need to learn how to specify the drive fit and tolerances, select a practical machining and heat-treatment sequence, and validate calibration and fatigue life. I would also need supplier quotes and production time estimates to set a realistic cost.
3. I would consult torque-tool test standards through the library, discuss tolerances and sequencing with a machinist and heat-treatment supplier, and work with a test lab to validate a prototype on calibrated equipment.
4. A material record and a beam model are useful starting points, but measured performance depends on the geometry, processing, and use conditions. I plan to keep learning through prototype tests, design reviews, and reviewing the standards that govern my work.

**Before publishing:** Confirm the reflection reflects my own experience and add collaborator credit if applicable.
