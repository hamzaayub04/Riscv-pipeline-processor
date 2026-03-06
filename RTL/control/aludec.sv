module aludec( 
    input  logic       opb5, 
    input  logic [2:0] funct3, 
    input  logic       funct7b5, 
    input  logic [1:0] ALUOp, 
    output logic [2:0] ALUControlD, 
    output logic BranchDEQ, BranchDNE, BranchDLT, 
BranchDGEQ 
); 
    logic RtypeSub; 
    assign RtypeSub = funct7b5 & opb5; 
    always_comb begin 
        ALUControlD = 3'b000; 
        BranchDEQ   = 1'b0; 
        BranchDNE   = 1'b0; 
        BranchDLT   = 1'b0; 
        BranchDGEQ  = 1'b0; 
        case (ALUOp) 
            2'b00: begin 
                ALUControlD = 3'b000;   // ADD 
            end 
            2'b01: begin 
                case (funct3) 
                    3'b000: begin  // BEQ 
                        ALUControlD = 3'b001;   // SUB 
                        BranchDEQ   = 1'b1; 
                    end 
                    3'b001: begin   // BNE 
                        ALUControlD = 3'b001;   // SUB 
                        BranchDNE   = 1'b1; 
                    end 
                    3'b100: begin   // BLT 
                        ALUControlD = 3'b101;   // SLT compare 
                        BranchDLT   = 1'b1; 
                    end 
                    3'b101: begin   // BGE 
                        ALUControlD = 3'b101;   // SLT compare 
                        BranchDGEQ  = 1'b1; 
                    end 
                endcase 
            end 
            2'b10: begin 
                case (funct3) 
                    3'b000: ALUControlD = (RtypeSub) ? 3'b001 : 
3'b000; 
                    3'b010: ALUControlD = 3'b101;  // SLT 
                    3'b110: ALUControlD = 3'b011;  // OR 
                    3'b111: ALUControlD = 3'b010;  // AND 
                endcase 
            end 
        endcase 
    end 
endmodule