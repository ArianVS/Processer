module register_unit(
	input [4:0] rs1,
	input [4:0] rs2,
	input [4:0] rd,
	input [31:0] datawr,
	input wr,
	input clk,
	
	output [31:0] datars1,
	output [31:0] datars2,
	input [4:0] address_Register_show,
	output [31:0] Register_show
	);
	
	reg [31:0] registers [31:0];
    
	integer i;
	initial begin
		for (i = 0; i < 32; i = i + 1) begin
			registers[i] = 32'd0;
		end
		registers[32'd2] = 32'd24;
        
	end
    
    
	assign datars1 = registers[rs1];
	assign datars2 = registers[rs2];
	assign register_show = registers[address_Register_show];
    

	always @(posedge clk) begin
		if (wr && rd != 5'd0) begin 
			registers[rd] <= datawr;
		end
	end
    
endmodule