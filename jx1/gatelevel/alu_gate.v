// 4-bit ALU (gate-level style using direct ops)
// op: 2'b00 add, 2'b01 sub, 2'b10 and, 2'b11 or
module alu4_gate(
  input [3:0] a,
  input [3:0] b,
  input [1:0] op,
  output [3:0] y,
  output zero
);
  wire [3:0] add_r, b_xor;
  wire cout;
  // For sub, implement a - b as a + (~b + 1)
  wire op_sub = (op == 2'b01);
  genvar i;
  generate
    for (i=0;i<4;i=i+1) begin : invloop
      assign b_xor[i] = b[i] ^ op_sub; // invert b when subtract
    end
  endgenerate

  // Use adder4_gate (instantiates full_adder_gate which uses direct ops)
  adder4_gate addmod(.a(a), .b(b_xor), .cin(op_sub), .sum(add_r), .cout(cout));

  // bitwise AND/OR (direct)
  wire [3:0] and_r, or_r;
  generate
    for (i=0;i<4;i=i+1) begin : bitops
      assign and_r[i] = a[i] & b[i];
      assign or_r[i]  = a[i] | b[i];
    end
  endgenerate

  // simple mux to select operation result
  reg [3:0] y_reg;
  always @(*) begin
    case (op)
      2'b00: y_reg = add_r;
      2'b01: y_reg = add_r; // subtraction
      2'b10: y_reg = and_r;
      2'b11: y_reg = or_r;
      default: y_reg = 4'b0000;
    endcase
  end

  assign y = y_reg;
  assign zero = (y_reg == 4'b0000);
endmodule
