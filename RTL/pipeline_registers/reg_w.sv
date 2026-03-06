module reg_w( 
    input  logic clk, reset, 
    input  logic RegWriteM, 
    input  logic [1:0]  ResultSrcM, 
    input  logic [31:0] ALUResultM, 
    input  logic [31:0] ReadDataM, 
    input  logic [31:0] PCPlus4M, 
    input  logic [4:0] RdM, 
 
    output  logic RegWriteW, 
    output  logic [1:0]  ResultSrcW, 
    output  logic [31:0] ALUResultW, 
    output  logic [31:0] ReadDataW, 
    output  logic [31:0] PCPlus4W, 
    output  logic [4:0] RdW ); 
    always_ff @(posedge clk or posedge reset) begin 
        if (reset) 
            {RegWriteW, ResultSrcW, ALUResultW, 
ReadDataW, PCPlus4W, RdW} <= '0; 
        else 
            {RegWriteW, ResultSrcW, ALUResultW, 
ReadDataW, PCPlus4W, RdW} 
                <= {RegWriteM, ResultSrcM, ALUResultM, 
ReadDataM, PCPlus4M, RdM}; 
    end 
endmodule