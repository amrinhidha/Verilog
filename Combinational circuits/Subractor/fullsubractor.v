module fullsubractor(a,b,bin,diff,bout);
  input a,b,bin;
  output diff,bout;
  assign diff= a^b^bin;
  assign bout = (~a&b)|(~a&bin)|(b&bin);
endmodule

//Testbench
module fullsubractor_tb;
reg a,b,bin;
wire diff, bout;
fullsubractor dut(a,b,bin,diff,bout);
  
  initial begin

  a=0; b=0; bin=0;
      #3 a=0; b=0; bin=1;
      #3 a=0; b=1; bin=0;
      #3 a=0; b=1; bin=1;
      #3 a=1; b=0; bin=0;
      #3 a=1; b=0; bin=1;
      #3 a=1; b=1; bin=0;
      #3 a=1; b=1; bin=1;
      #3 $finish;
      
    end
  always@(a,b,bin)
    $strobe("time= %0t, a=%b, b=%b, bin=%b, diff=%b, bout=%b", $time,a,b,bin,diff,bout);
endmodule
