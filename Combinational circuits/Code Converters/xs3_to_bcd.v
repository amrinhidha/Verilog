module xs3_to_bcd(bcd,xs3);
  output [3:0]bcd;
  input [3:0]xs3;
  
  assign bcd = xs3 - 4'b0011;
  
endmodule

// Testbench
module xs3_to_bcd_tb;
 wire[3:0]bcd;
  reg [3:0]xs3;
   xs3_to_bcd dut(bcd,xs3);
    initial begin
      
         xs3 = 4'b0011;
        #3 xs3 = 4'b0100;
        #3 xs3 = 4'b0101;
        #3 xs3 = 4'b0111;
        #3 xs3 = 4'b1000;
       #3 xs3 = 4'b1001;
        #3 xs3 = 4'b1010;
        #3 xs3 = 4'b1011;
        #3 xs3 = 4'b1100;
      
      
     #3 $finish;
    end
    
  always @ (xs3)
    $strobe ("time=%0t,bcd=%b,xs3=%b", $time,xs3,bcd);
      
      endmodule
      
      
