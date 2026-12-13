module bcd_to_xs3(bcd,xs3);
  input [3:0]bcd;
  output [3:0]xs3;
  
  assign xs3 = bcd + 4'b0011;
  
endmodule

//Testbench
module bcd_to_xs3_tb;
 reg [3:0]bcd;
  wire [3:0]xs3;
   bcd_to_xs3 dut(bcd,xs3);
    initial begin
       bcd = 4'b0000;
        #3 bcd = 4'b0001;
        #3 bcd = 4'b0010;
        #3 bcd = 4'b0011;
        #3 bcd = 4'b0100;
        #3 bcd = 4'b0101;
        #3 bcd = 4'b0111;
        #3 bcd = 4'b1000;
       
    
     #3 $finish;
    end
    
  always @ (bcd)
    $strobe ("time=%0t,bcd=%b,xs3=%b", $time,bcd,xs3);
      
      endmodule
      
      
