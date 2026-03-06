module regfile( 
    input  logic        clk, 
    input  logic        RegWriteW, 
    input  logic [4:0]  ReadRegister1, 
    input  logic [4:0]  ReadRegister2, 
    input  logic [4:0]  WriteRegister, 
    input  logic [31:0] ResultW, 
    output logic [31:0] ReadData1, 
    output logic [31:0] ReadData2 
); 
    logic [31:0] Registers [31:0]; 
    // Combinational read 
    assign ReadData1 = (ReadRegister1 != 0) ? 
Registers[ReadRegister1] : 32'd0; 
    assign ReadData2 = (ReadRegister2 != 0) ? 
Registers[ReadRegister2] : 32'd0; 
    // Sequential write 
     always_ff @(negedge clk) begin 
        if (RegWriteW && WriteRegister != 0) 
            Registers[WriteRegister] <= ResultW; 
        // force x0 = 0  
        Registers[0] <= 32'b0; 
    end 
endmodule 
 