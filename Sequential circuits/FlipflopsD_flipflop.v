// Synchronous
module d_ff(output reg y, input rst, input clk, input d);
  always @ (posedge clk)
    begin
      if (rst)
        y<=0;
      else
        y<=d;
    end
endmodule

//Asynchronous
module d_ff(d,clk,rst,y);
  input d,clk,rst;
  output reg y;
  always@( posedge rst, posedge clk)
    begin
      if(rst)
      y<=0;
      else 
      y<=d;
  end
endmodule

// Gate level
module d_ff(d,clk,rst,i3);
  input d,clk,rst;
  output  i3;
  wire d1,i1,i2,i3,i4;
  
  not(d1,d);
  nand(i1,d,clk);
  nand(i2,d1,clk);
  nand(i3,i1,i4);
  nand(i4,i3,i2);

endmodule



//Testbench
module d_ff_tb;
  reg rst, clk, d;
  wire y;
  d_ff(y,rst,clk,d);
  initial
    begin
      rst=1; clk=0;
      #10 rst=0; d=1;
      #10 d=0;
    
      #50 $finish;
      
    end
  always #5 clk = ~clk;
 initial begin
    $dumpvars(1);
    $dumpfile("dump.vcd");
  end
  always@(posedge clk)
    $display ("time= %0t,d=%b, y=%b, rst=%b", $time,d,y,rst);
endmodule 
      

