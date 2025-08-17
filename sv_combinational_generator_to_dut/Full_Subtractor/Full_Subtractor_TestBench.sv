// Generator
class generator;
  mailbox mbx;
  task run();
    for (int i = 0; i < 8; i++) begin
      mbx.put(i);
      $display("Generator data : %0d", i);
    end
  endtask
endclass

// Driver
class driver;
  mailbox mbx;
  virtual sub f2;
  task run();
    int data;
    for (int i = 0; i < 8; i++) begin
      mbx.get(data);
      $display("Received data : %0d", data[2:0]);

      f2.a = data[2];
      f2.b = data[1];
      f2.c = data[0];
      
      #1; 
      $display("a=%b, b=%b, c=%b => difference=%b, borrow=%b",f2.a, f2.b, f2.c, f2.difference, f2.borrow);
    end
  endtask
endclass

// Testbench
module tb;
  sub f1();
  full_subtractor dut(f1);
  
  generator gen;
  driver drv;
  mailbox mbx;
  
  initial begin
    gen = new();
    drv = new();
    mbx = new();
    gen.mbx = mbx;
    drv.mbx = mbx;
    drv.f2  = f1;

    fork
      gen.run();
      drv.run();
    join
    
    $finish;
  end

  initial begin
    $dumpfile("dump.vcd"); 
    $dumpvars;
  end
endmodule
