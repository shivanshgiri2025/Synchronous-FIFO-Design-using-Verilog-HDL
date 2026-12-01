# Synchronous FIFO Design using Verilog HDL

## Description

This project implements a parameterized Synchronous FIFO 
(First In, First Out) memory using Verilog HDL.

The FIFO stores and retrieves data in the same order in 
which it is received. Both read and write operations are 
performed using a common clock signal.

The design uses read and write pointers to manage memory 
operations and generates full and empty flags to prevent 
overflow and underflow conditions.

## Features

- Synchronous read and write operations
- Parameterized data width and memory depth
- Default memory depth of 8 locations
- Default data width of 32 bits
- Active-low asynchronous reset
- Chip select control
- Independent read and write enable signals
- FIFO full and empty flag generation
- Overflow and underflow prevention
- Circular read and write pointer implementation
- Testbench for functional verification

## Input and Output Signals

| Signal | Direction | Description |
|--------|-----------|-------------|
| clock | Input | Common clock signal |
| reset_n | Input | Active-low reset |
| chip_select | Input | Enables FIFO operations |
| write_enable | Input | Enables write operation |
| read_enable | Input | Enables read operation |
| input_data | Input | 32-bit input data by default |
| output_data | Output | 32-bit output data by default |
| fifo_empty | Output | Indicates FIFO is empty |
| fifo_full | Output | Indicates FIFO is full |

## Working Principle

- Data is written into memory when chip_select and 
  write_enable are high and the FIFO is not full.

- Data is read from memory when chip_select and 
  read_enable are high and the FIFO is not empty.

- The write pointer increments after every successful 
  write operation.

- The read pointer increments after every successful 
  read operation.

- The FIFO becomes empty when both pointers are equal.

- The FIFO becomes full when the lower bits of both 
  pointers are equal but their most significant bits 
  are different.

## Testbench and Verification

The testbench covers three different scenarios:

### Scenario 1: Basic Read and Write

- Writes data values 1, 10, and 100 into the FIFO.
- Reads the stored data in the same sequence.

### Scenario 2: Sequential Write and Read

- Performs alternate write and read operations.
- Checks data transfer and pointer movement.

### Scenario 3: FIFO Full and Overflow Prevention

- Fills the FIFO to its maximum capacity.
- Attempts an additional write operation.
- Reads all stored data to empty the FIFO.

## Tools Used

- Verilog HDL
- Xilinx Vivado
- Vivado Simulator (XSim)

## Project Files

- `Synchronous_FIFO.v` - RTL design module
- `Synchronous_FIFO_tb.v` - Testbench module
- `README.md` - Project documentation

## Applications

- Data buffering
- Digital communication systems
- Processor architectures
- Embedded systems
- FPGA-based digital systems
- Data transfer between synchronous modules

## Design Limitation

The pointer-based implementation requires the FIFO depth 
to be a power of two, such as 2, 4, 8, 16, or 32.

## Conclusion

This project demonstrates the RTL design and functional 
verification of a synchronous FIFO using Verilog HDL, 
providing an understanding of memory management, pointer 
operations, and digital data buffering.
