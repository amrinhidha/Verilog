module d_ff(d,clk,rst,q,qnot);
  input d,clk,rst;
  output reg q;
  output wire qnot;
  assign qnot=~q;
  always@(negedge clk or posedge rst)
    begin
    if(rst)
      q<=0;
       
      else 
      q<=d;
      
  end
endmodule
 module rcc_down(clk,rst,q,qnot);
  input clk,rst;
  output wire [3:0]q,qnot;
  
  d_ff d1(qnot[0], clk,rst, q[0],qnot[0]);
  d_ff d2(qnot[1], qnot[0],rst, q[1],qnot[1]);
  d_ff d3(qnot[2], qnot[1],rst, q[2],qnot[2]);
  d_ff d4(qnot[3], qnot[2],rst, q[3],qnot[3]);
  
endmodule

//Testbench
module rcc_down_tb;
  reg clk,rst;
  wire [3:0]q,qnot;
  rcc dut(clk,rst,q,qnot);
  initial
  begin
    clk = 0;
    rst = 1;
    #3 rst = 0;
   
    #30 $finish;
    
  end
  always #1 clk = ~clk;
  initial
    begin
       $dumpfile("dump.vcd");
       $dumpvars(1);
   
    end
  always @(negedge clk)

    $strobe("time = %0t, rst=%b, count=%d (%b)", $time, rst, q, q);
endmodule
    begin
      $display("clk=%b, q=%b", clk,q);
    end
endmodule
  
