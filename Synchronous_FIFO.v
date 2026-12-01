`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.11.2026 22:26:17
// Design Name: 
// Module Name: Synchronous_FIFO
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
module Synchronous_FIFO #(
    parameter DEPTH = 8,
    parameter WIDTH = 32
)(
    input clock,
    input reset_n,
    input chip_select,
    input write_enable,
    input read_enable,
    input [WIDTH-1:0] input_data,
    output reg [WIDTH-1:0] output_data,
    output fifo_empty,
    output fifo_full
);

    localparam ADDR_WIDTH = $clog2(DEPTH);

    // FIFO memory declaration
    reg [WIDTH-1:0] memory [0:DEPTH-1];

    // Read and write pointers with one extra MSB
    reg [ADDR_WIDTH:0] wr_ptr;
    reg [ADDR_WIDTH:0] rd_ptr;

    // Write operation
    always @(posedge clock or negedge reset_n)
    begin
        if (!reset_n)
        begin
            wr_ptr <= 0;
        end
        else if (chip_select && write_enable && !fifo_full)
        begin
            memory[wr_ptr[ADDR_WIDTH-1:0]] <= input_data;
            wr_ptr <= wr_ptr + 1'b1;
        end
    end

    // Read operation
    always @(posedge clock or negedge reset_n)
    begin
        if (!reset_n)
        begin
            rd_ptr <= 0;
            output_data <= 0;
        end
        else if (chip_select && read_enable && !fifo_empty)
        begin
            output_data <= memory[rd_ptr[ADDR_WIDTH-1:0]];
            rd_ptr <= rd_ptr + 1'b1;
        end
    end

    // FIFO empty condition
    assign fifo_empty = (rd_ptr == wr_ptr);

    // FIFO full condition
    assign fifo_full =
        (rd_ptr[ADDR_WIDTH] != wr_ptr[ADDR_WIDTH]) &&
        (rd_ptr[ADDR_WIDTH-1:0] == wr_ptr[ADDR_WIDTH-1:0]);

endmodule
