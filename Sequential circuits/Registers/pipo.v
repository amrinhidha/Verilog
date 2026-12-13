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
  
module pipo(a,clk,rst,q);
  input [3:0]a;
  input clk,rst;
  output [3:0]q;

  d_ff d1(clk,rst,a[0],q[0]);
  d_ff d2(clk,rst,a[1],q[1]);
  d_ff d3(clk,rst,a[2],q[2]);
  d_ff d4(clk,rst,a[3],q[3]);

endmodule

// Testbench
module pipo_tb;
  reg [3:0] a;
  reg clk, rst;
  wire [3:0] q;

  pipo dut(a, clk, rst, q);

  initial begin
    clk = 0;
    rst = 1;
    a   = 4'b0000;

    #2 rst = 0; a = 4'b1010;
    #2 a = 4'b1101;
    #2 a = 4'b0110;
    #4 $finish;
  end

  always #1 clk = ~clk;

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, pipo_tb);
  end

  always @(posedge clk) begin
    $strobe("time = %0t, a = %b ,q = %b", $time, a, q);
  end
endmodule
