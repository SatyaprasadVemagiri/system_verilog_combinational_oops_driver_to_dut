/ Generator
class generator;
  mailbox mbx;
  task run();
    bit [3:0] data;
    data = 4'b0100;
    mbx.put(data);
    $display("Generator data : %0d (bin=%04b)", data, data);
  endtask
endclass


// Driver
class driver;
  mailbox mbx;
  virtual if1 if3;

  task run();
    bit [3:0] temp;

    mbx.get(temp);
    $display("Received data : %0d (bin=%04b)", temp, temp);

    if3.d = temp;
    #1;
    $display("DUT: input=%04b => output=%02b", if3.d, if3.y);
  endtask
endclass

// Testbench
module tb;
  if1 if2();
  encoder4_2 dut (if2);

  generator gen;
  driver    div;
  mailbox   mbx;
  
  initial begin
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

    $finish;
  end

  initial begin
    $dumpfile("dump.vcd"); 
    $dumpvars(0, tb);
  end
endmodule
