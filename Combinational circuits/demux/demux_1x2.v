module demux_1x2(a,s,c,d);
  input a,s;
  output reg c,d;
  
  always@(*)
    if (s==0)
      begin
      c=a;
  d=1'b0;
      end
  else
    begin
    d=a;
  c=1'b0;
    end
endmodule

//Testbench


module demux_tb;
  reg a,s;
  wire c,d;
  demux_1x2 dut(a,s,c,d);
  initial
    begin
      a=1;
      s=0;
      #3 s=1;
      #3 $finish;
    end
  always@(s)
    $strobe("time =%0t, s=%b, c=%b, d=%b", $time , s,c,d);
endmodule



