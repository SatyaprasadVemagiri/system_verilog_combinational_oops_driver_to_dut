//design code
module comparator #(
    parameter WIDTH = 8  // default 8-bit comparator
)
  (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output equal,
    output greater,
    output less
);
    assign equal = (a == b);
    assign greater = (a > b);
    assign less = (a < b);
endmodule

//interface code
interface inter  #(parameter WIDTH = 8);
  logic [WIDTH-1:0] a;
  logic [WIDTH-1:0] b;
  logic equal;
  logic greater;
  logic less;
endinterface

