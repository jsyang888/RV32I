# RV32I Processor

We're building a five-stage RV32I processor in SystemVerilog for the Digilent Basys 3 FPGA. We're starting with a single-cycle core so we can verify instruction behavior before introducing pipeline hazards.

## Progress

The first drafts of seven [RTL modules](rtl/) are in place:

- An 11-operation ALU and a separate branch comparator
- A 32-register file with two read ports and a hardwired zero register
- Separate 4 KiB instruction and data memories
- Load and store formatters for byte, halfword, and word accesses

We're still working toward an integrated core. The next step is to add the immediate generator, control unit, and PC logic, then connect the modules and verify them with self-checking testbenches.

## Single-cycle datapath

The branch comparator checks the register values while the ALU calculates the target address. The writeback MUX selects the ALU result, formatted load data, or PC + 4.

![Proposed single-cycle RV32I datapath with separate instruction and data memories](docs/datapath.png)

## Pipeline goals

- Split the core into fetch, decode, execute, memory, and writeback stages.
- Handle dependencies with forwarding and load-use stalls, and flush wrong-path instructions after control transfers.
- Run the same programs on both cores and compare results, cycles per instruction, clock frequency, and FPGA resource use in Vivado.
