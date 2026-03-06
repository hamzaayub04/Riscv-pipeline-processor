module Hazard_Unit( 
    input  logic PCSrcE, RegWriteM, RegWriteW, 
    input  logic [1:0] ResultSrcE, 
    input  logic [4:0] RS1D, RS2D, RS1E, RS2E, RdE, RdM, 
RdW, 
    output logic StallF, StallD, FlushD, FlushE, 
    output logic [1:0] ForwardAE, ForwardBE 
); 
logic lwStall; 
always_comb begin 
    if ((RS1E == RdM) && RegWriteM && (RS1E != 0)) 
begin 
        ForwardAE = 2'b10; 
    end 
    else if ((RS1E == RdW) && RegWriteW && (RS1E != 0)) 
begin 
        ForwardAE = 2'b01; 
    end 
    else begin 
        ForwardAE = 2'b00; 
    end 
    if ((RS2E == RdM) && RegWriteM && (RS2E != 0)) 
begin 
        ForwardBE = 2'b10; 
    end 
    else if ((RS2E == RdW) && RegWriteW && (RS2E != 0)) 
begin 
        ForwardBE = 2'b01; 
    end 
    else begin 
        ForwardBE = 2'b00; 
    end 
lwStall = ResultSrcE[0] & ((RS1D == RdE) | (RS2D == RdE)) 
& (RdE != 0); 
    StallF  = lwStall; 
    StallD  = lwStall; 
    FlushD = PCSrcE; 
    FlushE = lwStall | PCSrcE; 
end 
endmodule 
 