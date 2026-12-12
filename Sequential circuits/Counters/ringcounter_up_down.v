module ringcounter1(clk,rst,m,q,qnot);
  input clk,rst,m;
  output reg[3:0]q,qnot;
  
  always @(posedge clk)
    begin
    if (rst)
      q <= 4'b0001;
      
      else if(m==0)
       
        q <= {q[2:0],q[3]};
      else if (m==1)
        q<={q[0], q[3:1]};
     
      end
endmodule
  
  // Testbench
module ringcounter_tb;
  reg clk,rst,m;
  wire [3:0]q,qnot;
  ringcounter1 dut(clk,rst,m,q,qnot);
  initial
  begin
    clk = 0;
     rst = 1;
    #2 rst = 0;
    #5 m=0;
    #10 m=1;
  
   
    #25 $finish;
    
  end
  always #1 clk = ~clk;
  initial
    begin
       $dumpfile("dump.vcd");
       $dumpvars(1);
   
    end
  always @(posedge clk)
    begin
      $display(" time= %0t,clk=%b, q=%b", $time,clk,q);
    end
endmodule
  
    
  
    
    
