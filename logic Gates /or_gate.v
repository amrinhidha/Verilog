// Or Gate
module orlogic(A,B,C);
  input A,B;
  output C;
  assign C=A||B;
endmodule

// Or gate testbench

module orlogic_tb;
  reg a,b;
  wire c;
  
  orlogic dut(a,b,c);
  initial
    begin
      a=0; b=0;
    #4  a=0; b=1;
    #4  a=1; b=0;
    #4  a=1; b=1;
    #5 $finish;
    end
  always@(a,b)
    $display("time = %0t, a=%b,b=%b,c=%b", $time,a,b,c);
endmodule
  
