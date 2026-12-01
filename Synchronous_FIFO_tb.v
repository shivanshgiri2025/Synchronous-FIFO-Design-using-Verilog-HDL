`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.11.2026 20:52:56
// Design Name: 
// Module Name: Synchronous_FIFO_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module Synchronous_FIFO_tb;

    // Testbench variables
    parameter DEPTH = 8;
    parameter WIDTH = 32;

    reg clock = 0;
    reg reset_n;
    reg chip_select;
    reg write_enable;
    reg read_enable;

    reg  [WIDTH-1:0] input_data;
    wire [WIDTH-1:0] output_data;

    wire fifo_empty;
    wire fifo_full;

    integer i;

    // Instantiate the DUT
    Synchronous_FIFO #(
        .DEPTH(DEPTH),
        .WIDTH(WIDTH)
    ) dut (
        .clock(clock),
        .reset_n(reset_n),
        .chip_select(chip_select),
        .write_enable(write_enable),
        .read_enable(read_enable),
        .input_data(input_data),
        .output_data(output_data),
        .fifo_empty(fifo_empty),
        .fifo_full(fifo_full)
    );

    // Clock generation
    always #5 clock = ~clock;

    // Task for writing data
    task write_data(input [WIDTH-1:0] d_in);
        begin
            @(negedge clock);

            chip_select = 1;
            write_enable = 1;
            input_data = d_in;

            $display($time, " write_data input_data = %0d",
                     input_data);

            @(negedge clock);

            chip_select = 1;
            write_enable = 0;
        end
    endtask

    // Task for reading data
    task read_data;
        begin
            @(negedge clock);

            chip_select = 1;
            read_enable = 1;

            @(negedge clock);

            $display($time, " read_data output_data = %0d",
                     output_data);

            chip_select = 1;
            read_enable = 0;
        end
    endtask

    // Create stimulus
    initial begin

        #1;

        reset_n = 0;
        read_enable = 0;
        write_enable = 0;
        chip_select = 0;
        input_data = 0;

        @(negedge clock);
        reset_n = 1;

        // SCENARIO 1
        $display($time, "\n SCENARIO 1");

        write_data(1);
        write_data(10);
        write_data(100);

        read_data;
        read_data;
        read_data;

        // SCENARIO 2
        $display($time, "\n SCENARIO 2");

        for (i = 0; i < DEPTH; i = i + 1)
        begin
            write_data(2**i);
            read_data;
        end

        // SCENARIO 3
        $display($time, "\n SCENARIO 3");

        for (i = 0; i <= DEPTH; i = i + 1)
        begin
            write_data(2**i);
        end

        for (i = 0; i < DEPTH; i = i + 1)
        begin
            read_data;
        end

        #40 $finish;

    end

    // Waveform generation
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
    end

endmodule