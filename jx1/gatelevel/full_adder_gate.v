// Full adder (gate-level, direct ops)
module full_adder_gate(
  input a,
  input b,
  input cin,
  output sum,
  output cout
);
  // wire s1;
  // assign s1 = a ^ b;
  // output declaration of module half_adder
  wire sumh;
  wire carry;
  
  half_adder_gate u_half_adder(
    .a     	(a      ),
    .b     	(b      ),
    .sum   	(sumh    ),
    .carry 	(carry  )
  );
  
  assign sum = sumh ^ cin;
  assign cout = carry | (sumh & cin);;

endmodule
