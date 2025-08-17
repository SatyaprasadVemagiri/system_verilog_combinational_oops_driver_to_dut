// Design
module full_adder(full_if f);
  assign f.sum   = (f.a ^ f.b ^ f.c);
  assign f.carry = (f.a & f.b) | (f.b & f.c) | (f.c & f.a);
endmodule

// Interface
interface full_if();
  logic a, b, c;
  logic sum, carry;
endinterface
