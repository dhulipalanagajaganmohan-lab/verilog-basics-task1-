// Code your testbench here
// or browse Examples
`timescale 1ns/1ps


module dob_sipo_tb;

reg clk;
reg rst;
reg din;

wire detected;

// DUT instantiation
dob_sipo uut (
.clk(clk),
.rst(rst),
.din(din),
.detected(detected)
);

// Clock generation: 10 ns
always #5 clk = ~clk;

// Task to send serial bits
task send_bit;
input bit_value;
begin
@(negedge clk);
din = bit_value;

@(posedge clk);
#1;

if (detected)
$display("DOB OCTOBER 28 DETECTED at time %0t", $time);
end
endtask

initial begin

// Waveform generation
$dumpfile("dump.vcd");
$dumpvars(0, dob_sipo_tb);

clk = 0;
rst = 1;
din = 0;

#12;
rst = 0;

// Random bits before DOB
send_bit(1);
send_bit(1);
send_bit(0);
send_bit(0);
send_bit(1);

// Target DOB: 101011100

send_bit(1);
send_bit(0);
send_bit(1);
send_bit(0);
send_bit(1);
send_bit(1);
send_bit(1);
send_bit(0);
send_bit(0);

// Additional random bits
send_bit(1);
send_bit(0);
send_bit(1);

#20;

$finish;

end

endmodule
