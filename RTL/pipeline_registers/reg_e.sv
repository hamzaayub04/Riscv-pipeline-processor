module reg_e( 
    input  logic clk, reset, clearE, 
    input  logic RegWriteD, MemWriteD, JumpD, BranchD, 
ALUSrcD, BranchDEQ, BranchDNE, BranchDLT, 
BranchDGEQ, 
    input  logic [1:0]  ResultSrcD, 
    input  logic [2:0]  ALUControlD, 
    input  logic [31:0] RD1D, RD2D, PCD, PCPlus4D, 
ImmExtD, 
    input  logic [4:0]  RdD, RS1D, RS2D, 
 
    output logic RegWriteE, MemWriteE, JumpE, BranchE, 
ALUSrcE, BranchEEQ, BranchENE, BranchELT, 
BranchEGEQ, 
    output logic [1:0]  ResultSrcE, 
    output logic [2:0]  ALUControlE, 
    output logic [31:0] RD1E, RD2E, PCE, PCPlus4E, 
ImmExtE, 
    output logic [4:0]  RdE, RS1E, RS2E 
); 
    always_ff @(posedge clk or posedge reset) begin 
        if (reset) begin 
            {RegWriteE, MemWriteE, JumpE, BranchE, 
BranchEEQ, BranchENE, BranchELT, BranchEGEQ, 
ALUSrcE, 
             ResultSrcE, ALUControlE, 
             RD1E, RD2E, RdE, RS1E, RS2E, PCE, PCPlus4E, 
ImmExtE} <= '0; 
        end  
 else if (clearE) begin 
            {RegWriteE, MemWriteE, JumpE, BranchE, 
BranchEEQ, BranchENE, BranchELT, BranchEGEQ, 
ALUSrcE, 
             ResultSrcE, ALUControlE, 
             RD1E, RD2E, RdE, RS1E, RS2E, PCE, PCPlus4E, 
ImmExtE} <= '0; 
 end 
 else begin 
            RegWriteE   <= RegWriteD; 
            MemWriteE   <= MemWriteD; 
            JumpE       <= JumpD; 
            BranchE     <= BranchD; 
            BranchEEQ   <= BranchDEQ; 
            BranchENE   <= BranchDNE; 
            BranchELT   <= BranchDLT; 
            BranchEGEQ  <= BranchDGEQ;      
            ALUSrcE     <= ALUSrcD; 
            ResultSrcE  <= ResultSrcD; 
            ALUControlE <= ALUControlD; 
            RD1E        <= RD1D; 
            RD2E        <= RD2D; 
            RdE         <= RdD; 
            RS1E        <= RS1D;     
            RS2E        <= RS2D; 
            PCE         <= PCD; 
            PCPlus4E    <= PCPlus4D; 
            ImmExtE     <= ImmExtD; 
        end 
    end 
endmodule 