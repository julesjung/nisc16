module top(
    input wire clk
);

reg [15:0] pc;
wire [15:0] pc_next = jump ? pc + jump_offset : (branch && zero_flag) ? pc + branch_offset : pc + 2;

wire [15:0] instruction = {
    memory_inst.ram[pc + 1],
    memory_inst.ram[pc]
};

wire jump;
wire [15:0] jump_offset;
wire branch;
wire [15:0] branch_offset;

wire mem_we;
wire [15:0] mem_addr = reg_rdata2;
wire [7:0] mem_din = reg_rdata1[7:0];
wire [7:0] mem_dout;

wire update_flags;
reg zero_flag;

wire alu_we, alu_mode, alu_zero;
wire [2:0] alu_opcode;
wire [15:0] alu_a = reg_rdata1;
wire [15:0] alu_b = (alu_mode == 0) ? reg_rdata2 : decoder_immediate;
wire [15:0] alu_result;

wire reg_we;
wire [2:0] reg_waddr, reg_raddr1, reg_raddr2;
wire [15:0] reg_rdata1, reg_rdata2;
wire [15:0] reg_wdata = alu_we ? alu_result : decoder_immediate;

wire [15:0] decoder_immediate;

always @(posedge clk) begin
    if (alu_we) begin
        zero_flag <= alu_zero;
    end

    pc <= pc_next;
end

memory memory_inst(
    .clk(clk),
    .we(mem_we),
    .addr(mem_addr),
    .din(mem_din),
    .dout(mem_dout)
);

regfile regfile_inst(
    .clk(clk),
    .we(reg_we),
    .waddr(reg_waddr),
    .wdata(reg_wdata),
    .raddr1(reg_raddr1),
    .raddr2(reg_raddr2),
    .rdata1(reg_rdata1),
    .rdata2(reg_rdata2)
);

alu alu_inst(
    .opcode(alu_opcode),
    .a(alu_a),
    .b(alu_b),
    .result(alu_result),
    .zero(alu_zero)
);

instruction_decoder instruction_decoder_inst(
    .clk(clk),
    .instruction(instruction),
    .decoder_immediate(decoder_immediate),
    .mem_we(mem_we),
    .reg_we(reg_we),
    .reg_raddr1(reg_raddr1),
    .reg_raddr2(reg_raddr2),
    .reg_waddr(reg_waddr),
    .alu_we(alu_we),
    .alu_mode(alu_mode),
    .alu_opcode(alu_opcode),
    .branch(branch),
    .branch_offset(branch_offset),
    .jump(jump),
    .jump_offset(jump_offset)
);

endmodule
