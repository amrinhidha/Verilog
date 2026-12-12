// Xor Gate
module xorlogic(A,B,C);
  input A,B;
  output C;
  assign C= A^B;
endmodule

// Xor Gate Testbench
module xorlogic_tb;
  reg a,b;
  wire c;
  
  xorlogic dut(a,b,c);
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
        
