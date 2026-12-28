`timescale 1ns / 1ps

module Top(
    input wire clk, reset
    );
    
    wire [31:0] pc, pc_add, sum, pcin_top;
    wire [31:0] instr;
    wire [31:0] Rd1_top, Rd2_top, B_top, writeback;
    wire [31:0] immediate;
    wire [31:0] alu_out;
    wire [31:0] memdata_top;
    wire regwrite_top, alusrc_top, memtoreg_top, memwrite_top, memread_top;
    wire zero_top, branch_top;
    wire sel2_top;
    wire [1:0] aluop_top;
    wire [3:0] alu_ctrl;
    
    
    program_counter program_counter(.clk(clk), .reset(reset), .PC_in(pcin_top), .PC_out(pc));


    PCplus4 PCplus4(.fromPC(pc), .NextoPC(pc_add));
    
    
    Reg_File Reg_File(.clk(clk), .reset(reset),
                        .RegWrite(regwrite_top), .Rs1(instr[19:15]), .Rs2(instr[24:20]),
                        .Rd(instr[11:7]), .Write_data(writeback),
                        .read_data1(Rd1_top), .read_data2(Rd2_top));
                        
                        
    ALU_unit ALU_unit(.A(Rd1_top), .B(B_top), .control_in(alu_ctrl), .zero(zero_top), .ALU_Result(alu_out));
    
    
    Instruction_Mem Instruction_Mem(.clk(clk), .reset(reset), 
                                .read_address(pc), .instruction_out(instr));
                        
                                
    Control_unit Control_unit(.instruction(instr[6:0]), .Branch(branch_top), .MemRead(memread_top), 
                            .MemtoReg(memtoreg_top), .MemWrite(memwrite_top), .ALUSrc(alusrc_top), 
                            .RegWrite(regwrite_top), .ALUOp(aluop_top));
                         
                            
    ImmGen ImmGen(.Opcode(instr), .instruction(instr), .ImmExt(immediate));
    
    
    ALU_Control ALU_Control(.ALUOp(aluop_top), .fun3(instr[14:12]), .fun7(instr[30]), .Control_out(alu_ctrl));
    
    
    Muxes Muxes(.sel1(alusrc_top), .sel2(sel2_top), .sel3(memtoreg_top), .A1(Rd2_top), .B1(immediate), .A2(pc_add), .B2(sum),
                .A3(alu_out), .B3(memdata_top), .Mux1_out(B_top), .Mux2_out(pcin_top), .Mux3_out(writeback),
                .branch(branch_top), .zero(zero_top), .and_out(sel2_top));
                
                
    Adder Adder(.in_1(pc), .in_2(immediate), .Sum_out(sum));
    
    
    Data_Memory Data_Memory(.clk(clk), .reset(reset), .MemWrite(memwrite_top), .MemRead(memread_top), .read_address(alu_out),
                           .Write_data(Rd2_top), .MemData_out(memdata_top));
    
endmodule
