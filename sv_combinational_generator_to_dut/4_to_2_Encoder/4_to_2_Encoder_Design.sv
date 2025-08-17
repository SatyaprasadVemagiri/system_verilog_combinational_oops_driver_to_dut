// Design
module encoder4_2(if1 if4);
  always @(*) begin
    case (if4.d)
      4'b0001 : if4.y = 2'b00;
      4'b0010 : if4.y = 2'b01;
      4'b0100 : if4.y = 2'b10;
      4'b1000 : if4.y = 2'b11;
      default : if4.y = 2'b00;
    endcase
  end
endmodule


//interface
interface if1;
  logic [3:0] d;
  logic [1:0] y;
endinterface