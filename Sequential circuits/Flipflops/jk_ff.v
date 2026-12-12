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
