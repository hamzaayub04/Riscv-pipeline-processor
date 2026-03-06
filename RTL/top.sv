module top( 
    input  logic    clk, reset 
); 
    // Program counter & Fetch Stage wires 
    logic [31:0] PCF, PCNextF, InstrF, PCPlus4F;  
    logic en;  
    // Decode stage signals 
    logic [31:0] PCD, InstrD, PCPlus4D; 
    logic [31:0] RD1D, RD2D, ImmExtD; 
    logic [31:0] ResultW;  
    logic [31:0] ReadDataM;  
    logic [4:0]  RdD, RS1D, RS2D; 
    logic [1:0]  ResultSrcD; 
    logic [2:0]  ALUControlD; 
    logic        RegWriteD, MemWriteD, JumpD, BranchD, 
ALUSrcD, enableD, clearD, BranchDEQ, BranchDNE, 
BranchDLT, BranchDGEQ; 
    logic [1:0]  ImmSrcD; 
    // Execute stage signals  
    logic [31:0] RD1E, RD2E, PCE, PCPlus4E, ImmExtE, 
WriteDataE, SrcAE, SrcBE; 
    logic [4:0]  RdE, RS1E, RS2E; 
    logic [1:0]  ResultSrcE; 
    logic [2:0]  ALUControlE; 
    logic        RegWriteE, MemWriteE, JumpE, BranchE, 
ALUSrcE, clearE, BranchEEQ, BranchENE, BranchELT, 
BranchEGEQ; 
    // ALU outputs  
    logic [31:0] ALUResultE; 
    logic        ZeroE, LTsignE; 
    // Memory stage signals 
    logic [31:0] ALUResultM, WriteDataM, PCPlus4M; 
    logic [4:0]  RdM; 
    logic [1:0]  ResultSrcM; 
    logic        RegWriteM, MemWriteM; 
    // WriteBack stage signals 
    logic [31:0] ALUResultW, ReadDataW, PCPlus4W; 
    logic [4:0]  RdW; 
    logic [1:0]  ResultSrcW; 
    logic        RegWriteW; 
    // Hazard Control signals 
    logic StallF, StallD, FlushD, FlushE; 
    logic [1:0] ForwardAE, ForwardBE; 
    logic PCSrcE; 
    assign RS1D = InstrD[19:15]; 
    assign RS2D = InstrD[24:20]; 
    assign RdD = InstrD[11:7]; 
    // control/stall signals tied to hazard unit outputs 
     assign en = StallF; 
    assign enableD = StallD;    
    assign clearD = FlushD; 
    assign clearE = FlushE; 
    logic [31:0] PCTargetE; 
    // Program Counter mux  
    mux2 #(32) pcmux(PCPlus4F, PCTargetE, PCSrcE, 
PCNextF); 
    // Program Counter 
    flopr #(32) pcreg(clk, reset, en, PCNextF, PCF); 
    // Instruction memory  
    imem InstructionMemory( 
        .PCF(PCF), 
        .InstrF(InstrF) 
    ); 
    // Adder for next instruction address 
    adder pcadd4(PCF, 32'd4, PCPlus4F); 
    // Fetch to Decode stage pipeline register 
    reg_d decode( 
        .clk(clk), 
        .reset(reset), 
        .enableD(enableD), 
        .clearD(clearD), 
        .PCF(PCF), 
        .InstrF(InstrF), 
        .PCPlus4F(PCPlus4F), 
        .PCD(PCD), 
        .InstrD(InstrD), 
        .PCPlus4D(PCPlus4D) 
    ); 
    // Control unit  
    Control_Unit CU ( 
        .op(InstrD[6:0]), 
        .funct3(InstrD[14:12]), 
        .funct7b5(InstrD[30]), 
        .ResultSrcD(ResultSrcD), 
        .MemWriteD(MemWriteD), 
        .ALUSrcD(ALUSrcD), 
        .BranchD(BranchD), 
        .RegWriteD(RegWriteD), 
        .JumpD(JumpD), 
        .ImmSrcD(ImmSrcD), 
        .ALUControlD(ALUControlD), 
 .BranchDEQ(BranchDEQ), 
        .BranchDNE(BranchDNE),  
 .BranchDLT(BranchDLT),  
 .BranchDGEQ(BranchDGEQ) 
    ); 
    // Register file 
    regfile rf( 
        .clk(clk), 
        .RegWriteW(RegWriteW), 
        .ReadRegister1(InstrD[19:15]), 
        .ReadRegister2(InstrD[24:20]), 
        .WriteRegister(RdW), 
        .ResultW(ResultW), 
        .ReadData1(RD1D), 
        .ReadData2(RD2D) 
    ); 
    // Immediate extend unit 
    extend ext( 
        .InstrD(InstrD), 
        .ImmSrcD(ImmSrcD), 
        .ImmExtD(ImmExtD) 
    ); 
    // Decode to Exectution stage pipeline register 
    reg_e execute( 
        .clk(clk), 
        .reset(reset), 
        .clearE(clearE), 
        .RegWriteD(RegWriteD), 
        .MemWriteD(MemWriteD), 
        .JumpD(JumpD), 
        .BranchD(BranchD), 
 .BranchDEQ(BranchDEQ), 
        .BranchDNE(BranchDNE),  
 .BranchDLT(BranchDLT),  
 .BranchDGEQ(BranchDGEQ), 
        .ALUSrcD(ALUSrcD), 
        .ResultSrcD(ResultSrcD), 
        .ALUControlD(ALUControlD), 
        .RD1D(RD1D), 
        .RD2D(RD2D), 
        .RdD(InstrD[11:7]), 
        .RS1D(InstrD[19:15]), 
        .RS2D(InstrD[24:20]),        
        .PCD(PCD), 
        .PCPlus4D(PCPlus4D), 
        .ImmExtD(ImmExtD), 
        .RegWriteE(RegWriteE), 
        .MemWriteE(MemWriteE), 
        .JumpE(JumpE), 
        .BranchE(BranchE), 
 .BranchEEQ(BranchEEQ), 
        .BranchENE(BranchENE),  
 .BranchELT(BranchELT),  
 .BranchEGEQ(BranchEGEQ), 
        .ALUSrcE(ALUSrcE), 
        .ResultSrcE(ResultSrcE), 
        .ALUControlE(ALUControlE), 
        .RD1E(RD1E), 
        .RD2E(RD2E), 
        .RdE(RdE), 
        .RS1E(RS1E), 
        .RS2E(RS2E), 
        .PCE(PCE), 
        .PCPlus4E(PCPlus4E), 
        .ImmExtE(ImmExtE) ); 
    // Forwarding Muxes, to solve data hazard 
    mux3 #(32) a(RD1E, ResultW, ALUResultM, ForwardAE, 
SrcAE); 
    mux3 #(32) b(RD2E, ResultW, ALUResultM, ForwardBE, 
WriteDataE); 
    // ALU B select 
    mux2 #(32) srcbmux(WriteDataE, ImmExtE, ALUSrcE, 
SrcBE); 
    // Branch target adder 
    adder pcaddbranch(PCE, ImmExtE, PCTargetE); 
    // ALU 
    alu alu_unit(SrcAE, SrcBE, ALUControlE, ALUResultE, 
ZeroE, LTsignE); 
     //Branch Unit 
    branch_unit bu(JumpE, BranchE, BranchEEQ, 
BranchENE, BranchELT, BranchEGEQ, ZeroE, LTsignE, 
PCSrcE); 
    // Execute to memory stage pipeline register 
    reg_m memory( 
        .clk(clk), 
        .reset(reset), 
        .RegWriteE(RegWriteE), 
        .MemWriteE(MemWriteE), 
        .ResultSrcE(ResultSrcE), 
        .ALUResultE(ALUResultE), 
        .WriteDataE(WriteDataE),     
        .PCPlus4E(PCPlus4E), 
        .RdE(RdE), 
        .RegWriteM(RegWriteM), 
        .MemWriteM(MemWriteM), 
        .ResultSrcM(ResultSrcM), 
        .ALUResultM(ALUResultM), 
        .WriteDataM(WriteDataM), 
        .PCPlus4M(PCPlus4M), 
        .RdM(RdM) 
    ); 
    // Data memory 
    dmem DataMemory( 
        .clk(clk), 
        .MemWriteM(MemWriteM), 
        .ALUResultM(ALUResultM), 
        .WriteDataM(WriteDataM), 
        .ReadDataM(ReadDataM) 
    ); 
    // Mempry to WriteBack stage pipeline register 
    reg_w writeback( 
        .clk(clk), 
        .reset(reset), 
        .RegWriteM(RegWriteM), 
        .ResultSrcM(ResultSrcM), 
        .ALUResultM(ALUResultM), 
        .ReadDataM(ReadDataM), 
        .PCPlus4M(PCPlus4M), 
        .RdM(RdM), 
 
        .RegWriteW(RegWriteW), 
        .ResultSrcW(ResultSrcW), 
        .ALUResultW(ALUResultW), 
        .ReadDataW(ReadDataW), 
        .PCPlus4W(PCPlus4W), 
        .RdW(RdW) 
    ); 
    // Result mux  
    mux3 #(32) result(ALUResultW, ReadDataW, 
PCPlus4W, ResultSrcW, ResultW); 
    // Hazard unit  
    Hazard_Unit HU( 
        PCSrcE, RegWriteM, RegWriteW, 
        ResultSrcE, 
        RS1D, RS2D, RS1E, RS2E, RdE, RdM, RdW, 
        StallF, StallD, FlushD, FlushE, ForwardAE, ForwardBE 
    ); 
endmodule 