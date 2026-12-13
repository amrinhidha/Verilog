module gray_to_bin(g,b);
  input [3:0]g;
  output [3:0]b;
  assign b[3]=g[3];
  assign b[2]=g[3]^g[2];
  assign b[1]=b[2]^g[1];
  assign b[0]=b[1]^g[0];

endmodule

// Testbench
module bin_to_gray_tb;
  reg [3:0]g;
  wire [3:0]b;
  
  gray_to_bin dut(g,b);
  initial begin
    g = 4'b0000;
        #3 g = 4'b0001;
        #3 g = 4'b0010;
        #3 g = 4'b0011;
        #3 g = 4'b0100;
        #3 g = 4'b0101;
        #3 g = 4'b0111;
        #3 g = 4'b1000;
        #3 g = 4'b1001;
        #3 g = 4'b1011;
        #3 g = 4'b1111;
    
     #3 $finish;

 
  end
  always @(g)
    $strobe ("time=%0t, g=%b, b=%b", $time,g,b);
    
endmodule
