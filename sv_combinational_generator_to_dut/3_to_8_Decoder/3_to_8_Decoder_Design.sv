// Design
module decoder3_8(if1 if4);
  always @(*) begin
    case (if4.d)
      3'b000 : if4.y = 8'b00000001;
      3'b001 : if4.y = 8'b00000010;
      3'b010 : if4.y = 8'b00000100;
      3'b011 : if4.y = 8'b00001000;
      3'b100 : if4.y = 8'b00010000;
      3'b101 : if4.y = 8'b00100000;
      3'b110 : if4.y = 8'b01000000;
      3'b111 : if4.y = 8'b10000000;
      default: if4.y = 8'b00000000;
    endcase
  end
endmodule

// Interface
interface if1;
  logic [2:0] d;
  logic [7:0] y;
endinterface