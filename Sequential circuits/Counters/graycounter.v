module gray(clk, rst, q, g);
  input clk, rst;
  output reg [3:0] q; 
  output [3:0] g;

  always @(posedge clk)
    begin
    if (rst)
      q <= 4'b0000;
    else
      q <= q + 1'b1;
  end

  assign g[3] = q[3];
  assign g[2] = q[3] ^ q[2];
  assign g[1] = q[2] ^ q[1];
  assign g[0] = q[1] ^ q[0];
endmodule

// Testbench
module gray_tb;
  reg clk, rst;
  wire [3:0] q, g;

  gray dut(clk, rst, q, g);

  initial begin
    $dumpfile("dump.vcd"); 
    $dumpvars(1);
    
    clk = 0;
    rst = 1;
    #12 rst = 0;
    #35 $finish;
  end

  always #1 clk = ~clk;

  always @(posedge clk)
    $strobe("time=%0t , q=%b ,g=%b", $time, q, g);

endmodule
