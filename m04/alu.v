module ALU #(
  parameter WIDTH = 8
)(
  input reset,
  input clk, 
  input [2:0] control,
  input [WIDTH-1:0] a,
  input [WIDTH-1:0] b,
  output [WIDTH-1:0] out,
  output zero_flag,
  output carry_flag,
  output overflow
);
  
  reg [WIDTH-1:0] a_reg;
  reg [WIDTH-1:0] b_reg;
  reg [WIDTH-1:0] out_reg;
  reg zero_flag_reg;
  reg carry_reg;
  reg overflow_reg;
  reg [WIDTH:0] sum_reg;
  
  
  always @(posedge clk) begin
    if (reset) begin
      out <= 8'd0;
      out_reg <= 8'd0;
      a_reg <= 8'd0;
      b_reg <= 8'd0;
      zero_flag <= 1'b0;
      carry_flag <= 1'b0;
      overflow <= 1'b0;
      zero_flag_reg <= 1'b0;
      carry_reg <= 1'b0;
      overflow_reg <= 1'b0;
    end
    else begin
      
      a_reg <= a;
      b_reg <= b;
      out <= out_reg;
      zero_flag <= zero_flag_reg;
      carry_flag <= carry_reg;
      overflow <= overflow_reg;
      
      case(control)
        3'b000 : out_reg <= a_reg + b_reg;
        3'b001 : out_reg <= a_reg - b_reg;
        3'b010 : out_reg <= a_reg & b_reg;
        3'b011 : out_reg <= a_reg | b_reg;
        3'b100 : out_reg <= a_reg ^ b_reg;
        3'b101 : out_reg <= ~a_reg;
        3'b110 : out_reg <= ~b_reg;
        3'b111 : out_reg <= (a_reg > b_reg) ? 1: 0;
        default : out_reg <= 8'd0;
      endcase
      
      zero_flag_reg <= ~(|out_reg);
      overflow_reg <= (~(a_reg[WIDTH-1] ^ b_reg[WIDTH-1])) & 
                           (a_reg[WIDTH-1] ^ out_reg[WIDTH-1]);
      
      if (control <= 3'b001) begin
        sum_reg <= {1'b0, a_reg} + {1'b0, b_reg};
        carry_reg <= sum_reg[WIDTH];
      end
      
    end
  end
  
 
  
  end module
        