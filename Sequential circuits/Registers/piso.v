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
module piso(a,clk,rst,q)
  wire m,a,b,c;
  
  
