# 4-Bit Synchronous Counter – RTL to GDSII

**Mini Project 03**

Design and Physical Implementation of a 4-Bit Synchronous Counter Using Verilog and LibreLane.

## 1. Project Overview

This project demonstrates the design, functional verification, and physical implementation of a 4-bit synchronous up-counter using Verilog HDL.

The design follows an RTL-to-GDSII flow using LibreLane and the SkyWater SKY130A Process Design Kit (PDK).

The implementation includes RTL development, simulation, logic synthesis, floorplanning, placement, clock tree synthesis, routing, physical verification, and final GDSII generation.

## 2. Objectives

- Design a 4-bit synchronous up-counter using Verilog.
- Implement synchronous reset and enable functionality.
- Verify the design through functional simulation.
- Perform logic synthesis and physical implementation.
- Generate the final GDSII layout.
- Perform DRC, LVS, and antenna verification.
- Analyze timing and power reports.

## 3. Design Specifications

| Parameter | Specification |
|---|---|
| Design | 4-bit synchronous up-counter |
| RTL language | Verilog HDL |
| Clock | Positive-edge triggered |
| Reset | Synchronous, active-high |
| Enable | Active-high |
| Counter range | 0–15 |
| Overflow | Wraps to 0 |
| PDK | SKY130A |
| Standard-cell library | sky130_fd_sc_hd |
| Clock period | 10 ns |

## 4. RTL Design

File: `rtl/counter_4bit.v`

```verilog
module counter_4bit (
    input wire clk,
    input wire rst,
    input wire en,
    output reg [3:0] count
);

always @(posedge clk) begin
    if (rst)
        count <= 4'b0000;
    else if (en)
        count <= count + 1'b1;
end

endmodule
```

The counter increments on each positive clock edge when enable is high. The synchronous reset takes priority over enable. When enable is low, the previous count is retained.

## 5. Functional Verification

Functional verification was performed using Icarus Verilog.

The testbench checks:

- Synchronous reset.
- Incrementing from 0 to 15.
- Overflow and wraparound.
- Count retention when enable is low.
- Reset priority over enable.

GTKWave was used to inspect the generated VCD waveform.

### Simulation Waveform

![Counter Simulation Waveform](images/counter_waveform.png)

## 6. RTL-to-GDSII Flow

LibreLane was used to implement the design using the SKY130A PDK.

Major implementation stages:

1. RTL preparation
2. Logic synthesis
3. Floorplanning
4. Power distribution network generation
5. Global placement
6. Detailed placement
7. Clock tree synthesis
8. Global routing
9. Detailed routing
10. Parasitic extraction
11. Static timing analysis
12. Physical verification
13. GDSII generation

### Configuration

File: `config/config.json`

```json
{
    "DESIGN_NAME": "counter_4bit",
    "VERILOG_FILES": "dir::rtl/counter_4bit.v",
    "CLOCK_PORT": "clk",
    "CLOCK_PERIOD": 10
}
```

### Implementation Command

```bash
librelane --dockerized --design-dir . -p sky130A -s sky130_fd_sc_hd -f classic \
-c FP_CORE_UTIL=30 \
-c PDN_VOFFSET=4.08 \
-c PDN_HOFFSET=4.16 \
-c PDN_VPITCH=38.4 \
-c PDN_HPITCH=38.295 \
config/config.json
```

The implementation completed successfully with all 80 flow steps completed.

## 7. Physical Design Outputs

The final physical-design files were generated successfully.

| File | Description |
|---|---|
| `counter_4bit.gds` | Final GDSII layout |
| `counter_4bit.lef` | Physical library information |
| `counter_4bit.def` | Physical design description |

## 8. Physical Verification

The generated layout was subjected to physical verification.

| Verification | Result |
|---|---|
| Magic DRC errors | 0 |
| KLayout DRC errors | 0 |
| LVS device differences | 0 |
| LVS net differences | 0 |
| LVS errors | 0 |
| Antenna violating nets/pins | 0 |
| Power-grid violations | 0 |

**Overall:** DRC, LVS, and antenna verification passed.

## 9. Physical Implementation Metrics

| Parameter | Result |
|---|---:|
| Total instance area | 510.49 µm² |
| Standard-cell area | 362.848 µm² |
| Die area | 1595.76 µm² |
| Die width | 34.945 µm |
| Die height | 45.665 µm |
| Core width | 23.46 µm |
| Core height | 21.76 µm |
| Final instance utilization | 71.08% |
| Total instances | 80 |
| Detailed routing wirelength | Approximately 418 µm |
| Routed vias | 158 |

Note: The configured floorplan utilization was 30%. The final reported instance utilization is a separate post-implementation metric.

## 10. Static Timing Analysis

Post-route Static Timing Analysis was performed across the analyzed timing corners.

| Parameter | Result |
|---|---:|
| Worst setup slack | +5.6004 ns |
| Worst hold slack | +0.1136 ns |
| Setup TNS | 0.0000 ns |
| Hold TNS | 0.0000 ns |
| Setup violations | 0 |
| Hold violations | 0 |
| Maximum capacitance violations | 0 |
| Maximum slew violations | 0 |

All reported setup and hold checks passed under the analyzed constraints.

## 11. Power Analysis

Power values are taken from the post-route power report at the nominal typical corner (`nom_tt_025C_1v80`).

| Component | Estimated Power |
|---|---:|
| Sequential power | 17.553 µW |
| Combinational power | 7.265 µW |
| Clock power | 60.673 µW |
| Internal power | 71.484 µW |
| Switching power | 14.007 µW |
| Leakage power | 0.000253 µW |
| **Total power** | **85.492 µW** |

These are EDA-based estimates, not measurements from fabricated silicon.

## 12. Tools and Technologies

- Verilog HDL
- Icarus Verilog
- GTKWave
- Yosys
- LibreLane
- SKY130A PDK
- KLayout
- Docker
- Ubuntu Linux

## 13. Conclusion

The project successfully demonstrated the RTL design and physical implementation of a 4-bit synchronous up-counter.

Functional simulation verified the counter operation, including reset, enable, counting, and overflow behavior.

The design was implemented using LibreLane and the SKY130A standard-cell library. The final GDSII layout was generated, and the physical verification flow reported successful DRC, LVS, and antenna checks.

Post-route timing analysis showed no setup or hold violations under the analyzed constraints.

This project provided practical experience with the complete digital ASIC design flow, from RTL development to physical layout generation and verification.

## 14. Future Scope

- Extend the counter to 8-bit and 16-bit architectures.
- Implement configurable counting modes.
- Explore alternative counter architectures.
- Compare area, timing, and power for different RTL implementations.
- Investigate further power and area optimization techniques.

## 15. Repository Structure

```text
RTL_to_GDSII_4Bit_Counter/
│
├── rtl/
│   └── counter_4bit.v
│
├── testbench/
│   └── counter_4bit_tb.v
│
├── simulation/
│   └── counter_4bit.vcd
│
├── config/
│   └── config.json
│
├── images/
│   └── counter_waveform.png
│
├── results/
│   ├── counter_4bit.gds
│   ├── counter_4bit.lef
│   ├── counter_4bit.def
│   └── verification_reports/
│       ├── manufacturability.rpt
│       ├── postroute_timing_summary.rpt
│       ├── nominal_power.rpt
│       └── antenna_summary.rpt
│
├── .gitignore
└── README.md
```

## 16. References

- [LibreLane](https://github.com/librelane/librelane)
- [SkyWater SKY130 PDK](https://github.com/google/skywater-pdk)
- [KLayout](https://www.klayout.de/)
- [Yosys](https://github.com/YosysHQ/yosys)
