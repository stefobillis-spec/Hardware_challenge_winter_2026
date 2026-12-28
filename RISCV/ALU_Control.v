`timescale 1ns / 1ps

module ALU_Control(
    input wire [1:0] ALUOp,
    input wire [2:0] fun3,
    input wire fun7,
    output reg [3:0] Control_out    
    );
    
    always @(*) begin
        case({ALUOp, fun7, fun3}) 
            6'b00_0_000 : Control_out <= 4'b0010;
            6'b01_0_000 : Control_out <= 4'b0110;
            6'b10_0_000 : Control_out <= 4'b0010;
            6'b10_1_000 : Control_out <= 4'b0110;
            6'b10_0_111 : Control_out <= 4'b0000;
            6'b10_0_110 : Control_out <= 4'b0001;
            endcase
     end
endmodule
