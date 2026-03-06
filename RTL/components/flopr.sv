module flopr #(parameter WIDTH = 32)( 
    input  logic             clk, reset, en,   
    input  logic [WIDTH-1:0] PCNextF, 
    output logic [WIDTH-1:0] PCF 
); 
    always_ff @(posedge clk or posedge reset) begin 
        if (reset) 
            PCF <= '0; 
        else if (en) 
            PCF <= PCF;    // Stall 
        else 
            PCF <= PCNextF;      
    end 
endmodule 
 