module multiplexer_3in(
	input [31:0] A,
	input [31:0] B,
	input [31:0] C,
	input [1:0] RUDataWrSrc,
	output [31:0] Datard
	);
	
	always @(*) begin
		case(RUDataWrSrc)
			2'b00: Datard = A;
			2'b01: Datard = B;
			2'b10: Datard = C;
		endcase
	end
		
endmodule