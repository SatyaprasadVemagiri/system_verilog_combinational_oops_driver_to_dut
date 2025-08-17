// Design code
module full_subtractor(sub f);
  assign f.difference = (f.a ^ f.b ^ f.c);
  assign f.borrow     = ((~f.a)&f.b) | (f.b&f.c) | (f.c&(~f.a));
endmodule

// Interface code
interface sub();
  logic a, b, c;
  logic difference, borrow;
endinterface