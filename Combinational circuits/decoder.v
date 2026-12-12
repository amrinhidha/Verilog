module decoder(y0,y1,y2,y3,a0,a1);
  input a0,a1;
  output y0,y1,y2,y3;
  
  assign y0 = (!a0) && (!a1);
  assign y1 = (a0) && (!a1);
  assign y2 = (!a0) && (a1);
  assign y3 = (a0) && (a1);
  
endmodule

  //Testbench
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
