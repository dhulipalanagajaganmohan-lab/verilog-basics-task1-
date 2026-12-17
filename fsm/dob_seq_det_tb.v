// Code your testbench here
// or browse Examples

`timescale 1ns/1ps

module dob_fsm_tb;

    reg clk;
    reg rst;
    reg din;
    wire detected;

    dob_fsm uut (
        .clk(clk),
        .rst(rst),
        .din(din),
        .detected(detected)
    );

    // 10 ns clock
    always #5 clk = ~clk;

    task send_bit;
        input bit_value;
        begin
            @(negedge clk);
            din = bit_value;
            @(posedge clk);
            #1;
            if (detected)
                $display("DOB DETECTED at time %0t", $time);
        end
    endtask

    initial begin
        clk = 0;
        rst = 1;
        din = 0;

        #12;
        rst = 0;

        // Random bits before sequence
        send_bit(1);
        send_bit(1);
        send_bit(0);
        send_bit(1);

        // oct 28: 101011100
      send_bit(1);
      send_bit(0);
      send_bit(1);
      send_bit(0);
      send_bit(1);
      send_bit(1);
      send_bit(1);
      send_bit(0);
      send_bit(0);

        // Random bits after sequence
        send_bit(1);
        send_bit(0);
        send_bit(1);

        #20;
        $finish;
    end
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, dob_fsm_tb);

    clk = 0;
    rst = 1;
    din = 0;

    // Remaining testbench code
end

endmodule
