//And Gate

module andlogic(A,B,C);
  input A,B;
  output C;
  assign C=A&B;
endmodule

//And Gate Testbench

module andlogic_tb;
  reg a,b;
  wire c;
  andlogic dut(a,b,c);
  initial
    begin
    a=0; b=0;
  #5 a=0; b=1;
  #5 a=1; b=0;
  #5 a=1; b=1;
  #10 $finish;
    end
  always@(a,b)
    $display ( "time = %0t ,a=%b, b=%b, c=%b;",$time,a,b,c);
  
endmodule
