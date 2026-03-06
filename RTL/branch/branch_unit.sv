module branch_unit( 
input logic JumpE, BranchE, BranchEEQ, BranchENE, 
BranchELT, BranchEGEQ, 
input logic ZeroE, LTsignE, 
output logic PCSrcE 
); 
 assign PCSrcE = JumpE  //Jump 
             | (BranchE & BranchEEQ & ZeroE) //BEQ 
             | (BranchE & BranchENE & ~ZeroE) //BNE 
             | (BranchE & BranchELT & LTsignE) //BLT 
             | (BranchE & BranchEGEQ & ~LTsignE); //BGE 
endmodule 