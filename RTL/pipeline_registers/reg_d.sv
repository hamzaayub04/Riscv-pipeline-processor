module reg_d( 
    input  logic        clk, reset, 
    input  logic        enableD, clearD, 
    input  logic [31:0] PCF, InstrF, PCPlus4F, 
    output logic [31:0] PCD, InstrD, PCPlus4D 
); 
    always_ff @(posedge clk or posedge reset) begin 
        if (reset) begin 
            {PCD, InstrD, PCPlus4D} <= '0; 
        end  
 else if (clearD) begin 
            {PCD, InstrD, PCPlus4D} <= '0; 
        end 
 else if (!enableD) begin 
            PCD       <= PCF; 
            InstrD    <= InstrF; 
            PCPlus4D  <= PCPlus4F; 
        end  
 else if(enableD) begin 
            PCD       <= PCD; 
            InstrD    <= InstrD; 
            PCPlus4D  <= PCPlus4D; 
        end 
    end 
endmodule 
 