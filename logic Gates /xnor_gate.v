// Xnor Gate
module xnorlogic(A,B,C);
  input A,B;
  output C;
  assign C= ~(A^B);
endmodule

// Xnor gate testbench
module xnorlogic_tb;
  reg a,b;
  wire c;
  
  xnorlogic dut(a,b,c);
    initial
      begin 
        a=0; b=0;
     #3 a=0; b=1;
     #3 a=1; b=0;
     #3 a=1; b=1;
     #4 $finish;
      end
    always@(a,b)
      $display ("time= %0t, a=%b, b=%b, c=%b", $time,a,b,c);
endmodule
        
