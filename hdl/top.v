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
reg [15:0] instruction;

always @(posedge clk) begin
    pc <= pc + 2;
    instruction[15:8] <= memory_inst.ram[pc];
    instruction[7:0] <= memory_inst.ram[pc + 1];
    $display("pc=0x%4h instruction=0x%4h", pc, instruction);
    if (instruction == 16'h00F0) $finish(0);
end

endmodule
