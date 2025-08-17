// Design
module half_subtractor(if1 if2);
  assign if2.difference = if2.a ^ if2.b;
  assign if2.borrow     = ~if2.a & if2.b;
endmodule

// Interface
interface if1();
  logic a, b;
  logic difference, borrow;
endinterface