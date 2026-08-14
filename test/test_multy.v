// module test_multy (
//     input a,b,c,d,
//     output opt
// );
//     assign opt = a & b | c & d;
// endmodule
module test_multy (
    input a,b,c,d,
    output opt
);
    assign opt = a & ( b | c ) & d;
endmodule
