module top(
    input wire clk
);

wire mem_we;
wire [15:0] mem_addr;
wire [7:0] mem_din, mem_dout;

memory memory_inst(
    .clk(clk),
    .we(mem_we),
    .addr(mem_addr),
    .din(mem_din),
    .dout(mem_dout)
);

wire reg_we;
wire [2:0] reg_waddr, reg_raddr1, reg_raddr2;
wire [15:0] reg_wdata, reg_rdata1, reg_rdata2;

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

wire [2:0] alu_opcode;
wire [15:0] a, b, result;

alu alu_inst(
    .opcode(alu_opcode),
    .a(a),
    .b(b),
    .result(result)
);

reg [15:0] pc;
wire [15:0] instruction = {
    memory_inst.ram[pc + 1],
    memory_inst.ram[pc]
};

always @(posedge clk) begin
    pc <= pc + 2;
end

instruction_decoder instruction_decoder_inst(
    .clk(clk),
    .instruction(instruction)
);

endmodule
