`timescale 1ns / 1ps

module Reg_File(
    input wire clk,
    input wire reset,
    input wire RegWrite,
    input wire [4:0] Rs1,
    input wire [4:0] Rs2,
    input wire [4:0] Rd,
    input wire [31:0] Write_data,
    output wire [31:0] read_data1,
    output wire [31:0] read_data2
    );
    
    reg [31:0] Registers[31:0];
    integer i;
    
    initial begin
    Registers[3] = 24;
    Registers[4] = 4;
    Registers[5] = 1;
    end
    
    always @(posedge clk or posedge(reset)) begin
    if (reset) begin
        for (i=0; i<32; i=i+1) begin
            Registers[i] <= 32'd0;
            end
        end
    else if (RegWrite) begin
        Registers[Rd] <= Write_data;
    end
    end
    
    assign read_data1 = (reset) ? 32'd0 : Registers[Rs1];
    assign read_data2 = (reset) ? 32'd0 : Registers[Rs2];
    
    /*initial begin
    Registers[0] = 32'd0;
    end*/
    
endmodule
