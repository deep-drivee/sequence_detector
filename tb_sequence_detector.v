`timescale 1ns / 1ps

module tb_seq_detector_1010;

    reg clk;
    reg rst_n;
    reg x;
    wire z;

    // Declare variables at the module level
    integer i;
    reg [15:0] pattern;

    // Instantiate DUT
    seq_detector_1010 dut (
        .clk(clk),
        .rst_n(rst_n),
        .x(x),
        .z(z)
    );

    // Clock: 10ns period
    initial clk = 0;
    always #5 clk = ~clk;

    // Stimulus logic
    initial begin
        // Print headers
        $display("Time(ns)\tInput(x)\tOutput(z)");

        // Initialize
        rst_n = 0;
        x = 0;
        pattern = 16'b1010101101011000; // Two valid 1010 patterns

        #12 rst_n = 1; // Deassert reset

        // Apply bits serially on each clock edge
        for (i = 15; i >= 0; i = i - 1) begin
            @(posedge clk);
            x = pattern[i];
            @(negedge clk); // Allow output to settle
            $display("%0t\t\t%b\t\t%b", $time, x, z);
        end

        #20;
        $finish;
    end

endmodule
