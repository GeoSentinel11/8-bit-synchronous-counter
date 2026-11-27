# 8-Bit Synchronous Up Counter

## Project Overview
Designed and verified an 8-bit synchronous up counter using Verilog HDL.

The counter increments its value on every rising edge of the clock and supports an active-high synchronous reset.

## Design Specifications
- Design: 8-bit Up Counter
- HDL: Verilog
- Clock: Positive-edge triggered
- Reset: Synchronous, active-high
- Counter range: 0 to 255
- Overflow: Wraps around from 255 to 0

## Project Structure

```text
counter_8bit/
├── rtl/
│   └── counter.v
├── testbench/
│   └── tb_counter.v
├── simulation/
│   └── counter_sim
├── waveforms/
│   └── counter.vcd
└── README.md
```

## Verification

Developed a self-checking Verilog testbench to verify:

1. Initial reset operation
2. Normal counting operation
3. Counter overflow (255 → 0)
4. Reset during operation
5. Counter operation after reset release

**Verification result:** 263 checks passed, 0 failures.

## Tools Used
- Icarus Verilog — RTL compilation and simulation
- GTKWave — Waveform analysis
- Ubuntu on WSL2 — Development environment

## How to Run

Compile the RTL and testbench:

```bash
iverilog -o counter_sim rtl/counter.v testbench/tb_counter.v
```

Run the simulation:

```bash
vvp counter_sim
```

Open the waveform:

```bash
gtkwave counter.vcd
```

## Key Learning Outcomes
- Verilog RTL design
- Synchronous sequential logic
- Clock and reset implementation
- Self-checking testbench development
- Functional verification
- Counter overflow analysis
- Simulation waveform debugging

## Project Status
Completed — RTL design and functional simulation verified.

## Simulation Waveforms

### Normal Counting Operation
The counter increments on every rising edge of the clock.

![Normal Counting Operation](waveforms/counter_normal_operation.png)

### Counter Overflow
The 8-bit counter wraps around from 255 (`FF`) to 0 (`00`).

![Counter Overflow](waveforms/counter_overflow.png)
