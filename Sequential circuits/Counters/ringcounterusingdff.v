
module d_ff1(d,clk,rst,q,qnot);
  input d,clk,rst;
  output reg q;
  output wire qnot;
  assign qnot=~q;
  always@(posedge clk)
    begin
    if(rst)
      q<=0;
       
      else 
      q<=d;
      
  end
endmodule
module d_ff2(d,clk,rst,q,qnot);
  input d,clk,rst;
  output reg q;
  output wire qnot;
  assign qnot=~q;
  always@(posedge clk)
    begin
      if(rst)
      q<=1'b1;
       
      else 
      q<=d;
      
  end
endmodule


module ringcounter(clk,rst,q,qnot);
  input clk,rst;
  output wire [3:0]q,qnot;
    
    //module d_ff1(d,clk,rst,q,qnot)
  
    d_ff2 d1(q[3], clk, rst, q[0],qnot[0]);
    d_ff1 d2(q[0], clk ,rst, q[1],qnot[1]);
    d_ff1 d3(q[1],clk,rst, q[2],qnot[2]);
    d_ff1 d4(q[2], clk,rst, q[3],qnot[3]);
  
endmodule

//Testbench
module ringcounter_tb;
  reg clk,rst;
  wire [3:0]q,qnot;
  ringcounter1 dut(clk,rst,q,qnot);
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
  always @(posedge clk)
    begin
      $display("clk=%b, q=%b", clk,q);
    end
endmodule
  
    
  
    
    



  
