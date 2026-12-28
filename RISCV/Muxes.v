`timescale 1ns / 1ps

module Muxes(
    input wire sel1, sel2, sel3,
    input wire[31:0] A1, B1,
    input wire [31:0] A2, B2,
    input wire [31:0] A3, B3,
    output wire [31:0] Mux1_out, Mux2_out, Mux3_out,
    
    input wire branch, zero,
    output wire and_out
    );
    
    assign Mux1_out = (sel1 == 1'b0) ? A1 : B1;
    assign Mux2_out = (sel2 == 1'b0) ? A2 : B2;
    assign Mux3_out = (sel3 == 1'b0) ? A3 : B3;
    
    assign and_out = branch & zero;
    
endmodule
