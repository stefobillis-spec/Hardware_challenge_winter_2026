`timescale 1ns / 1ps
module program_counter(
    input wire clk,
    input wire reset,
    input wire [31:0] PC_in,
    output reg [31:0] PC_out
    );
      
      
    initial begin
        PC_out <= 4;
     end
     
    always @(posedge clk or posedge(reset)) begin
        if (reset) PC_out <= 32'd0;
        else PC_out <= PC_in;
    end
    
endmodule
