// Design 
module priority_encoder_4to2 (
    input  [3:0] I,
    output reg [1:0] Y, 
    output reg V 
);
  always @(*) begin
    V = |I; 
    if (I[3])       Y = 2'b11;
    else if (I[2])  Y = 2'b10;
    else if (I[1])  Y = 2'b01;
    else if (I[0])  Y = 2'b00;
    else            Y = 2'b00;
  end
endmodule


// Interface
interface inter;
  logic [3:0] I;
  logic [1:0] Y;
  logic V;
endinterface


