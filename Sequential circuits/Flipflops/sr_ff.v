module sr_ff(s,r,clk,rst,q,qnot);
input s,r,rst,clk;
output reg q;
output qnot;
assign qnot = ~q;


always@(posedge clk)
begin
if (rst)
q<=0;
  else if (s==0&& r==0)
q<=q;
  else if (s==0&&r==1)
q<=1'b0;
  else if (s==1&&r==0)
q<=1'b1;

end
endmodule

// Testbench

module sr_ff_tb;
reg s,r,clk,rst;
wire q,qnot;
  sr_ff dut(s,r,clk,rst,q,qnot);

initial begin

rst=1; clk=0;
#3 rst = 0;
#4 s=0; r=0;
#5 s=0; r=1;
#6 s=1; r=0;


#4 $finish;
end

always #1 clk=~clk;

always @(posedge clk)

  $strobe("time = %0t, s=%b, r=%b, q=%b", $time,s,r,q);

initial begin
  $fsdbDumpfile("wave3.fsdb");
  $fsdbDumpvars(0,sr_ff_tb);
end

endmodule
