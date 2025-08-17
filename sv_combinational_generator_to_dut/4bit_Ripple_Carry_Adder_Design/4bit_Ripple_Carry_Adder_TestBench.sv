// Generator code
class generator;
  mailbox mbx;
  int i;
  task run();
    bit [3:0] temp;
    bit [3:0] temp2;
    for (i = 0; i < 8; i++) begin
      temp  = $urandom_range(0,15);
      temp2 = $urandom_range(0,15);
      mbx.put(temp);
      mbx.put(temp2);
      $display("Generator data : A=%0b, B=%0b", temp, temp2);
    end
  endtask
endclass

// Driver code
class driver;
  mailbox mbx;
  virtual if1 if2;
  task run();
    bit [3:0] data;
    bit [3:0] data2;
    for (int i = 0; i < 8; i++) begin
      mbx.get(data);
      mbx.get(data2);
      $display("Received data : A=%0b, B=%0b", data, data2);

      if2.A   = data;
      if2.B   = data2;
      if2.Cin = 0;

      #10;
      $display("DUT: A=%b, B=%b, Cin=%b => Sum=%b, Cout=%b",if2.A, if2.B, if2.Cin, if2.Sum, if2.Cout);
    end
  endtask
endclass

// Testbench code
module tb;
  if1 if3();
  ripple_carry_adder dut (.A(if3.A), .B(if3.B), .Cin(if3.Cin),.Sum(if3.Sum), .Cout(if3.Cout));

  generator gen;
  driver drv;
  mailbox mbx;
  
  initial begin
    gen = new();
    drv = new();
    mbx = new();
    gen.mbx = mbx;
    drv.mbx = mbx;
    drv.if2 = if3;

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
  initial begin
  $dumpfile("dump.vcd");
  $dumpvars(0, tb);
end

endmodule