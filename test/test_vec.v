// module test_vec(
//     input  [3:0] a,
//     output       y
// );
//     assign y = &a; 
// endmodule
module test_vec(
    input  [3:0] a,
    input  [3:0] b,
    output [3:0] y
);
    assign y = a & b;
endmodule
