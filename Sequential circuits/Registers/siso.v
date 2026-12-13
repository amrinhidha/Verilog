module d_ff(clk,rst,d,q);
  input clk,rst,d;
  output reg q;
  always @ (posedge clk)
    begin
    if(rst)
      q<=0;
  else 
    q<=d;
  end 
endmodule
  
module siso(a,clk,rst,q);
  input a;
  input clk,rst;
  output q;
  wire q0,q1,q2,q3;

  d_ff d1(clk,rst,a,q0);
  d_ff d2(clk,rst,q0,q1);
  d_ff d3(clk,rst,q1,q2);
  d_ff d4(clk,rst,q2,q);

endmodule

// Testbench
module siso_tb;
  reg a,clk,rst;
  wire q;
  siso dut(a,clk,rst,q);
  initial
  begin
    clk = 0;
    rst = 1;
    #2 rst = 0;a=1;
    #2 a=0;
       
    #6 $finish;
    
  end
  always #1 clk = ~clk;
  initial
    begin
       $dumpfile("dump.vcd");
       $dumpvars(1);
   
    end
  always @(posedge clk)
    begin
      $strobe ("time = %0t, q=%b", $time,q);
    end
endmodule
  
    
  
    
    
