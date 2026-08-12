`timescale 1ns/1ps
// Testbench comparing behavioral and gate-level ALU/adder implementations
module tb;
  reg [3:0] a, b;
  reg [1:0] op;
  wire [3:0] y_beh, y_gate;
  wire zero_beh, zero_gate;

  // behavioral
  alu4 ub(.a(a), .b(b), .op(op), .y(y_beh), .zero(zero_beh));

  // gate-level
  alu4_gate ug(.a(a), .b(b), .op(op), .y(y_gate), .zero(zero_gate));

  integer i,j,k;
  initial begin
    $display("time\ta\tb\top\tbeh\tgate\tmatch");
    for (i=0;i<4;i=i+1) begin
      for (j=0;j<16;j=j+1) begin
        for (k=0;k<16;k=k+1) begin
          a = j; b = k; op = i;
          #1;
          $display("%0t\t%0h\t%0h\t%0h\t%0h\t%b", $time, a, b, y_beh, y_gate, (y_beh==y_gate));
        end
      end
    end
    $finish;
  end
endmodule
