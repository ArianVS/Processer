module branch_unit(
	input [31:0] BU_A,
	input [31:0] BU_B,
	input [4:0] BrOp,
	output BUOut
	);
	
	always @(*) begin
		case(BrOp)
			5'b01000: BUOut = (BU_A == BU_B);							//Equal
			5'b01001: BUOut = (BU_A != BU_B);							//Different
			5'b01100: BUOut = ($signed(BU_A) < $signed(BU_B));		//Lower than
			5'b01101: BUOut = ($signed(BU_A) >= $signed(BU_B));	//Bigger equal than
			5'b01110: BUOut = (BU_A < BU_B);								//Unsigned lower than
			5'b01111: BUOut = (BU_A >= BU_B);							//Unsigned bigger equal than
			5'b11111: BUOut = 1;												//Jump instruction
			5'b00000: BUOut = 0;												//Any other instruction
		endcase
	end
		
endmodule