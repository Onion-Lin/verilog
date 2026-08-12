`timescale 1ns/1ps
module tb_small;
  reg [3:0] a, b;
  reg [1:0] op;
  wire [3:0] y_beh, y_gate, y_flat;
  wire zb, zg, zf;

  alu4 ub(.a(a), .b(b), .op(op), .y(y_beh), .zero(zb));
  alu4_gate ug(.a(a), .b(b), .op(op), .y(y_gate), .zero(zg));
  flat_alu4 uf(.a(a), .b(b), .op(op), .y(y_flat), .zero(zf));

  initial begin
    $display("a b op | beh gate flat | match_bg match_bf");
    a = 4'h3; b = 4'h1; op = 2'b00; #1 $display("%h %h %b | %h %h %h | %b %b", a, b, op, y_beh, y_gate, y_flat, (y_beh==y_gate), (y_beh==y_flat));
    a = 4'h7; b = 4'h2; op = 2'b01; #1 $display("%h %h %b | %h %h %h | %b %b", a, b, op, y_beh, y_gate, y_flat, (y_beh==y_gate), (y_beh==y_flat));
    a = 4'hA; b = 4'h5; op = 2'b10; #1 $display("%h %h %b | %h %h %h | %b %b", a, b, op, y_beh, y_gate, y_flat, (y_beh==y_gate), (y_beh==y_flat));
    a = 4'hF; b = 4'hF; op = 2'b11; #1 $display("%h %h %b | %h %h %h | %b %b", a, b, op, y_beh, y_gate, y_flat, (y_beh==y_gate), (y_beh==y_flat));
    $finish;
  end
endmodule
