# FPGA-Based FIR Digital Filter Design (VLSI)

This repository contains the design, hardware generation, synthesis, and verification of a digital Finite Impulse Response (FIR) lowpass filter targeting an AMD Xilinx Kintex-7 FPGA using a Model-Based Design (MBD) workflow.

## Project Overview
The objective of this project is to process a mixed-frequency signal containing a 500 Hz passband signal and a 5000 Hz stopband noise, utilizing an FIR lowpass filter designed via MATLAB and Simulink. The theoretical design is automatically translated into synthesizable hardware and verified through hardware co-simulation.

*   **Sampling Frequency (Fs):** 20,000 Hz[cite: 17]
*   **Cutoff Frequency (Fc):** 2,000 Hz[cite: 17]
*   **Filter Order:** 15[cite: 17]
*   **Windowing Method:** Kaiser Window[cite: 17]
*   **Target Hardware:** AMD Xilinx Kintex-7 FPGA[cite: 17]

---

## Repository Structure & File Descriptions

*   **`FPGA-FIR-Digital-Filter-Vivado_ceylinkaplan.pdf`**: Comprehensive technical project report detailing the theoretical framework, step-by-step implementation, simulation results, and troubleshooting logs.
*   **`FIR_Model.slx`**: The primary Simulink model implementing the system-level simulation with Sine Wave sources, Add block, FIR Subsystem, Scope, and Spectrum Analyzers.
*   **`gm_FIR_Model.slx`**: The automatically generated HDL co-simulation model used to route test signals between Simulink and the Vivado hardware simulator.
*   **`project1vlsi_ceylinkaplan.m`**: MATLAB script used for mathematical modeling, calculating filter coefficients, and generating analytical VTC/filter response plots.
*   **`vlsiproject1filter_ceylinkaplan.fda`**: MATLAB Filter Design and Analysis Tool (filterDesigner) session file containing the specific filter specifications.
*   **`project1vlsi_ceylinkaplansimulink.slx`**: Secondary Simulink workspace model utilized during system verification phases.
*   **`hdlsrc/FIR_Model/`**: Contains the automatically generated synthesizable hardware source files (`.sv` SystemVerilog files including main filter blocks and Native Floating Point arithmetic components like `nfp_add_double.sv` and `nfp_mul_double.sv`).

---

## Workflow & Methodology

1.  **Mathematical Design:** Filter coefficients ($b$) were generated using MATLAB's `filterDesigner` tool applying a Kaiser window[cite: 17].
2.  **System Simulation:** Model performance and noise attenuation were validated in Simulink using Spectrum Analyzers[cite: 17].
3.  **HDL Generation:** HDL Coder with *Native Floating Point* (NFP) configuration automatically translated the 64-bit double-precision calculations into synthesizable SystemVerilog code[cite: 17].
4.  **Hardware Synthesis:** The generated HDL files were imported and synthesized in AMD Xilinx Vivado for the Kintex-7 FPGA architecture[cite: 17].
5.  **Hardware Co-simulation:** The physical logic gates were verified by linking Simulink directly with the Vivado simulation engine, confirming successful attenuation of the 5000 Hz noise below -40 dBm[cite: 17].
