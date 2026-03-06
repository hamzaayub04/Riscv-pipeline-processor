module reg_m( 
    input  logic clk, reset, 
    input  logic RegWriteE, MemWriteE, 
    input  logic [1:0]  ResultSrcE, 
    input  logic [31:0] ALUResultE, 
    input  logic [31:0] WriteDataE, PCPlus4E, 
    input  logic [4:0]  RdE, 
 
    output logic RegWriteM, MemWriteM, 
    output logic [1:0]  ResultSrcM, 
    output logic [31:0] ALUResultM, 
    output logic [31:0] WriteDataM, PCPlus4M, 
    output logic [4:0]  RdM 
); 
    always_ff @(posedge clk or posedge reset) begin 
        if (reset) begin 
            {RegWriteM, MemWriteM, ResultSrcM, 
             ALUResultM, WriteDataM, PCPlus4M, RdM} <= 
'0; 
        end else begin 
            RegWriteM   <= RegWriteE; 
            MemWriteM   <= MemWriteE; 
            ResultSrcM  <= ResultSrcE; 
            ALUResultM  <= ALUResultE; 
            WriteDataM  <= WriteDataE; 
            PCPlus4M    <= PCPlus4E; 
            RdM         <= RdE; 
        end 
    end 
endmodule 