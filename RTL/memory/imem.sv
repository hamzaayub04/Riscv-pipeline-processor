module imem( 
    input  logic [31:0] PCF,       // Address 
    output logic [31:0] InstrF     // Instruction output 
); 
    logic [31:0] RAM [63:0];  
initial begin        
$readmemh("$readmemh("programs/Instructions.hex", RAM);", RAM);
    end            
    // Word-aligned read 
    assign InstrF = RAM[PCF[31:2]]; 
endmodule 