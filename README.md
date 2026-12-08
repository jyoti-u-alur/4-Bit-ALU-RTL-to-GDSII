# Semi-Custom 4-Bit ALU Design (RTL-to-GDSII)

## Overview
Design, functional verification, logic synthesis, and physical layout implementation of a **4-bit Arithmetic Logic Unit (ALU)** in **90nm CMOS technology** using the **Cadence EDA** flow.

## Supported Operations
The 4-bit ALU executes 8 operations controlled by a 3-bit `op` selector and generates `result[3:0]`, `carry_out`, and `zero` flags:
* `000` : Addition (`A + B`)
* `001` : Subtraction (`A - B`)
* `010` : Bitwise AND (`A & B`)
* `011` : Bitwise OR (`A | B`)
* `100` : Bitwise XOR (`A ^ B`)
* `101` : Bitwise NOR (`~(A | B)`)
* `110` : Logical Left Shift (`A << 1`)
* `111` : Logical Right Shift (`A >> 1`)

## EDA Tools & ASIC Flow
* **RTL Design & Simulation:** Verilog HDL, Cadence SimVision (`alu.v`, `tb_alu.v`)
* **Logic Synthesis:** Cadence Genus (90nm technology library, 71 synthesized cells)
* **Physical Design & Sign-Off:** Cadence Innovus (Floorplanning, Placement, Routing, and GDSII generation with **0 DRC violations**)

## Synthesis & Sign-Off Summary (90nm Library)
* **Total Cell Count:** 71 standard cells
* **Total Cell Area:** 314.87 µm²
* **Total Power Dissipation:** 23.92 µW (Leakage: 1.20 µW | Dynamic: 22.72 µW)
* **DRC Verification:** 0 Violations

## Simulation, Synthesis & Physical Design Results

### Functional Simulation (Cadence SimVision)
![Simulation Waveform](waveform.png)

### Logic Synthesis Schematic (Cadence Genus)
![Synthesis Schematic](synthesis.png)

### Physical Design Layout, GDSII & DRC Sign-Off (Cadence Innovus)
![Physical Design Layout](layout.png)
![GDSII Layout File](gds_file.png)
![DRC Verification](drc_check.png)
