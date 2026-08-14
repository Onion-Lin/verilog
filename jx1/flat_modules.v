// flat_modules.v
// 单文件、无模块实例化实现（用于教学对照）
// 包含：flat_half_adder, flat_full_adder, flat_adder4, flat_alu4

`timescale 1ns/1ps

// half adder (flat)
module flat_half_adder(
  input  wire a,
  input  wire b,
  output wire sum,
  output wire carry
);
  assign sum   = a ^ b;
  assign carry = a & b;
endmodule

// full adder (flat)
module flat_full_adder(
  input  a,
  input  b,
  input  cin,
  output sum,
  output cout
);
  logic sumh;
  wire  carry;

  assign sumh  = a ^ b;
  assign carry = a & b;
  assign sum   = sumh ^ cin;
  assign cout  = carry | (sumh & cin);
endmodule

// 4-bit ripple-carry adder implemented flat (no submodule instantiation)
module flat_adder4(
  input  wire [3:0] a,
  input  wire [3:0] b,
  input  wire       cin,
  output wire [3:0] sum,
  output wire       cout
);
  // carry chain signals
  wire c1, c2, c3;

  // bit 0
  assign sum[0] = a[0] ^ b[0] ^ cin;
  assign c1     = (a[0] & b[0]) | (b[0] & cin) | (a[0] & cin);

  // bit 1
  assign sum[1] = a[1] ^ b[1] ^ c1;
  assign c2     = (a[1] & b[1]) | (b[1] & c1) | (a[1] & c1);

  // bit 2
  assign sum[2] = a[2] ^ b[2] ^ c2;
  assign c3     = (a[2] & b[2]) | (b[2] & c2) | (a[2] & c2);

  // bit 3
  assign sum[3] = a[3] ^ b[3] ^ c3;
  assign cout   = (a[3] & b[3]) | (b[3] & c3) | (a[3] & c3);
endmodule

// 4-bit ALU (flat)
// op: 2'b00 add, 2'b01 sub, 2'b10 and, 2'b11 or
module flat_alu4(
  input  wire [3:0] a,
  input  wire [3:0] b,
  input  wire [1:0] op,
  output wire [3:0] y,
  output wire       zero
);
  // For add/sub we implement an adder chain inline.
  wire [3:0] b_mod;
  wire cin0;
  wire [3:0] sum_r;
  wire c1, c2, c3, cout;

  // If op == 2'b01 (sub), we compute b_mod = ~b and cin0 = 1 (two's complement)
  // Otherwise b_mod = b and cin0 = 0
  assign b_mod = (op == 2'b01) ? ~b : b;
  assign cin0  = (op == 2'b01) ? 1'b1 : 1'b0;

  // adder chain for sum_r
  assign sum_r[0] = a[0] ^ b_mod[0] ^ cin0;
  assign c1       = (a[0] & b_mod[0]) | (b_mod[0] & cin0) | (a[0] & cin0);

  assign sum_r[1] = a[1] ^ b_mod[1] ^ c1;
  assign c2       = (a[1] & b_mod[1]) | (b_mod[1] & c1) | (a[1] & c1);

  assign sum_r[2] = a[2] ^ b_mod[2] ^ c2;
  assign c3       = (a[2] & b_mod[2]) | (b_mod[2] & c2) | (a[2] & c2);

  assign sum_r[3] = a[3] ^ b_mod[3] ^ c3;
  assign cout     = (a[3] & b_mod[3]) | (b_mod[3] & c3) | (a[3] & c3);

  // bitwise operations
  wire [3:0] and_r = a & b;
  wire [3:0] or_r  = a | b;

  // select output based on op
  assign y = (op == 2'b00) ? sum_r :
             (op == 2'b01) ? sum_r :
             (op == 2'b10) ? and_r :
             (op == 2'b11) ? or_r  : 4'b0000;

  assign zero = (y == 4'b0000);
endmodule

// End of flat_modules.v
