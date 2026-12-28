`timescale 1ns / 1ps
module PCplus4(
    input wire [31:0] fromPC,
    output reg [31:0] NextoPC
    );
    assign NextoPc = fromPC + 3'b100;
endmodule
