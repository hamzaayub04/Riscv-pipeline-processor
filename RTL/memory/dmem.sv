module dmem( 
    input  logic        clk, 
    input  logic        MemWriteM, 
    input  logic [31:0] ALUResultM, 
    input  logic [31:0] WriteDataM, 
    output logic [31:0] ReadDataM 
); 
    logic [31:0] RAM [0:255]; 
    generate 
        genvar i; 
        for (i = 0; i < 256; i++) begin 
            initial RAM[i] = 32'd0; 
        end 
    endgenerate 
    assign ReadDataM = RAM[ALUResultM[31:2]]; 
    always_ff @(posedge clk) begin 
        if (MemWriteM) 
            RAM[ALUResultM[31:2]] <= WriteDataM; 
    end 
endmodule 