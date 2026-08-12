// Half adder (gate-level, direct ops)
module half_adder_gate(
  input a,
  input b,
  output sum,
  output carry
);
  assign sum = a ^ b;
  assign carry = a & b;
endmodule
