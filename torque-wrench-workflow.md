# MAE 3270 torque wrench workflow

## 1. Start with the baseline ANSYS solve

Use Cornell’s supplied Discovery baseline through the [course FEM help page](https://confluence.cornell.edu/spaces/SIMULATION/pages/821526750/MAE+3270+Last+HW+Fall+2026+Help+Page+for+FEM+using+Ansys). In the lecture, jump to 24:49 for geometry, 43:18 for meshing, 50:28 for setup, and 1:04:17 for results. Verify the supplied model is 0.450 in wide and 0.500 in thick with a 16.00-in drive-to-load distance. Use the current handout for the design criteria.

## 2. Get the Granta record before finalizing the improved design

Search for **18Ni(250) maraging steel, wrought, aged**. Record the exact Granta record name, product form, aging condition, temperature, units, and source or export. Pull these fields:

| Field | Units or details |
| --- | --- |
| Young’s modulus | psi or GPa. Use the upper end for a conservative deflection screen. |
| Poisson’s ratio | Dimensionless. Enter in ANSYS with Young’s modulus. |
| Tensile yield strength or 0.2% proof stress | ksi or MPa. Use the lower end for the ductile yield check. |
| Ultimate tensile strength and elongation | ksi or MPa and percent. Record for material description and failure-criterion justification. |
| Plane-strain fracture toughness, KIC | ksi√in or MPa√m. Use the lower end and note orientation when available. |
| Fatigue strength at 100,000 cycles | Stress **amplitude** at R = −1, in ksi or MPa. Open the S–N plot if necessary. Record test type, surface finish, and any specified survival probability. |
| Density | lb/in³ or kg/m³. |
| Material price | USD/lb or USD/kg, with the displayed range. |
| Recyclability | Database rating or check mark. |
| Machinability | Rating and material condition. |
| Freshwater corrosion resistance | Database rating. |

If Granta only shows a stress range at R = −1, divide it by two to get the amplitude. If it supplies an endurance value at another life or a curve at another R, keep the 100,000-cycle check pending while you confirm an appropriate source. [Published fully reversed tests on aged 18Ni(250)](https://www.sciencedirect.com/science/article/pii/S0921509317312777) are a possible course-approved fallback if grade, condition, and test basis match. For conversions, 1 GPa = 145,038 psi, 1 MPa = 145.038 psi, 1 MPa√m = 0.9100 ksi√in, 1 kg/m³ ≈ 0.0000361273 lb/in³, and USD/kg ÷ 2.20462 = USD/lb.

Run the MATLAB script with the verified properties. The candidate needs E ≤ 34.41 Mpsi for nominal deflection. For the handle alone it needs yield ≥ 59.26 ksi, KIC ≥ 23.53 ksi√in, and fatigue strength ≥ 44.44 ksi. The square-drive torsion screen is more demanding: about 189.5 ksi yield, 43.4 ksi√in toughness for the simplified principal-tension crack check, and 142.1 ksi equivalent fully reversed fatigue strength. The last two use a simplified edge crack and von Mises fatigue screen, respectively. Use the actual FEM results when available. A larger L increases compliance without reducing drive torque.

## 3. Build the improved Fusion geometry

Set document units to inches. Use x along the handle, y across its width, z along the drive. Put the origin at the drive center on the top of the handle.

1. Sketch a rectangle in XY from x = −0.300 to +28.000 in and y = −0.225 to +0.225 in. Extrude from z = 0 down to −0.600 in. Overall handle length is 28.300 in.
2. On the top face, sketch a square centered on the origin, with x and y from −0.1875 to +0.1875 in. Extrude +0.500 in as **Join**.
3. Fillet the four base edges where the drive meets the handle, radius 0.030 in. Keep the upper drive square. Offset a plane to z = +0.100 in and use **Split Face** on the four drive sidewalls. This identifies the upper 0.400 in for support. The nominal load-face center is (28.000, 0, −0.300) in.
4. Save the Fusion file and export STEP. Capture a dimensioned isometric and a side or top view if needed to show the drive, fillet, support split, and moment arm. Record the solid’s volume in in³ from Fusion properties. Check the split faces survived STEP import and recreate the split in Discovery if needed.

## 4. Run both cases in ANSYS Workbench

1. Create two **Static Structural** systems. Import the supplied Discovery baseline into the first and the Fusion STEP into the second. Use consistent inch–lbf display units. For multi-body course geometry, use shared topology if the bodies form one continuous wrench and confirm interface connectivity before solving.
2. In **Engineering Data**, add Isotropic Elasticity with each model’s E and ν. Use baseline E = 32.0 Mpsi and ν = 0.29. Use the verified candidate record for the redesign. In Mechanical, assign the correct material to every body in each model. Density is useful for mass reporting and is unnecessary for the force-only solve.
3. Insert **Fixed Support** on the faces representing the socket grip over the upper 0.400 in of the drive, following the course baseline scope. Leave the lower 0.100 in free. For the redesign, select the four upper sidewall patches. Record if you also scope the top cap to match the course model, and keep the scope consistent between runs.
4. Insert **Force** scoped to the entire end face and define components. In the Fusion axes use FY = +37.500 lbf for baseline and +21.4286 lbf for the redesign, with other components zero. For the supplied geometry, inspect the axis triad and use its across-width direction. A face force distributes the load and places the resultant through the face center.
5. Use quadratic solid elements. A starting mesh is 0.20 in globally and roughly 0.010 in at the drive root for the filleted design. Refine the local size to 0.0075 and then 0.005 in if needed. Confirm several elements across each handle dimension and inspect transitions. Record mesh sizes, element counts, and changes in displacement and resolved hotspot stress. If the exact idealized clamp edge peak rises with refinement, report the raw peak and location and discuss the boundary-condition sensitivity. Also record a resolved stress away from the edge.
6. Insert **Maximum Principal Stress** for maximum tensile normal stress, **Equivalent (von-Mises) Stress** for ductile yield, and **Directional Deformation** aligned with the force. Scope the displacement to the load face and record the face average or a center probe consistently for both runs. Insert a **Normal Stress** result along the beam axis if helpful for a nominal-section comparison. Add reaction force and moment results at the support. Verify force balance and a torque component of 600 in·lbf in magnitude about the drive axis. For the centered moment arm check, use a moment summation point on that axis.
7. Solve at +600 in·lbf. For the fatigue and fracture screens, also solve at −600 in·lbf or use linear stress reversal. In a proportional linear model, the maximum principal stress after reversal equals the negative of the original minimum principal stress at the same point. Inspect tensile hotspots from both signs for crack opening. Use maximum von Mises stress for ductile yield and as the preliminary fully reversed equivalent fatigue amplitude. If the material data and hotspot require a torsional or multiaxial fatigue approach, identify that limitation in the write-up. Use the local tensile stress normal to the assumed crack plane in K = 1.12σ√(πa). Using the local maximum tensile principal stress gives an opening-stress screening value for a worst-oriented crack. The approximation neglects the stress gradient through the crack and mixed-mode effects.
8. Report the percent difference as 100 × (FEM − hand)/hand. Report redesign sensitivity as load-direction deflection divided by 600 in·lbf. If the redesign deflection is near 1 in, check sensitivity to geometric nonlinearity. If a margin is low at the drive, tune the root fillet or widen the local head for more fillet clearance and rerun. If a margin is low on the drive itself, screen material properties and socket modeling. If only deflection is low, lengthen the handle and update the force to keep the torque at 600 in·lbf.

For the redesign, use the measured FEM stresses to calculate the allowed stresses before comparing candidates. Divide yield strength by 2 for the von Mises limit, divide the fully reversed fatigue strength by 1.5 for the alternating-stress limit, and divide KIC by 2 × 1.12 × √(π × 0.04 in) for the crack-opening stress limit. With the NIST screening inputs the yield and crack-opening limits are about 123 ksi and 126 ksi, respectively. If a mesh-dependent support peak governs a check, leave that result unresolved and explain what would change with a model of the socket contact.

## 5. Bring back these results for the page

- The baseline and redesign maximum principal stresses and their locations, von Mises peaks, and load-direction deflections. Include the refined mesh sizes and results, the reverse-load tensile peak or equivalent minimum-principal result, and the stresses used for the fracture and fatigue checks.
- Baseline stress and deformation screenshots, improved dimensioned CAD images, the improved FEM setup with load and clamp labels, and the improved stress and deformation screenshots.
- The Granta export or values, Fusion volume, and any geometry changes. Review the reflection and identify collaborators if applicable.

After the results are entered, the project page can be published through the existing GitHub Pages workflow. Verify the [expected project URL](https://cornell-mae-ug.github.io/fa25-portfolio-zoe-ng-ctrl/projects/torque-wrench/) opens before submitting it in Canvas.
