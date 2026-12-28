`timescale 1ns / 1ps

module Data_Memory(
    input wire clk, reset,
    input wire MemWrite, MemRead,
    input wire [31:0] read_address,
    input wire [31:0] Write_data,
    output wire [31:0] MemData_out
    );
    
    reg [31:0] D_Memory [63:0];
    integer k;
    
    always @(posedge clk) begin
        if (reset) begin
            for (k=0; k<64; k=k+1) begin
                D_Memory[k] <= 32'd0;
            end
        end
        else if (MemWrite) begin
            D_Memory[read_address] <= Write_data;
            end
    end
    
    assign MemData_out = (MemRead) ? D_Memory[read_address] : 32'd0;
        
endmodule
