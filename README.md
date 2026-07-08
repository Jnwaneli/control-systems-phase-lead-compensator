# Classical Phase-Lead Compensator for an Analog Control System

This project documents the design, simulation, and hardware implementation of a classical phase-lead compensator for a third-order analog process. The process was built from op-amp and RC stages, modeled as a transfer function, analyzed in MATLAB and Simulink, and verified experimentally using a breadboard circuit and oscilloscope measurements.

The goal was to improve the transient response of a unity-feedback system while meeting these design requirements:

- Percent overshoot: **PO < 10%**
- 5% settling time: **Ts(5%) < 0.15 s**

## What to Look At

- `matlab/` - MATLAB scripts for uncompensated response, compensator design, ideal compensated response, and standard-resistor verification.
- `simulink/` - Simulink verification notes and model context.
- `docs/Control_Systems_Final_Project.pdf` - Full course project report.
- `assets/control_systems_figures/figure_08_compensated_step_response.png` - Final MATLAB compensated response.
- `assets/control_systems_figures/figure_14_simulink_standard_resistor_response.png` - Practical standard-resistor Simulink verification.
- `assets/control_systems_figures/figure_17_compensated_scope_response.png` - Experimental oscilloscope response after compensation.

## Project summary

The plant was modeled as:

```text
G(s) = 735350 / (s^3 + 197.1s^2 + 7353s)
```

The uncompensated system had a large oscillatory response, with approximately **59.86% overshoot** and **0.3134 s settling time**. A phase-lead compensator was then designed using root-locus methods:

```text
Gc(s) = 0.28(0.0379s + 1) / (0.03032s + 1)
```

After compensation, the MATLAB response improved to approximately **9.98% overshoot** and **0.1280 s settling time**, satisfying both project specifications.

## System model

The analog process consisted of an inverter, an integrator, and two RC low-pass stages with voltage followers.

**Figure 1. Analog process circuit.**  
The analog plant built from an inverter, integrator, RC networks, and voltage followers.

![Figure 1. Analog process circuit](assets/control_systems_figures/figure_01_analog_process_circuit.png)

The process was modeled stage-by-stage and simplified into the plant transfer function used for the rest of the analysis.

**Figure 2. Plant transfer function.**  
Stage-by-stage plant modeling and the final transfer function used for the control analysis.

![Figure 2. Plant transfer function](assets/control_systems_figures/figure_02_plant_transfer_function.png)

## Uncompensated response

The uncompensated unity-feedback system did not meet the design requirements. The response showed high overshoot and a longer settling time than the target.

**Figure 3. Uncompensated step response.**  
MATLAB response before compensation, showing high overshoot and oscillation.

![Figure 3. Uncompensated step response](assets/control_systems_figures/figure_03_uncompensated_step_response.png)

**Figure 4. Uncompensated stepinfo output.**  
Baseline transient metrics before compensation.

![Figure 4. Uncompensated stepinfo output](assets/control_systems_figures/figure_04_uncompensated_stepinfo.png)

**Figure 5. Uncompensated root locus.**  
Root-locus plot for the original unity-feedback plant.

![Figure 5. Uncompensated root locus](assets/control_systems_figures/figure_05_uncompensated_root_locus.png)

## Phase-lead compensator design

A phase-lead compensator was selected to add positive phase near the desired dominant pole location and improve damping. The selected parameters were:

```text
Tau = 0.0379 s
Tau_p = 0.03032 s
Kc = 0.28
```

**Figure 6. Phase-lead compensator design parameters.**  
Selected design targets, desired pole location, time constants, gain, and compensator transfer function.

![Figure 6. Phase-lead compensator design parameters](assets/control_systems_figures/figure_06_phase_lead_design_parameters.png)

The compensated root locus and step response showed that the designed controller met the transient-response targets.

**Figure 7. Compensated root locus.**  
Root-locus plot after adding the phase-lead compensator.

![Figure 7. Compensated root locus](assets/control_systems_figures/figure_07_compensated_root_locus.png)

**Figure 8. Compensated step response.**  
MATLAB response after compensation, showing improved damping and settling time.

![Figure 8. Compensated step response](assets/control_systems_figures/figure_08_compensated_step_response.png)

**Figure 9. Compensated stepinfo output.**  
Transient metrics after compensation.

![Figure 9. Compensated stepinfo output](assets/control_systems_figures/figure_09_compensated_stepinfo.png)

## Analog implementation

The ideal compensator was mapped into an op-amp phase-lead circuit using realistic resistor and capacitor values. The design used a lead network, voltage follower, inverting amplifier, and final inverter stage.

**Figure 10. Op-amp phase-lead compensator schematic.**  
Analog circuit structure used to implement the theoretical lead compensator.

![Figure 10. Op-amp phase-lead compensator schematic](assets/control_systems_figures/figure_10_op_amp_phase_lead_schematic.png)

The final selected standard component values were:

```text
R1 = 39 kOhm
R2 = 150 kOhm
R3 = 10 kOhm
R4 = 2.8 kOhm
C1 = 1 uF
```

**Figure 11. Component-value mapping.**  
Ideal values and selected standard resistor/capacitor values for the op-amp compensator.

![Figure 11. Component-value mapping](assets/control_systems_figures/figure_11_component_values.png)

## Simulink verification

The system was verified in Simulink before hardware testing. Separate models were created for the uncompensated plant, the ideal compensated system, and the compensated system using standard resistor values.

**Figure 12. Uncompensated Simulink model.**  
Simulink verification model for the original plant response.

![Figure 12. Uncompensated Simulink model](assets/control_systems_figures/figure_12_simulink_models_uncomp.png)

**Figure 13. Compensated Simulink model.**  
Simulink model of the compensated unity-feedback system.

![Figure 13. Compensated Simulink model](assets/control_systems_figures/figure_13_simulink_models_comp.png)

**Figure 14. Standard-resistor Simulink response.**  
Verification of the practical compensator after mapping to standard component values.

![Figure 14. Standard-resistor Simulink response](assets/control_systems_figures/figure_14_simulink_standard_resistor_response.png)

## Hardware testing

The circuit was built on a breadboard using op-amps, resistors, capacitors, and a dual power supply. A function generator provided a square-wave input, and the output response was observed on an oscilloscope.

**Figure 15. Breadboard hardware implementation.**  
Physical op-amp circuit built for experimental testing.

![Figure 15. Breadboard hardware implementation](assets/control_systems_figures/figure_15_breadboard.png)

The uncompensated response showed more oscillation and overshoot.

**Figure 16. Uncompensated oscilloscope response.**  
Experimental response before compensation.

![Figure 16. Uncompensated oscilloscope response](assets/control_systems_figures/figure_16_uncompensated_scope_response.png)

The compensated response showed improved damping and faster settling, matching the MATLAB/Simulink trend qualitatively.

**Figure 17. Compensated oscilloscope response.**  
Experimental response after compensation, showing improved damping.

![Figure 17. Compensated oscilloscope response](assets/control_systems_figures/figure_17_compensated_scope_response.png)

## Skills demonstrated

- Classical control design
- Root-locus analysis
- Transfer-function modeling
- MATLAB step-response and `stepinfo()` analysis
- Simulink verification
- Analog op-amp circuit implementation
- Practical component-value selection
- Breadboard testing and oscilloscope measurement
- Technical documentation for a portfolio project

## Repository structure

```text
control-systems-phase-lead-compensator/
├── README.md
├── FIGURE_INVENTORY.md
├── docs/
│   └── Control_Systems_Final_Project.pdf
├── matlab/
│   ├── 01_uncompensated_response.m
│   ├── 02_lead_compensator_design.m
│   ├── 03_compensated_response_ideal.m
│   └── 04_standard_resistor_compensator.m
├── simulink/
│   └── README.md
└── assets/
    └── control_systems_figures/
        └── figure_01...figure_17 PNG files
```

## Notes

This was a course final project for Control Systems. The work demonstrates the full path from mathematical modeling to simulation and hardware verification, rather than only presenting the final circuit result.
