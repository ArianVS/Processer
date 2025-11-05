module arithmetic_logic_unit(
	input [31:0] A,
	input [31:0] B,
	input [3:0] OP,
	output [31:0] Res
	);
	
always @(*) begin
  case (OP)
		4'b0000: Res = ($signed(A) + $signed(B)); //Add
		4'b0001: Res = (A << B[4:0]);					//Shift Left Logical
    	4'b0010: Res = ($signed(A) < $signed(B));	//Set Less Than
    	4'b0011: Res = (A < B);							//Set Less Than unsigned
		4'b0100: Res = (A ^ B);							//Xor
		4'b0101: Res = (A >> B[4:0]);					//Shift Right Logical
		4'b0110: Res = (A | B);							//Or
		4'b0111: Res = (A & B);							//And
		4'b1000: Res = ($signed(A) - $signed(B));	//Sub
		4'b1101: Res = (A >>> B[4:0]);				//Shift Right Arith
		4'b1001: Res = B;									//lui type ALU result
	endcase
end
	
endmodule