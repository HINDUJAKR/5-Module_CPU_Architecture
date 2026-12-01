
# 5-Module CPU Architecture

![Verilog HDL](https://img.shields.io/badge/Verilog_HDL-C8E6C9?style=flat)
![RTL Design](https://img.shields.io/badge/RTL_Design-C8E6C9?style=flat)
![CPU Architecture](https://img.shields.io/badge/CPU_Architecture-C8E6C9?style=flat)
![Functional Verification](https://img.shields.io/badge/Functional_Verification-C8E6C9?style=flat)
![FPGA](https://img.shields.io/badge/FPGA-C8E6C9?style=flat)
![Vivado](https://img.shields.io/badge/Xilinx_Vivado-C8E6C9?style=flat)

## Project Overview

Design and implementation of a five-module Central Processing
Unit (CPU) using Verilog HDL, integrating instruction fetching,
instruction decoding, arithmetic and logical operations,
and data storage.

This project was developed during my VLSI summer internship
at the National Institute of Technology, Tiruchirappalli.

## Design Specifications

| Parameter | Specification |
|---|---|
| Design Language | Verilog HDL |
| Architecture | Five-module CPU |
| Number of Opcodes | 16 |
| Instruction Set | 16 unique instructions |
| Program Counter Width | 4 bits |
| Instruction Address Range | 0000 to 1111 |
| EDA Tool | Xilinx Vivado |
| Verification Method | Verilog Testbench |

## CPU Architecture

```mermaid
flowchart TD
    PC[Program Counter] --> IM[Instruction Memory]
    IM --> CU[Control Unit]
    CU --> ALU[Arithmetic Logic Unit]
    CU --> DM[Data Memory]
    DM --> ALU
    ALU --> DM
```

*Conceptual representation of the CPU architecture.*

## Functional Modules

| Module | Function |
|---|---|
| Program Counter (PC) | Generates sequential instruction addresses |
| Instruction Memory (IM) | Stores instructions for execution |
| Control Unit (CU) | Decodes instructions and generates control signals |
| Arithmetic Logic Unit (ALU) | Executes arithmetic and logical operations |
| Data Memory (DM) | Stores operands and intermediate results |

## Working Principle

1. The program counter generates instruction addresses.
2. Instructions are fetched from instruction memory.
3. The control unit decodes the corresponding opcode.
4. Required operands are accessed from data memory.
5. The ALU performs the selected operation.
6. Results are processed according to the instruction.

## Repository Structure

| File | Description |
|---|---|
| [CPU.v](CPU.v) | Verilog RTL implementation of the CPU |
| [tb_CPU.v](tb_CPU.v) | CPU functional simulation testbench |
| [simulation_results.docx](simulation_results.docx) | Documented simulation results |
| README.md | Project documentation |

## Design and Verification Workflow

```mermaid
flowchart TD
    A[CPU Architecture Design] --> B[Verilog RTL Implementation]
    B --> C[Module Integration]
    C --> D[Testbench Development]
    D --> E[Behavioural Simulation]
    E --> F[Waveform Analysis]
    F --> G[Functional Validation]
```

## Functional Verification

The CPU is evaluated using a Verilog testbench to
observe instruction execution and integrated module
functionality.

The verification scope includes:

- Program counter operation
- Instruction fetching
- Opcode decoding
- Arithmetic and logical operations
- Data memory interaction
- Integrated CPU functionality
- Simulation waveform analysis

## Simulation Procedure

1. Open Xilinx Vivado.
2. Create a new RTL project.
3. Add CPU.v as the design source.
4. Add tb_CPU.v as the simulation source.
5. Run behavioural simulation.
6. Observe and analyze the simulation waveforms.

## Simulation Results

The simulation results and waveform documentation
are available in the following file:

[View Simulation Results](simulation_results.docx)

## Tools and Technologies

- Verilog HDL
- Xilinx Vivado
- Vivado Simulator
- Digital Logic Design
- RTL Design
- Computer Architecture
- Functional Verification

## Technical Skills Demonstrated

- Processor architecture design
- Verilog RTL coding
- Digital module integration
- Instruction decoding
- Memory organization
- Testbench development
- Functional simulation
- Waveform analysis and debugging

## Future Enhancements

- Expanded instruction set
- Automated self-checking testbench
- Randomized instruction generation
- Instruction-level functional coverage
- SystemVerilog-based verification
- UVM-based verification environment
- Timing, area and power analysis

## Project Context

**VLSI Summer Internship**

National Institute of Technology, Tiruchirappalli

May - June 2026

## Author

**Hinduja KR**

Electronics and Communication Engineering

[LinkedIn](https://www.linkedin.com/in/hinduja-kr/) |
[Portfolio](https://hindujakr.netlify.app/)
