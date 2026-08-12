// Simple 4-bit ALU (behavioral)
// op: 2'b00 add, 2'b01 sub, 2'b10 and, 2'b11 or
module alu4(
  input [3:0] a,
  input [3:0] b,
  input [1:0] op,
  output reg [3:0] y,
  output zero
);
  wire [3:0] add_r;
  wire cout;
  adder4 addmod(.a(a), .b(b), .cin(1'b0), .sum(add_r), .cout(cout));
  always @(*) begin
    case(op)
      2'b00: y = add_r;
      2'b01: y = a - b;
      2'b10: y = a & b;
      2'b11: y = a | b;
      default: y = 4'b0000;
    endcase
  end
  assign zero = (y == 4'b0000);
endmodule
