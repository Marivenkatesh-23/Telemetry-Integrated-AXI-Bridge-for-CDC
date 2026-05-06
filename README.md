# RTL to GDSII: Telemetry Integrated AXI Bridge for CDC

**Author:** Mari Venkatesh M 

## Project Overview
This project implements a complete RTL to GDSII physical design flow for a Telemetry Integrated Advanced eXtensible Interface (AXI) Bridge. The design is specifically architected for robust Clock Domain Crossing (CDC) using Asynchronous FIFOs across all five AXI channels. It also features a custom Performance Monitoring Unit (PMU) for real-time telemetry.

## System Architecture
The design facilitates reliable data transfer between an AXI Master and an AXI Slave operating in different clock domains. 
*   **Channels:** Write Address, Write Data, Write Response, Read Address, Read Data.
*   **Core Modules:** `fifo_top.v`, `axi4_cdc_bridge.v`, `axi_pmu.v`.

![Design Architecture](design_Archieture.png)

## EDA Tools & Technology Node
*   **Technology Node:** 90nm Logic Gates
*   **Simulation:** Cadence Xcelium (SimVision)
*   **Logic Synthesis:** Cadence Genus
*   **Physical Design (PnR):** Cadence Innovus

---

## 1. RTL Simulation (Cadence Xcelium)
Functional verification was performed to validate the asynchronous FIFO behavior and PMU tracking. 
*   **Performance Metrics:** The PMU recorded a throughput of 19 packets with a stall count of 10 cycles.

**SimVision Waveforms:**
![Simulation Results](sim1.png)

---

## 2. Logic Synthesis (Cadence Genus)
The Verilog RTL was translated into a gate-level netlist optimized for the 90nm standard cell library. 
*   **Instance Count:** 2,009 logic cells.
*   **Power Efficiency:** Highly optimized, consuming approximately ~1.03 milliwatts of total power.

**Synthesized Gate-Level Schematic:**
![Synthesis Schematic 1](syn1.png)
![Synthesis Schematic 2](syn2.png)

**Synthesis Reports:**
*   ![Area Report](area_report.png)
*   ![Power Report](power_report.png)

---

## 3. Physical Design & Implementation (Cadence Innovus)

### Floorplanning & Placement
A robust power grid (metal rings and stripes) was defined to ensure stable voltage distribution. Over 2,000 logic cells were placed, minimizing physical distance between connected instances for maximum speed.

**Physical Layout:**
![Layout](layout.png)

### Clock Tree Synthesis (CTS) & Routing
*   **CPPR Applied:** Clock Reconvergence Pessimism Removal was applied to eliminate artificial skew on shared clock networks.
*   **Dynamic Power Verification:** Integrated Clock Gating (ICG) timing was validated for glitch-free sleep signal propagation.
*   **Routing:** Achieved 0.00% routing congestion (Overflow) with zero short circuits.

**Clock Tree Debugger:**
![CTS View](CTS.png)

### Timing Signoff
The wire lengths and paths were mathematically optimized to meet all setup and hold constraints.
*   **Setup Slack (WNS):** +17.156 ns
*   **Violating Paths:** 0

**Timing Report Summary:**
![Timing Setup](timing.png)
![Timing Report Details](timing_report.png)

---

## 4. 3D View and GDSII Tape-Out
The final layout was successfully translated into the GDSII stream format, ready for fabrication.

**3D Silicon Routing View:**
![3D Layout](3d_view.png)

**GDSII Stream & Mapping:**
![GDS Data](GDS.png)

---

## Repository Contents

### RTL & Verification (Verilog)
*   `axi4_cdc_bridge.v` - Top-level AXI Clock Domain Crossing Bridge.
*   `axi_pmu.v` - Performance Monitoring Unit for real-time telemetry.
*   `tb_axi4_cdc_bridge.v` - Testbench for functional verification.

### Asynchronous FIFO Architecture
*   `fifo_top.v` - Top-level wrapper for the Asynchronous FIFO.
*   `fifomem.v` - Dual-port memory array.
*   `rptr_empty.v` - Read pointer logic and empty flag generation.
*   `wptr_full.v` - Write pointer logic and full flag generation.
*   `sync_r2w.v` - 2-stage synchronizer (Read pointer to Write clock domain).
*   `sync_w2r.v` - 2-stage synchronizer (Write pointer to Read clock domain).

### Physical Design Views & Reports
*   `*.png` - High-resolution images of the floorplan, CTS, 3D routing, and GDSII mapping.
*   `*_report.png` - Cadence Genus synthesis reports (Area, Power, Timing).