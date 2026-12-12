
module priorityencoder(a1,a0,y0,y1,y2,y3);
  input y0,y1,y2,y3;
  output a1,a0;
  
  assign a1=y3|y2;
  assign a0= y3|((~y2)&y1);
  
  endmodule

// Testbench
module encoder_tb;
  reg y0,y1,y2,y3;
  wire a0,a1;
  priorityencoder dut(a1,a0,y0,y1,y2,y3);
  initial
    begin
         y0=1; y1=1; y2=0; y3=0;
      #3 y0=0; y1=1; y2=0; y3=0;
      #3 y0=0; y1=0; y2=1; y3=0;
      #3 y0=1; y1=0; y2=0; y3=1;
    end
  always@(y0,y1,y2,y3)
    begin
      $strobe("a1=%b, a0=%b", a1,a0);
    end
endmodule
