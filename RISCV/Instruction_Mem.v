`timescale 1ns / 1ps

module Instruction_Mem(
    input wire clk, reset,
    input wire[31:0] read_address,
    output reg [31:0] instruction_out
    );
    
    reg [31:0] I_Mem[63:0];
    integer i;
    
    initial begin
//        $readmemh("memfile.hex.txt",I_Mem);
        //I_Mem[0] = 32'd0;
        I_Mem[0] = 32'h00000000;
        I_Mem[4] = 32'h0051E233;
        
    end
    
    always @(posedge clk) begin
    if (reset) begin
        for (i=0; i<64; i=i+1) begin
            I_Mem[i] <= 32'd0;
        end
    end
    else instruction_out <= I_Mem[read_address];
    end 
    
    
endmodule
