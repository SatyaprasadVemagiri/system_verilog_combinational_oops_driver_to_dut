// Generator Class
class generator;
  mailbox mbx;
  task run();
    bit [3:0] data;
    data = 4'b1100;
    mbx.put(data);
    $display("Generator data : %0b", data);
  endtask
endclass


// Driver Class
class driver;
  mailbox mbx;
  virtual inter if3;
  task run();
    bit [3:0] temp;
    mbx.get(temp);
    $display("Received data : %0b", temp);
    if3.I = temp;
    #10;
    $display("input = %0b, output = %0b", if3.I, if3.Y);
  endtask
endclass


// Testbench
module tb;
  inter if2();
  priority_encoder_4to2 dut (
    .I(if2.I),
    .Y(if2.Y),
    .V(if2.V)
  );

  generator gen;
  driver div;
  mailbox mbx;
  
  initial begin
    $dumpfile("dump.vcd"); 
    $dumpvars;

    gen = new();
    div = new();
    mbx = new();

    gen.mbx = mbx;
    div.mbx = mbx;
    div.if3 = if2;
    
    fork
      gen.run();
      div.run();
    join
  end
endmodule
