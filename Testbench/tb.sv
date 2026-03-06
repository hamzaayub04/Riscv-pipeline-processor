module tb(); 
  logic clk; 
  logic reset; 
  top dut ( 
    .clk(clk), 
    .reset(reset) 
  ); 
  // Clock generation  
  always #5 clk = ~clk; 
  // Reset sequence 
  initial begin 
    clk = 0; 
    reset = 1; 
    #20 reset = 0;           
  end 
  initial begin 
    #7200; 
    $stop; 
  end 
endmodule
