module alu( 
    input  logic [31:0] SrcAE, SrcBE, 
    input  logic [2:0]  ALUControlE, 
    output logic [31:0] ALUResultE, 
 
    output logic        ZeroE, 
    output logic        LTsignE 
); 
    always_comb begin 
        case (ALUControlE) 
            3'b000: ALUResultE = SrcAE + SrcBE;          // ADD 
            3'b001: ALUResultE = SrcAE - SrcBE;            // SUB 
            3'b010: ALUResultE = SrcAE & SrcBE;          // AND 
            3'b011: ALUResultE = SrcAE | SrcBE;             // OR 
            3'b100: ALUResultE = SrcAE ^ SrcBE;             // XOR 
            3'b101: ALUResultE = ($signed(SrcAE) < 
$signed(SrcBE)); // SLT (signed) 
            3'b110: ALUResultE = SrcAE << SrcBE[4:0];   // SLL 
            3'b111: ALUResultE = SrcAE >> SrcBE[4:0];   // SRL  
            default: ALUResultE = 32'd0; 
        endcase 
    end 
    assign ZeroE = (SrcAE == SrcBE);   
    assign LTsignE = ($signed(SrcAE) < $signed(SrcBE)); 
endmodule 