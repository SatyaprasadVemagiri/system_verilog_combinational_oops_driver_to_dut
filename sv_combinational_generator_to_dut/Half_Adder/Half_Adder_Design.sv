// Design
module half_adder(if1 if2);
  assign if2.s = if2.a ^ if2.b;
  assign if2.c = if2.a & if2.b;
endmodule

// Interface
interface if1();
  logic a, b;
  logic s, c;
endinterface