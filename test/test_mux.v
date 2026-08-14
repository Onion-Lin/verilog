module test_mux(
    input a,b,c,d,
    input [2-1:0]ch,
    output opt
);
    assign opt = ch[1]  ? ch[0] ? d
                                : c
                        : ch[0] ? b
                                : a; 
endmodule
