
module ringcounter1(clk,rst,q,qnot);
  input clk,rst;
  output reg[3:0]q,qnot;
  
  always @(posedge clk)
    begin
    if (rst)
      q <= 4'b0001;
    else
      q <= {q[2:0],q[3]};
    end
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
  
    
  
    
    
