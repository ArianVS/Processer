module immediate_generator(
	input imm_range[24:0],
	input ImmSrc [2:0],
	output imm [31:0]
	);
	
	always @(*) begin
  case (ImmSrc)
		3'b000: imm[11:0] = imm_range[24:13];
		3'b001: imm = 32'd0;
    	3'b010: imm = 32'd0;
    	3'b011: imm = 32'd0;
		3'b100: imm = 32'd0;
	endcase
end
	
endmodule