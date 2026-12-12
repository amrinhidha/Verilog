// Synchronous
module t_ff( y, input rst, input clk, input t);
  input rst, clk,t;
  output reg y;
  always @ (posedge clk)
    begin
      if (rst)
        y<=0;
      else if(t==0)
        y<=y;
      else 
        y<=~y;
    end
endmodule



//Testbench
module t_ff_tb;
  reg rst, clk, t;
  wire y;
  t_ff dut (y,rst,clk,t);
  initial
    begin
      rst=1; clk=0;
      #10 rst=0; t=1;
      #10 t=0;
    
      #50 $finish;
      
    end
  always #5 clk = ~clk;
 initial begin
    $dumpvars(1);
    $dumpfile("dump.vcd");
  end
  always@(posedge clk)
    $strobe ("time= %0t,t=%b, y=%b, rst=%b", $time,t,y,rst);
endmodule 
      
