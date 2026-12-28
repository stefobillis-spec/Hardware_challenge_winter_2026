`timescale 1ns / 1ps

module ALU_unit(
    input wire [31:0] A,B,
    input wire [3:0] control_in,
    output reg zero,
    output reg [31:0] ALU_Result
    );
    
    always @(*) begin
        case(control_in)
        4'b0000: begin 
            zero <= 1'b0;
            ALU_Result <= A & B;
            end
        4'b0001: begin
            zero <= 1'b0; 
            ALU_Result <= A |B;
            end
        4'b0010: begin
            zero <= 1'b0;
            ALU_Result <= A + B;
            end
        4'b0110: begin
            zero <= (A==B) ? 1'b1 : 1'b0;
            ALU_Result <= A - B;
            end
        endcase
    end
    
endmodule
