module program_counter(
	output [31:0] PC,
	input clk,
	input rst
	);
	
	adder sum_unit (
            .A(pc_reg),
            .B(32'd4),
            .S(next_pc_reg)
        );
		  
	reg [31:0] pc_reg;
   wire [31:0] next_pc_reg; 
	
	always @(posedge clk) begin
            if (rst)
                pc_reg <= 1'b0; // Reiniciar a 0
            else begin
                pc_reg <= next_pc_reg; // Incrementar usando el sumador
            end
        end

        assign PC = pc_reg; // Salida del PC

    endmodule
	 
	 