module top_level(
    input clock,
    input wire clk,
    input wire rst_n,
    input wire [9:0] sw,
    output wire [6:0] display1,
    output wire [6:0] display2,
    output wire [6:0] display3,
    output wire [6:0] display4,
    output wire [6:0] display5,
    output wire [6:0] display6,
    output wire [7:0] leds,
    output reg [7:0] vga_red,
    output reg [7:0] vga_green,
    output reg [7:0] vga_blue,
    output vga_hsync,
    output vga_vsync,
    output vga_clock
);

    // ===========================
    // Internal wire declarations
    // ===========================
    wire [31:0] address;
    wire [31:0] RUrs1;
    wire [31:0] RUrs2;

    // Exposed memories from submodules
    wire [31:0] IM_memory;
    wire [29:0] address_instruction;
    wire [7:0]  DM_Memory;
    wire [31:0] address_DM;
    wire [31:0] RU_Registers;
    wire [4:0]  address_RU;

    wire [4:0]  rs1;
    wire [4:0]  rs2;
    wire [4:0]  rd;

    wire [31:0] ALURes;
    wire [31:0] DataWr;
    wire [31:0] DMDataout;
    wire [31:0] Instruction;

    wire [6:0]  opcode;
    wire [2:0]  funct3;
    wire [6:0]  funct7;
    wire [3:0]  AluOp;

    wire [24:0] imm_range;
    wire [31:0] imm;
    wire [2:0]  IMMSrc;

    wire [31:0] MUXB_out;
    wire [31:0] MUXA_out;
    wire [31:0] actual_next_pc;
    wire [31:0] next_pc;

    wire [1:0]  RUDataWrSrc;
    wire [2:0]  DMCtrl;
    wire [4:0]  BrOp;
    wire        BUOut;
    wire        DMWr;
    wire        RuWr;
    wire        ALUBSrc;
    wire        ALUASrc;

    wire [31:0] Bin;

    // ===========================
    // Instruction field decoding
    // ===========================
    assign {funct7, rs2, rs1, funct3, rd, opcode} = Instruction;
    assign imm_range = {funct7, rs2, rs1, funct3, rd};

    // ===========================
    // Module instantiations
    // ===========================

    adder sum_unit (
        .A(address),
        .B(32'd4),
        .S(actual_next_pc)
    );

    program_counter pc_unit (
        .PC(address),
        .PCin(next_pc),
        .clk(clk),
        .rst_n(rst_n)
    );

    register_unit RU_inst (
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .datawr(DataWr),
        .wr(RuWr),
        .clk(clk),
        .datars1(RUrs1),
        .datars2(RUrs2),
        .address_Register_show(address_RU),
        .Register_show(RU_Registers)
    );

    arithmetic_logic_unit ALU_inst (
        .A(RUrs1),
        .B(MUXB_out),
        .OP(AluOp),
        .Res(ALURes)
    );

    instruction_memory IM_inst (
        .Address(address),
        .address_instruction_show(address_instruction),
        .Instruction(Instruction),
        .Instruction_show(IM_memory)
    );

    control_unit CU_inst (
        .opcode(opcode),
        .funct3(funct3),
        .funct7(funct7),
        .ALUop(AluOp),
        .immsrc(IMMSrc),
        .RUWr(RuWr),
        .ALUASrc(ALUASrc),
        .ALUBSrc(ALUBSrc),
        .RUDataWrSrc(RUDataWrSrc),
        .DMCtrl(DMCtrl),
        .DMWR(DMWr),
        .BrOp(BrOp)
    );

    immediate_generator imm_inst (
        .imm_range(imm_range),
        .ImmSrc(IMMSrc),
        .imm(imm)
    );
	 
	 reg DMWR_sync;
	 reg [2:0] DMCtrl_sync;

	always @(posedge clk) begin
		DMWR_sync <= DMWr;
		DMCtrl_sync <= DMCtrl;
	end

    data_memory DM_inst (
        .Address(ALURes),
        .Data(RUrs2),
        .DMWR(DMWR_sync),
		  .DMCtrl(DMCtrl_sync),
        .DataOut(DMDataout),
        .address_Data_show(address_DM),
        .Data_show(DM_Memory)
    );

    multiplexer muxa (
        .A(RUrs1),
        .B(address),
        .Src(ALUASrc),
        .MuxOut(MUXA_out)
    );

    multiplexer muxb (
        .A(RUrs2),
        .B(imm),
        .Src(ALUBSrc),
        .MuxOut(MUXB_out)
    );

    multiplexer muxNextPC (
        .A(actual_next_pc),
        .B(ALURes),
        .Src(BUOut),
        .MuxOut(next_pc)
    );

    multiplexer_3in mux_3 (
        .A(ALURes),
        .B(DMDataout),
        .C(actual_next_pc),
        .RUDataWrSrc(RUDataWrSrc),
        .Datard(DataWr)
    );

    branch_unit BrU_inst (
        .BU_A(RUrs1),
        .BU_B(RUrs2),
        .BrOp(BrOp),
        .BUOut(BUOut)
    );

    // ===========================
    // Display selection logic
    // ===========================
    always @(*) begin
        if (sw[8]) begin
            case(sw[7:6])
				2'd0:begin
					address_RU = sw[4:0];
					Bin = RU_Registers;
				end
				2'd1:begin
					address_instruction = sw[5:0];
					Bin = IM_memory;
				end
				2'd2:begin
					address_DM = sw[5:0];
					Bin = {24'd0,DM_Memory};
				end
			endcase
        end else begin
            case (sw[7:0])
                8'd0:  Bin = address;                   // Program Counter (PC)
                8'd1:  Bin = RUrs1;                     // Rs1 output from Register Unit
                8'd2:  Bin = RUrs2;                     // Rs2 output from Register Unit
                8'd3:  Bin = {27'd0, rs1};              // Rs1 address
                8'd4:  Bin = {27'd0, rs2};              // Rs2 address
                8'd5:  Bin = {27'd0, rd};               // Rd address
                8'd6:  Bin = ALURes;                    // ALU result
                8'd7:  Bin = DataWr;                    // Data to write in Rd
                8'd8:  Bin = DMDataout;                 // Data from Data Memory
                8'd9:  Bin = Instruction;               // Current instruction
                8'd10: Bin = {25'd0, opcode};           // Opcode field
                8'd11: Bin = {29'd0, funct3};           // Funct3 field
                8'd12: Bin = {25'd0, funct7};           // Funct7 field
                8'd13: Bin = {28'd0, AluOp};            // ALU operation code
                8'd14: Bin = {7'd0, imm_range};         // Immediate range
                8'd15: Bin = imm;                       // Immediate value
                8'd16: Bin = {29'd0, IMMSrc};           // Immediate type selector
                8'd17: Bin = MUXB_out;                  // MUX B output
                8'd18: Bin = next_pc;                   // Next PC (after mux)
                8'd19: Bin = {30'd0, RUDataWrSrc};      // 3-input mux selector
                8'd20: Bin = {29'd0, DMCtrl};           // Data memory control
                8'd21: Bin = {31'd0, DMWr};             // Data memory write signal
                8'd22: Bin = {31'd0, RuWr};             // Register Unit write signal
                8'd23: Bin = {31'd0, ALUBSrc};          // ALU B source selector
                8'd24: Bin = actual_next_pc;            // Next PC before mux
                8'd25: Bin = MUXA_out;                  // MUX A output
                8'd26: Bin = {31'd0, ALUASrc};          // ALU A source selector
                8'd27: Bin = {27'd0, BrOp};             // Branch operation type
                8'd28: Bin = {31'd0, BUOut};            // Branch Unit output
            endcase
        end
    end

    // ===========================
    // Display and VGA modules
    // ===========================
    hexa hexa_display (
        .segmentos1(display1),
        .segmentos2(display2),
        .segmentos3(display3),
        .segmentos4(display4),
        .segmentos5(display5),
        .segmentos6(display6),
        .leds(leds),
        .binary(Bin)
    );

    color color_inst (
        .clock(clock),                 // 50 MHz clock
        .sw0(sw[9]),                   // Reset
        .address(address),
        .RUrs1(RUrs1),
        .RUrs2(RUrs2),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .ALURes(ALURes),
        .DataWr(DataWr),
        .DMDataout(DMDataout),
        .Instruction(Instruction),
        .AluOp(AluOp),
        .imm(imm),
        .IMMSrc(IMMSrc),
        .MUXB_out(MUXB_out),
        .MUXA_out(MUXA_out),
        .actual_next_pc(actual_next_pc),
        .next_pc(next_pc),
        .RUDataWrSrc(RUDataWrSrc),
        .DMCtrl(DMCtrl),
        .BrOp(BrOp),
        .BUOut(BUOut),
        .DMWr(DMWr),
        .RuWr(RuWr),
        .ALUBSrc(ALUBSrc),
        .ALUASrc(ALUASrc),
        .vga_red(vga_red),
        .vga_green(vga_green),
        .vga_blue(vga_blue),
        .vga_hsync(vga_hsync),
        .vga_vsync(vga_vsync),
        .vga_clock(vga_clock)
    );

endmodule
