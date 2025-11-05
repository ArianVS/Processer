module control_unit(
	input [6:0] opcode,
	input [2:0] funct3,
	input [6:0] funct7,
	output [3:0] ALUop,
	output [2:0] immsrc,
	output [1:0] RUDataWrSrc,
	output [2:0] DMCtrl,
	output [4:0] BrOp,
	output DMWR,
	output RUWr,
	output ALUASrc,
	output ALUBSrc
	);
	always @(*) begin
		case (opcode)
		7'b0110011: //r-type instruction
			begin
				RUWr = 1'b1;
				ALUBSrc = 1'b0;
				ALUASrc = 1'b0;
				RUDataWrSrc = 2'b00;
				DMWR = 1'b0;
				BrOp = 5'd0;
				case (funct3)
				3'h0:
					begin
						case (funct7)
						7'h00: ALUop = 4'b0000;
						7'h20: ALUop = 4'b1000;
						endcase
					end
				3'h4: ALUop = 4'b0100;
				3'h6: ALUop = 4'b0110;
				3'h7: ALUop = 4'b0111;
				3'h1: ALUop = 4'b0001;
				3'h5:
					begin
						case (funct7)
						7'h00: ALUop = 4'b0101;
						7'h20: ALUop = 4'b1101;
						endcase
					end
				3'h2: ALUop = 4'b0010;
				3'h3: ALUop = 4'b0011;
				endcase
			end
		7'b0010011:	//i-type instruction
			begin
				RUWr = 1'b1;
				ALUBSrc = 1'b1;
				ALUASrc = 1'b0;
				immsrc = 3'b000;
				RUDataWrSrc = 2'b00;
				DMWR = 1'b0;
				BrOp = 5'd0;
				case (funct3)
				3'h0: ALUop = 4'b0000;
				3'h4: ALUop = 4'b0100;
				3'h6: ALUop = 4'b0110;
				3'h7: ALUop = 4'b0111;
				3'h1: ALUop = 4'b0001;
				3'h5:
					begin
						case (funct7)
						7'h00: ALUop = 4'b0101;
						7'h20: ALUop = 4'b1101;
						endcase
					end
				3'h2: ALUop = 4'b0010;
				3'h3: 
					begin 
						ALUop = 4'b0011;
						immsrc = 3'b101;
					end
				endcase
			end
			7'b0000011:	//load i-type instruction
			begin
				RUWr = 1'b1;
				ALUBSrc = 1'b1;
				ALUASrc = 1'b0;
				immsrc = 3'b000;
				RUDataWrSrc = 2'b01;
				ALUop = 4'b0000;
				BrOp = 5'd0;
				DMWR = 1'b0;
				case (funct3)
				3'h0: DMCtrl = 3'b000;
				3'h1: DMCtrl = 3'b001;
				3'h2: DMCtrl = 3'b010;
				3'h4: 
					begin
						DMCtrl = 3'b011;
						immsrc = 3'b101;
					end
				3'h5: 
					begin
						DMCtrl = 3'b100;
						immsrc = 3'b101;
					end
				endcase
			end
			7'b0100011:	//s-type instruction
			begin
				RUWr = 1'b0;
				ALUBSrc = 1'b1;
				ALUASrc = 1'b0;
				immsrc = 3'b001;
				RUDataWrSrc = 2'b01;
				ALUop = 4'b0000;
				DMWR = 1'b1;
				BrOp = 5'd0;
				case (funct3)
				3'h0: DMCtrl = 3'b000;
				3'h1: DMCtrl = 3'b001;
				3'h2: DMCtrl = 3'b010;
				endcase
			end
			7'b1100011:	//b-type instruction
			begin
				RUWr = 1'b0;
				ALUBSrc = 1'b1;
				ALUASrc = 1'b1;
				immsrc = 3'b010;
				RUDataWrSrc = 2'b01;
				ALUop = 4'b0000;
				DMWR = 1'b0;
				case (funct3)
				3'h0: BrOp = 5'b01000;
				3'h1: BrOp = 5'b01001;
				3'h4: BrOp = 5'b01100;
				3'h5: BrOp = 5'b01101;
				3'h6:
				begin
					BrOp = 5'b01110;
					immsrc = 3'b110;
				end
				3'h7: 
				begin
					BrOp = 5'b01111;
					immsrc = 3'b110;
				end
			endcase
			end
			7'b1101111:	//j-type instruction
			begin
				RUWr = 1'b1;
				ALUBSrc = 1'b1;
				ALUASrc = 1'b1;
				immsrc = 3'b100;
				RUDataWrSrc = 2'b10;
				ALUop = 4'b0000;
				DMWR = 1'b0;
				BrOp = 5'b11111;
			end
			7'b1100111:	//jump i-type instruction
			begin
				RUWr = 1'b1;
				ALUBSrc = 1'b1;
				ALUASrc = 1'b0;
				immsrc = 3'b000;
				RUDataWrSrc = 2'b10;
				ALUop = 4'b0000;
				DMWR = 1'b0;
				BrOp = 5'b11111;
			end
			7'b0110111:	//lui instruction
			begin
				RUWr = 1'b1;
				ALUBSrc = 1'b1;
				ALUASrc = 1'b0;
				immsrc = 3'b011;
				RUDataWrSrc = 2'b00;
				ALUop = 4'b1001;
				DMWR = 1'b0;
				BrOp = 5'b00000;
			end
			7'b0010111:	//auipc instruction
			begin
				RUWr = 1'b1;
				ALUBSrc = 1'b1;
				ALUASrc = 1'b0;
				immsrc = 3'b011;
				RUDataWrSrc = 2'b00;
				ALUop = 4'b0000;
				DMWR = 1'b0;
				BrOp = 5'b00000;
			end
		endcase
	end
	
endmodule