//Not gate 
module notlogic(A,Y);
  input A;
  output Y;
  assign Y=~A;
endmodule

// Not gate testbench
module notlogic_tb;
  reg a;
  wire y;
  
  notlogic dut(a,y);
  initial 
    begin
      a=0;
     #4 a=1;
      #5 $finish;
      
    end
  always@(a)
    $display ("time= %0t, a=%b, y=%b",$time,a,y);
endmodule
    
