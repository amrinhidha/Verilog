module jk_ff(j,k,clk,rst,q,qnot);
input j,k,rst,clk;
output reg q;
output qnot;
assign qnot = ~q;


always@(posedge clk)
begin
if (rst)
q<=1'b0;
else if (j==0&&k==0)
q<=q;
else if (j==0&&k==1)
q<=1'b0;
else if (j==1&&k==0)
q<=1'b1;
else if (j==1&&k==1)
q<=~q;

end
endmodule

module sync_counter_down(clk,rst,q,qnot);
  input clk,rst;
  output [3:0]q,qnot;
  
  //module jk_ff(j,k,clk,rst,q,qnot);
  
  jk_ff jk1(1'b1,1'b1,clk,rst,q[0],qnot[0]);
  jk_ff jk2(qnot[0],qnot[0],clk,rst,q[1],qnot[1]);
  jk_ff jk3(qnot[0]&qnot[1],qnot[0]&qnot[1],clk,rst,q[2],qnot[2]);
  jk_ff jk4(qnot[0]&qnot[1]&qnot[2],qnot[0]&qnot[1]&qnot[2],clk,rst,q[3],qnot[3]);  
  endmodule

//Testbench
module sync_counter_down_tb;
  reg clk,rst;
  wire [3:0]q;
  wire [3:0]qnot;
  sync_counter_down dut(clk,rst,q,qnot);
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
  
    
  
    
    
      
