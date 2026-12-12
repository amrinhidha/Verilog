module encoder(a1,a0,y0,y1,y2,y3);
  input y0,y1,y2,y3;
  output a1,a0;
  
  assign a1=y3||y2;
  assign a0= y3||y1;
  
  endmodule;

//Encoder using mux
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

module encoder(a1,a0,y0,y1,y2,y3);
  input y0,y1,y2,y3;
  output a1,a0;
  
  mux m1(y1,1'b1, y3,a0);
  mux m2(y2,1'b1, y3,a1);
  
endmodule
  

//Testbench
module encoder_tb;
  reg y0,y1,y2,y3;
  wire a0,a1;
  encoder dut(a1,a0,y0,y1,y2,y3);
  initial
    begin
      y0=1; y1=0; y2=0; y3=0;
      #3 y0=0; y1=1; y2=0; y3=0;
     #3 y0=0; y1=0; y2=1; y3=0;
      #3 y0=0; y1=0; y2=0; y3=1;
    end
  always@(*)
    begin
      $display("a1=%b, a0=%b", a1,a0);
    end
endmodule
