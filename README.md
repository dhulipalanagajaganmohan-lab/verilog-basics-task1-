DOB Sequence Detector -- October 28
A Verilog-based serial sequence detector that identifies the 9-bit
binary representation of October 28 from an incoming serial
bitstream.
1. DOB Encoding
The month is represented using 4 bits and the day using 5 bits.

  Field                 Decimal Binary
  Month (October)            10 1010
Day (28)                   28 11100
Combined sequence         --- 101011100

Target sequence: 1010_11100 (9 bits)

The input is sampled on each rising edge of clk. When all 9 bits match
the target sequence, detected is asserted for one clock cycle.
2. Project Structure
DOB-Sequence-Detector/
├── design.sv       # FSM-based sequence detector
├── testbench.sv    # Testbench for simulation
└── README.md       # Project documentation
3. Design Overview
The project uses a finite-state machine (FSM) to track how much of the
target sequence has been received.
- S0 -- no matching bits
- S1 -- matched 1
- S2 -- matched 10
- S3 -- matched 101
- S4 -- matched 1010
- S5 -- matched 10101
- S6 -- matched 101011
- S7 -- matched 1010111
- S8 -- matched 10101110
When the FSM is in S8 and the next input bit is 0, the complete
sequence 101011100 is detected.

The FSM also preserves partial matches after mismatches, allowing
overlapping sequence detection.
4. Module Interface
  Signal       Direction   Description
  clk        Input       Clock signal
rst        Input       Active-high asynchronous reset
din        Input       Serial data input
detected   Output      One-clock-cycle detection pulse
5. Simulation Using EDA Playground
1. Open EDA Playground.
2. Select Verilog as the language.
3. Select Icarus Verilog as the simulator.
4. Paste the FSM source code into the Design pane.
5. Paste the testbench into the Testbench pane.
6. Enable waveform dumping in the testbench using $dumpfile and
   $dumpvars.
7. Click Run.
8. Open EPWave to inspect the signals.
6. Testbench Sequence
The testbench applies reset, sends some bits before the target, then
sends:
101011100
It checks the detected output after each rising clock edge and prints
a message when the DOB sequence is found.

Example transcript:
VCD info: dump.vcd opened for output.
DOB DETECTED at time ...
The exact timestamp depends on the clock and testbench timing.
7. Waveform Signals to Observe
Add these signals in EPWave:
- clk
- rst
- din
- detected
- uut.state
Expected behavior:
- rst initializes the FSM to S0.
- din carries the serial bitstream.
- state progresses as matching bits arrive.
- detected goes HIGH for one clock cycle when the final 0
  completes the target sequence.
8. Important Notes
- The bit order is MSB first.
- The target is exactly 9 bits: 4 month bits followed by 5 day bits.
- Reset is active HIGH.
- The detector is designed for continuous serial input.
- To detect another DOB, update the target pattern and the FSM
  transitions accordingly.
9. Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave
10. Project Objective
This project demonstrates finite-state-machine design, serial data
processing, pattern matching, synchronous input sampling, and Verilog
simulation.
