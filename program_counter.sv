module program_counter(
    output [31:0] PC,
    input [31:0] PCin,
    input clk,
    input rst_n
);

    reg [31:0] pc_reg;
	 
always @(posedge clk or negedge rst_n) begin
			if (!rst_n)
				pc_reg <= 32'b0; // Reiniciar a 0
			else begin
				pc_reg <= PCin; // Incrementar usando el sumador
			end
		end


    assign PC = pc_reg; // Salida del PC

endmodule