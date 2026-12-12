// Behavioural 
module mux_4x1(s0,s1,a,b,c,d,y);
  input s0,s1;
  input reg[1:0]a,b,c,d;
  
  output reg [1:0]y;
  
  always@(*)
    begin
      if (s1==0&&s0==0)
        y=a;
     else if (s1==0&&s0==1)
        y=b;
      else if (s1==1&&s0==0)
        y=c;
      else
        y=d;
    end
endmodule

// Dataflow
module mux_4x1(s0,s1,a,b,c,d,y);
  input s0,s1;
  input a,b,c,d;
  wire y1,y2;
  output y;
 assign y=s1?y2:y1;
  assign y1=s0?b:a;
  assign y2=s0?d:c;
endmodule

  
//Testbench
module mux_4x1_tb;
  reg s0,s1;
  reg [1:0]a,b,c,d;
  
  wire [1:0]y;
  mux_4x1 dut(s0,s1,a,b,c,d,y);
    initial
      begin
        
        a=2'b00;
        b=2'b01;
        c=2'b10;
        d=2'b11;
        
         s1=0; s0=0;
        #3 s1=0; s0=1;
        #3 s1=1; s0=0;
        #3 s1=1; s0=1;
        #3 $finish;
        
      end
    always@(s0,s1)
      $strobe("time =%0t, s1=%b, s0=%b, y=%b",$time, s1,s0,y);
  endmodule
           
