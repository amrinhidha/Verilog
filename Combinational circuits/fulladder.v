// Gate level
module fulladder(a,b,cin,s,cout);
  input a,b,cin;
  output s,cout;
  wire d,e,f;
  
  xor(s,a,b,cin);
  and(d,a,b);
  and(e,a,cin);
  and(f,b,cin);
  or(cout,e,f,d);
  
endmodule

// Behavioural
module fulladder(a,b,cin,s,cout);
  input a,b,cin;
  output reg s,cout;
  
  always@(*)
    begin
      s=a^b^cin;
      cout=(a&b)||(a&cin)||(b&cin);
    end
endmodule

//Data flow
module fulladder(a,b,cin,s,cout);
  input a,b,cin;
  output s,cout;
  
  assign s=a^b^cin;
  assign cout = (a&b)||(a&cin)||(b&cin);
endmodule

// Testbench
module fulladder_tb;
  reg a,b,cin;
  wire s,cout;
  fulladder1 dut(a,b,cin,s,cout);
  initial
    begin
      
      a=0; b=0; cin=0;
      #3 a=0; b=0; cin=1;
      #3 a=0; b=1; cin=0;
      #3 a=0; b=1; cin=1;
      #3 a=1; b=0; cin=0;
      #3 a=1; b=0; cin=1;
      #3 a=1; b=1; cin=0;
      #3 a=1; b=1; cin=1;
      #3 $finish;
      
    end
  always@(a,b,cin)
    $strobe("time= %0t, a=%b, b=%b, cin=%b, s=%b, cout=%b", $time,a,b,cin,s,cout);
endmodule
     
      

// Full adder using halfadder and its testbench
module halfadder(s,c,a,b);
  input a,b;
  output s,c;
  assign s=a^b;
  assign c=a&b;
endmodule

module fulladder(sum,cout,in1,in2,cin);
  input in1,in2,cin;
  output sum,cout;
  wire in1,in2,cin;
  wire i1,i2,i3;
  
  halfadder h1(i1,i2,in1,in2);
  halfadder h2(sum,i3,i1,cin);
 assign cout=i3||i2;
endmodule

module tb;
  wire sum, cout;
  reg in1, in2, cin;
  fulladder dut(sum, cout, in1, in2, cin);
  initial begin
    $monitor("in1=%b,in2=%b,cin=%b,sum=%b,cout=%b",in1,in2,cin,sum,cout);
         {in1,in2,cin}=3'b000;
    #10  {in1,in2,cin}=3'b001;
    #10  {in1,in2,cin}=3'b011;
    #10  {in1,in2,cin}=3'b101;
    #10  {in1,in2,cin}=3'b111;
    #10  {in1,in2,cin}=3'b110;
  end
  initial begin
    $dumpvars(1);
    $dumpfile("dump.vcd");
  end
endmodule
  



  

