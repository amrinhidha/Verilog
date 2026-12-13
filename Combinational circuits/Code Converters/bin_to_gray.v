module bin_to_gray(b,g);
  input [3:0]b;
  output [3:0]g;
  assign g[3]=b[3];
  assign g[2]=b[3]^b[2];
  assign g[1]=b[2]^b[1];
  assign g[0]=b[1]^b[0];

endmodule

// Testbench
module bin_to_gray_tb;
 reg [3:0]b;
wire [3:0]g;
  
  bin_to_gray dut(b,g);
  initial begin
    b = 4'b0000;
        #3 b = 4'b0001;
        #3 b = 4'b0010;
        #3 b = 4'b0011;
        #3 b = 4'b0100;
        #3 b = 4'b0101;
        #3 b = 4'b0111;
        #3 b = 4'b1000;
        #3 b = 4'b1001;
        #3 b = 4'b1011;
        #3 b = 4'b1111;
    
     #3 $finish;

 
  end
  always @(b)
    $strobe ("time=%0t, b=%b, g=%b", $time,b,g);
    
endmodule
