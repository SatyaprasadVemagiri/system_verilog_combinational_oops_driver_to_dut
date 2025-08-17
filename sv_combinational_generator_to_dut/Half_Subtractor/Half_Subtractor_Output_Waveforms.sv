// Generator
class generator;
  mailbox mbx;
  task run();
    for (int i = 0; i < 4; i++) begin
      mbx.put(i);
      $display("Generator data : %0d", i);
    end
  endtask
endclass

// Driver
class driver;
  mailbox mbx;
  virtual if1 if3;
  task run();
    int data;
    for (int i = 0; i < 4; i++) begin
      mbx.get(data);
      $display("Received data : %0d", data[1:0]);

      if3.a = data[1];
      if3.b = data[0];
      #1; // allow DUT to compute
      
      $display("a=%b, b=%b => difference=%b, borrow=%b",
               if3.a, if3.b, if3.difference, if3.borrow);
    end
  endtask
endclass

// Testbench
module tb;
  if1 if4();
  half_subtractor dut(if4);
  
  generator gen;
  driver drv;
  mailbox mbx;
  
  initial begin
    gen = new();
    drv = new();
    mbx = new();
    gen.mbx = mbx;
    drv.mbx = mbx;
    drv.if3 = if4;

    fork
      gen.run();
      drv.run();
    join
    
    $finish; // end simulation
  end

  initial begin
    $dumpfile("dump.vcd"); 
    $dumpvars;
  end
endmodule
