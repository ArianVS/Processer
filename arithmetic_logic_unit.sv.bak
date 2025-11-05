module arithmetic_logic_unit(
	input [31:0] A,
	input [31:0] B,
	input [3:0] OP,
	output [31:0] Res
	);
	
	wire [31:0] ALUA;
	wire [31:0] ALUB;
	
	assign ALUA = A;
	assign ALUB = B;
always @(*) begin
  case (OP)
		4'b0000: Res = (ALUA + ALUB);
		4'b0001: Res = (ALUA << ALUB);
    	4'b0010: Res = ($signed(ALUA) < $signed(ALUB));
    	4'b0011: Res = (ALUA < ALUB);
		4'b0100: Res = (ALUA ^ ALUB);
		4'b0101: Res = (ALUA >> ALUB);
		4'b0110: Res = (ALUA | ALUB);
		4'b0111: Res = (ALUA & ALUB);
		4'b1000: Res = (ALUA - ALUB);
		4'b1101: Res = (ALUA >>> ALUB);
    	default: Res = 32'd0;
	endcase
end
	
endmodule