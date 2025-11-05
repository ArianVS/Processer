module multiplexer(
	input [31:0] A,
	input [31:0] B,
	input Src,
	output [31:0] MuxOut
	);
	
	always @(*) begin
		case(Src)
			1'b0: MuxOut = A;
			1'b1: MuxOut = B;
		endcase
	end
		
endmodule