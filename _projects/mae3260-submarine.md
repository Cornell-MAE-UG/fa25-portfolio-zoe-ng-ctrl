---
layout: project
title: "Super Sub Bros: Two Thrusters, One Mission"
technologies: MATLAB
---

For our MAE 3260 final project, Jenny Wu and I modeled the motion of a dual-thruster underwater robot developed through Cornell Cup Robotics. We used force and moment balances to derive transfer functions for forward motion and turning. The sum of the two thruster forces drives forward motion, and the difference between them produces a turning moment.

## Simulating a 90° turn

We compared an open-loop thrust pulse, proportional (P) heading control, and proportional–derivative (PD) heading control in MATLAB. The open-loop pulse settled in 18.4 seconds with zero overshoot in the nominal model. P control had the shortest rise time but overshot the target by 63.08% and took 32.5 seconds to settle. Adding yaw-rate feedback in the PD controller reduced overshoot to 4.60% and brought settling time down to 7.46 seconds. These results describe the simulation. The physical robot's available thrust still needs to be verified.

## My contributions

Co-derived the force and moment balances and transfer functions. Drew the P and PD feedback block diagrams, explained how each controller commands differential thrust, and interpreted how yaw-rate feedback affected overshoot, settling time, and thrust reversals. Jenny co-derived the model, ran the MATLAB simulations, and produced the response plots and performance metrics.
