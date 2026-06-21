# Project Writeup: Classical Phase-Lead Compensator

## Overview

This project focused on designing a classical phase-lead compensator for a third-order analog process implemented with op-amps and RC networks. The objective was to improve the closed-loop transient response so that the unity-feedback system met the project specifications of less than 10% overshoot and less than 0.15 s settling time using a 5% settling-time threshold.

The project connected several parts of control systems work: deriving a plant model from circuit stages, analyzing the uncompensated system in MATLAB, designing a compensator using root-locus methods, verifying the design in Simulink, and then implementing the compensator with real op-amp circuitry.

## Technical process

The plant was modeled as:

```text
G(s) = 735350 / (s^3 + 197.1s^2 + 7353s)
```

The uncompensated closed-loop system had a high-overshoot response, so a phase-lead compensator was selected:

```text
Gc(s) = 0.28(0.0379s + 1) / (0.03032s + 1)
```

This compensated design reduced the MATLAB overshoot from about 59.86% to about 9.98%, and reduced the 5% settling time from about 0.3134 s to about 0.1280 s.

## Practical implementation

The ideal compensator was converted into an analog circuit using standard values:

```text
R1 = 39 kOhm
R2 = 150 kOhm
R3 = 10 kOhm
R4 = 2.8 kOhm
C1 = 1 uF
```

This step was important because the practical component values could not exactly match the theoretical values. The design was checked again in Simulink using the standard-value compensator, then built on a breadboard and tested using an oscilloscope.

## What I learned

The main lesson from this project was that control design is not finished when the transfer function works in MATLAB. The design still has to survive practical implementation choices, including standard resistor values, op-amp behavior, breadboard wiring, power supply limits, and measurement noise. This made the connection between theory, simulation, and hardware much more concrete.
