# **README – DOB Sequence Detector Using SIPO (October 28)**

## **1. Project Title**

**Design and Implementation of Date of Birth (DOB) Sequence Detector Using SIPO Shift Register in Verilog HDL**

## **2. Introduction**

The DOB Sequence Detector is a digital circuit designed to detect a specific date of birth pattern from a continuous serial input bitstream.

In this project, a 9-bit Serial-In Parallel-Out (SIPO) shift register is used to detect the binary representation of October 28.

The incoming serial data is shifted into a register, and the stored 9-bit data is continuously compared with the predefined DOB sequence. When a match occurs, the detection output becomes HIGH for one clock cycle.

## **3. Objective**

- To design a sequence detector using a SIPO shift register.
- To convert the month and day into binary representation.
- To detect a specific 9-bit pattern from a serial input stream.
- To understand the working of shift registers and sequential circuits.
- To verify the design using a Verilog testbench.

## **4. DOB Binary Encoding**

Since there are 12 months, 4 bits are required to represent the month.

Since the maximum number of days is 31, 5 bits are required to represent the day.

| Parameter         | Decimal | Binary        |
| ----------------- | ------- | ------------- |
| Month (October)   | 10      | 1010          |
| Day (28)          | 28      | 11100         |
| Combined sequence | –       | **101011100** |

**Target sequence: 1010_11100 (9 bits)**

## **5. Block Diagram**

The design consists of the following components:

1. Serial Data Input
2. 9-bit SIPO Shift Register
3. 9-bit Comparator
4. Detection Output

**Working flow:**

Serial Input → SIPO Shift Register → 9-bit Comparator → Detection Output

## **6. Working Principle**

1. The serial input data is applied to the SIPO shift register.
2. At every positive edge of the clock, the incoming bit is shifted into the register.
3. The register stores the latest 9 incoming bits.
4. The stored data is compared with the target sequence `101011100`.
5. If both sequences match, the output `detected` becomes HIGH.
6. If the sequences do not match, the output remains LOW.
7. The detection signal stays HIGH for one clock cycle.

## **7. Design Implementation**

The design is implemented using Verilog HDL.

The main components are:

- A 9-bit shift register.
- A clock signal.
- An active-high reset.
- A serial input.
- A comparator for sequence matching.

The comparison is performed using:

```
if ({shift_reg[7:0], din} == 9'b101011100)
    detected <= 1'b1;
else
    detected <= 1'b0;
```

## **8. Testbench Description**

A Verilog testbench is developed to verify the functionality of the DOB sequence detector.

The testbench performs the following operations:

- Generates a clock signal with a 10 ns time period.
- Applies reset to initialize the design.
- Sends random bits before the target sequence.
- Sends the target DOB sequence `101011100`.
- Monitors the detection output.
- Displays a message when the sequence is detected.

## **9. Simulation Tools Used**

- Verilog HDL
- EDA Playground
- Icarus Verilog Simulator
- EPWave Waveform Viewer

## **10. Simulation Procedure**

1. Open the EDA Playground website.
2. Select Verilog as the programming language.
3. Select Icarus Verilog as the simulator.
4. Enter the design code in the Design section.
5. Enter the testbench code in the Testbench section.
6. Click the Run button.
7. Observe the simulation output in the Transcript window.
8. Open EPWave to analyze the waveform.

## **11. Expected Output**

When the input serial bitstream contains the target sequence `101011100`, the detector identifies the DOB and generates a HIGH output.

Example:

```
VCD info: dump.vcd opened for output.
DOB OCTOBER 28 DETECTED at time ...
$finish called
```

## **12. Waveform Analysis**

The following signals are observed in EPWave:

| Signal    | Description                   |
| --------- | ----------------------------- |
| clk       | Clock signal                  |
| rst       | Reset signal                  |
| din       | Serial input data             |
| shift_reg | 9-bit shift register contents |
| detected  | Sequence detection output     |

The `detected` signal becomes HIGH for one clock cycle when the complete DOB sequence is received.

## **13. Advantages**

- Simple and easy-to-understand architecture.
- Requires fewer control logic elements than an FSM implementation.
- Supports continuous serial data monitoring.
- Detects overlapping occurrences of the target sequence.
- Easy to modify for different DOB patterns.

## **14. Applications**

- Serial data pattern detection.
- Digital communication systems.
- Embedded digital systems.
- Pattern recognition circuits.
- Sequential circuit design.

## **15. Conclusion**

The DOB Sequence Detector using a SIPO shift register was successfully designed and implemented using Verilog HDL.

The circuit detects the binary representation of October 28 (`101011100`) from a continuous serial input stream. The functionality was verified using a Verilog testbench in EDA Playground.

This project provides practical understanding of serial data processing, shift registers, comparators, sequential logic, and Verilog-based digital circuit design.
