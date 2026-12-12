// Decoder using mux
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

module decoder(y0,y1,y2,y3,a0,a1);
  input a0,a1;
  output y0,y1,y2,y3;
  
  mux m1(1'b0, ~a1, ~a0, y0);
  mux m2(a0, 1'b0,  a1, y1);
  mux m3(a1, 1'b0, ~a0, y2);
  mux m4(1'b0, a0, a1, y3);
  
endmodule
// Testbench
module decoder_tb;
  reg a0,a1;
  wire  y0,y1,y2,y3;
  decoder dut (y0,y1,y2,y3,a0,a1);
  initial
    begin
          a1=0; a0=0;
      #3  a1=0; a0=1;
       #3 a1=1; a0=0;
       #3 a1=1; a0=1;
       #4 $finish;
    end
  always@(*)
    $display ("y0=%b,y1=%b,y2=%b,y3=%b",y0,y1,y2,y3 );
endmodule
