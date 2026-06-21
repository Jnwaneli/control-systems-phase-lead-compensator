# Figure inventory

- **Figure 1. Analog process circuit** — `figure_01_analog_process_circuit.png` — The analog plant built from an inverter, integrator, RC networks, and voltage followers.
- **Figure 2. Plant transfer function** — `figure_02_plant_transfer_function.png` — Stage-by-stage plant modeling and the final transfer function used for the control analysis.
- **Figure 3. Uncompensated step response** — `figure_03_uncompensated_step_response.png` — MATLAB response before compensation, showing high overshoot and oscillation.
- **Figure 4. Uncompensated stepinfo output** — `figure_04_uncompensated_stepinfo.png` — Baseline transient metrics before compensation.
- **Figure 5. Uncompensated root locus** — `figure_05_uncompensated_root_locus.png` — Root-locus plot for the original unity-feedback plant.
- **Figure 6. Phase-lead compensator design parameters** — `figure_06_phase_lead_design_parameters.png` — Selected design targets, desired pole location, time constants, gain, and compensator transfer function.
- **Figure 7. Compensated root locus** — `figure_07_compensated_root_locus.png` — Root-locus plot after adding the phase-lead compensator.
- **Figure 8. Compensated step response** — `figure_08_compensated_step_response.png` — MATLAB response after compensation, showing improved damping and settling time.
- **Figure 9. Compensated stepinfo output** — `figure_09_compensated_stepinfo.png` — Transient metrics after compensation.
- **Figure 10. Op-amp phase-lead compensator schematic** — `figure_10_op_amp_phase_lead_schematic.png` — Analog circuit structure used to implement the theoretical lead compensator.
- **Figure 11. Component-value mapping** — `figure_11_component_values.png` — Ideal values and selected standard resistor/capacitor values for the op-amp compensator.
- **Figure 12. Uncompensated Simulink model** — `figure_12_simulink_models_uncomp.png` — Simulink verification model for the original plant response.
- **Figure 13. Compensated Simulink model** — `figure_13_simulink_models_comp.png` — Simulink model of the compensated unity-feedback system.
- **Figure 14. Standard-resistor Simulink response** — `figure_14_simulink_standard_resistor_response.png` — Verification of the practical compensator after mapping to standard component values.
- **Figure 15. Breadboard hardware implementation** — `figure_15_breadboard.png` — Physical op-amp circuit built for experimental testing.
- **Figure 16. Uncompensated oscilloscope response** — `figure_16_uncompensated_scope_response.png` — Experimental response before compensation.
- **Figure 17. Compensated oscilloscope response** — `figure_17_compensated_scope_response.png` — Experimental response after compensation, showing improved damping.
