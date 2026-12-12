// Dataflow 
module halfadder(a,b,s,c);
  input a,b;
  output s,c;
  wire a,b,s,c;
  assign s=a^b;
  assign c=a&b;
endmodule

// Gatelevel
module halfadder(a,b,s,c);
  input a,b;
  output s,c;
  and(c,a,b);
  xor(s,a,b);
endmodule

//behavioural
module halfadder(a,b,s,c);
  input a,b;
  output s,c;
  wire a,b;
  reg s,c;
  
 always@(a,b)
    begin
      s=a^b;
      c=a&&b;
    end
endmodule


// Testbench
module halfadder_tb;
  reg a,b;
  wire s,c;
  halfadder dut(a,b,s,c);
  initial
    begin
      a=0; b=0;
     #4 a=0; b=1;
     #4 a=1; b=0;
     #4 a=1; b=1;
     #4 $finish;
    end
  always@(a,b)
  $display("time=%0t, a=%b, b=%b, s=%b, c=%b", $time,a,b,s,c);
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(1);
  end
endmodule
