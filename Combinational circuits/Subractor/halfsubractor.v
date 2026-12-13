module halfsubractor(a,b,diff,bout);
  input a,b;
  output diff, bout;
  assign diff=a^b;
  assign bout= ~a&b;
endmodule

//Testbench
module hafsubractor_tb;
  reg a,b;
  wire diff,bout;
  halfsubractor dut(a,b,diff,bout);
  
  initial begin
  a=0; b=0;
 #3 a=0; b=1;
 #3 a=1; b=0;
 #3 a=1; b=1;
  
  end
  always @(a,b)
    $strobe ("time =%0t, a=%b, b=%b,diff=%b,bout=%b",$time,a,b,diff,bout);
             
  endmodule
             
  
  
