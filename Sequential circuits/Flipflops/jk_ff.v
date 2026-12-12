module jk_ff(j,k,clk,rst,q,qnot);
input j,k,rst,clk;
output reg q;
output qnot;
assign qnot = ~q;


always@(posedge clk)
begin
if (rst)
q<=0;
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

// Testbench

module jk_ff_tb;
reg j,k,clk,rst;
wire q,qnot;
jk_ff dut(j,k,clk,rst,q,qnot);

initial begin

rst=1; clk=0;
#3 rst = 0;
#4 j=0; k=0;
#5 j=0; k=1;
#6 j=1; k=0;
#7 j=1; k=1;

#4 $finish;
end

always #1 clk=~clk;

always @(posedge clk)

$strobe("time = %0t, j=%b, k=%b, q=%b", $time,j,k,q);

initial begin
$fsdbDumpfile("wave2.fsdb");
$fsdbDumpvars(0,jk_ff_tb);
end

endmodule



