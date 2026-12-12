
//Data Flow
module mux_2x1(a,b,s,y);
  input a,b,s;
  output y;
  
 assign y = s?b:a;
endmodule

//Behavioural
module mux(a,b,s,y);
  input a,b,s;
  output reg y;
  always@(*)
    begin
      if (s==0)
        y=a;
      else
        y=b;
    end
endmodule


  
// Testbench
module mux_2x1_tb;
  reg a,b,s;
  wire y;
  mux_2x1 dut(a,b,s,y);
  initial
    begin
      
      a=0; b=1;
      
      s=0; 
      #3 s=1;
      #3 $finish;
      
    end
  always@(*)
    $strobe ("time =%0t, s=%b , y=%b", $time,s,y);
endmodule
