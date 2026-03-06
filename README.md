# RISC-V 5-Stage Pipelined 

A complete implementation of a **32-bit RISC-V 5-stage pipelined processor** written in **SystemVerilog**, including hazard detection, forwarding, and pipeline registers.

---

## Architecture

The processor follows the standard **5-stage pipeline architecture**:

1. IF – Instruction Fetch  
2. ID – Instruction Decode / Register Fetch  
3. EX – Execute / ALU  
4. MEM – Data Memory Access  
5. WB – Write Back  

Pipeline registers are implemented between each stage:

```
IF/ID → ID/EX → EX/MEM → MEM/WB
```

---

## Implemented Features

✔ 32-bit RISC-V datapath  
✔ 5-stage pipelined architecture  
✔ Hazard detection unit  
✔ Data forwarding unit  
✔ Branch decision logic  
✔ Separate instruction and data memory  
✔ SystemVerilog RTL design  
✔ ModelSim simulation support

---

## Supported Instructions

Current implementation supports a subset of the **RV32I instruction set**:

| Type | Instructions |
|-----|-------------|
| R-Type | ADD, SUB, AND, OR, SLT |
| I-Type | ADDI |
| Load | LW |
| Store | SW |
| Branch | BEQ, BNE, BLT, BGE |
| Jump | JAL |

---

## Project Structure

```
riscv-pipelined-cpu
│
├── rtl
│   ├── top.sv
│   ├── Control_Unit.sv
│   ├── maindec.sv
│   ├── aludec.sv
│   ├── alu.sv
│   ├── regfile.sv
│   ├── extend.sv
│   ├── mux2.sv
│   ├── mux3.sv
│   ├── flopr.sv
│   ├── adder.sv
│
│   ├── pipeline
│   │   ├── reg_d.sv
│   │   ├── reg_e.sv
│   │   ├── reg_m.sv
│   │   └── reg_w.sv
│
│   ├── memory
│   │   ├── imem.sv
│   │   └── dmem.sv
│
│   └── hazard
│       ├── Hazard_Unit.sv
│       └── branch_unit.sv
│
├── testbench
│   └── tb_oel.sv
│
├── programs
│   └── sample_program.hex
│
├── docs
│   ├── pipeline_architecture.png
│   └── pipeline_timing_diagram.png
│
├── simulation
│   └── waveforms
│
└── README.md
```

---

## Simulation

The processor can be simulated using **ModelSim**.

### Compile

```
vlog rtl/*.sv rtl/*/*.sv testbench/*.sv
```

### Run Simulation

```
vsim work.tb
run 500
```

### Add waveform signals

```
add wave sim:/tb/clk
add wave sim:/tb/reset
add wave sim:/tb/dut/PCF
add wave sim:/tb/dut/InstrF
add wave sim:/tb/dut/ALUResultE
add wave sim:/tb/dut/ALUResultM
```

---

## Pipeline Hazard Handling

Two techniques are used to maintain correct pipeline execution:

### Data Hazards
Handled using **forwarding logic**.

Forwarding paths:
```
EX → EX
MEM → EX
WB → EX
```

### Load-Use Hazard
Handled by **pipeline stalling**.

### Control Hazards
Handled by **pipeline flushing** when a branch is taken.

---

## Example Waveform

Simulation waveform demonstrates the correct flow of instructions through the pipeline stages and proper hazard handling.

Example signals:

- PCF / PCD / PCE
- InstrF / InstrD
- ALUResultE
- ForwardAE / ForwardBE
- StallF / FlushE

---

## Tools Used

- SystemVerilog
- ModelSim / QuestaSim
- Git & GitHub

---

## Educational Purpose

This project was developed as part of a **Embedded Electronics course** to understand the implementation of pipelined processors and hazard handling mechanisms.

---

## Author

**Hamza Ayub**  
Electronic Engineering Student

---