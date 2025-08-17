//Testbench code
class generator;
  mailbox mbox;
  task run();
    bit[7:0]data;
    bit[7:0]data2;
    for(int i=0;i<4;i++)
      begin
        data[7:0]=$urandom;
        data2[7:0]=$urandom;
        mbox.put(data);
        mbox.put(data2);
        $display("generated data for a : %0b",data);
        $display("generated data for b: %0b",data2);
      end
  endtask
endclass

class driver;
  mailbox mbox;
  virtual inter vif;
  task run();
    bit [7:0]data;
    bit [7:0]data2;
    forever
      begin
    	mbox.get(data);
        mbox.get(data2);
        $display("received data for a: %0b",data);
        $display("received data for b: %0b",data2);
        vif.a=data;
        vif.b=data2;
        #10;
        $display("input data a: %0b | input data b: %0b  |   euqal : %0b | greater : %0b | less : %0b  ",vif.a,vif.b,vif.equal,vif.greater,vif.less);
      end
  endtask
endclass

module tb;
  inter if2();
  comparator dut(.a(if2.a),.b(if2.b),.equal(if2.equal),.greater(if2.greater),.less(if2.less));
  
  generator gen;
  driver driv;
  mailbox mbox;
  
  initial 
    begin
      $dumpfile("dump.vcd");
      $dumpvars;
      
      gen = new();
      driv = new();
      mbox = new();
      
      gen.mbox=mbox;
      driv.mbox=mbox;
      
      driv.vif=if2;
      
      fork
        gen.run();
        driv.run();
      join
      #200;
      $finish;
    end
endmodule
