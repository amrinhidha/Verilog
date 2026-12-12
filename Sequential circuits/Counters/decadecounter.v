module decade_counter (clk,rst,q);
  input clk,rst;
  output reg [3:0]q;
 
  always@(posedge clk)
    
    begin
    if (rst)
      q <= 4'b0000;
      
      else if (q==4'b1001)
        q<= 4'b0000;
      else
        q<=q+4'b0001;
  
    end

endmodule

//Testbench

module decade_counter_tb;
  reg clk,rst;
  wire [3:0]q;
  decade_counter dut(clk,rst,q);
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
  
    
  
    
      
      
