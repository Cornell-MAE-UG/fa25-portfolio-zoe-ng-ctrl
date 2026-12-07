---
layout: project
title: "Super Sub Bros: Two Thrusters, One Mission"
description: System Dynamics final groupwork, analysis of submersible
technologies: MATLAB
image: /assets/images/xplorer.png
---

For our MAE 3260 System Dynamics final group work, we studied how a dual-thruster underwater robot developed through Cornell Cup Robotics could make a controlled 90° turn. We modeled the robot's motion and used MATLAB to compare a timed thrust command with two feedback controllers.

## Modeling forward motion and turning

We assumed fixed depth, symmetric thrusters, and independent forward motion (surge) and rotation about the vertical axis (yaw). The sum of the thruster forces drives surge. Their difference, multiplied by the thruster moment arm, produces a yaw moment. We approximated drag as linear around a reference forward speed and yaw rate to derive transfer functions from the force and moment balances.

A sustained thrust difference makes yaw rate approach a constant while heading keeps changing. To establish an open-loop baseline, we applied differential thrust for a fixed time and let the robot coast toward 90° in the model.

## Designing the heading controllers

Proportional (P) control commands differential thrust from the heading error. Proportional–derivative (PD) control also subtracts a term proportional to yaw rate, which adds damping and slows the turn as the robot approaches the target.

![Photo of prototype]({{ "/assets/images/mae3260-pd-block-diagram.png" | relative_url }}){: .block-image-l style="width: 550px"}

## Simulating a 90° turn

![Photo of prototype]({{ "/assets/images/mae3260-heading-response.png" | relative_url }}){: .block-image-l style="width: 550px"}

MATLAB comparison of the three heading responses. 


| Control method | Rise time (s) | Settling time (s) | Overshoot |
| --- | ---: | ---: | ---: |
| Open-loop pulse | 9.76 | 18.4 | 0% |
| P | 1.43 | 32.5 | 63.08% |
| PD | 2.65 | 7.46 | 4.60% |

P reached the target fastest but oscillated and took the longest to stay within 1.8° of it. PD settled fastest and reversed differential thrust fewer times than P. These results are from the nominal simulation. Testing on the robot would verify available differential thrust and measure how closely the actual turn follows the model.

## My contributions

Co-derived the force and moment balances and transfer functions. Drew the P and PD feedback block diagrams, explained how each controller commands differential thrust, and interpreted how yaw-rate feedback affected overshoot, settling time, and thrust reversals. Jenny co-derived the model, ran the MATLAB simulations, and produced the response plots and performance metrics.

## Final report

[Open the full report (PDF)]({{ '/assets/mae3260-submarine-report.pdf' | relative_url }})

<iframe
  src="{{ '/assets/mae3260-submarine-report.pdf' | relative_url }}"
  title="Super Sub Bros final report PDF"
  width="100%"
  height="700"
  style="display: block; border: 0;"
  loading="lazy">
</iframe>
