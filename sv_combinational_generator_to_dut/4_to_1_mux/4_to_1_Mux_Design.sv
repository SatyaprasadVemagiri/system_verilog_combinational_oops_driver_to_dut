module mux4_1(inter if1);
  always @(*)
    begin
      case(if1.sel)
        2'b00:if1.y=if1.i[0];
        2'b01:if1.y=if1.i[1];
        2'b10:if1.y=if1.i[2];
        2'b11:if1.y=if1.i[3];
        default:if1.y=1'b0;
      endcase
    end
endmodule

//interface code
interface inter;
  logic [3:0]i;
  logic [1:0]sel;
  logic y;
endinterface