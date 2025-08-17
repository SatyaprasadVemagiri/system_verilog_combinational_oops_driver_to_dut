//testbench code
class generator;
  mailbox mbox;
  task run();
    bit[3:0]data;
    for(int i=0;i<4;i++)
      begin
        data[3:0]=$urandom;
        mbox.put(data);
        $display("generated data : %0b",data);
      end
  endtask
endclass

class driver;
  mailbox mbox;
  virtual inter vif;
  task run();
    bit [3:0]data;
    forever
      begin
    	mbox.get(data);
        $display("received data : %0b",data);
        vif.i=data;
        vif.sel=$urandom;
        #10;
        $display("input data : %0b |  select line : %0b  |   output : %0b  ",vif.i,vif.sel,vif.y);
      end
  endtask
endclass


module tb;
  inter if2();
  mux4_1 dut(if2);

  generator gen;
  driver driv;
  mailbox mbox;

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;

    gen = new();
    driv = new();
    mbox = new();

    gen.mbox = mbox;
    driv.mbox = mbox;
    driv.vif  = if2;

    fork
      gen.run();
      driv.run();
    join

    #2 $finish;
  end
endmodule
