module register_unit(
	input [4:0] rs1,
	input [4:0] rs2,
	input [4:0] rd,
	input [31:0] datawr,
	input wr,
	input clk,
	output [31:0] datars1,
	output [31:0] datars2
	);
	
	reg [31:0] registers [31:0];
	
	// Inicialización
	integer i;
	initial begin
		for (i = 0; i < 32; i = i + 1) begin
			registers[i] = 32'd0;
		end
	end
	
	// Lectura combinacional (asíncrona)
	assign datars1 = registers[rs1];
	assign datars2 = registers[rs2];
	
	// Escritura secuencial (síncrona con reloj)
	always @(posedge clk) begin
		if (wr && rd != 5'd0) begin  // x0 siempre debe ser 0 en RISC-V
			registers[rd] <= datawr;
		end
	end
	
endmodule