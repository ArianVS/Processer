module instruction_memory(
	input [31:0] Address,
	input [29:0] address_instruction_show,
	output [31:0] Instruction,
	output [31:0] Instruction_show
	
);

reg [31:0] instruction_mem [99:0];

initial begin

	$readmemb("program.bin", instruction_mem);

end

assign Instruction = instruction_mem[Address/4];
assign Instruction_show = instruction_mem[address_instruction_show];

endmodule