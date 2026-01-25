module sim_top(clk, regs);

input wire clk;
output wire [15:0] regs [0:7];

top dut(
    .clk(clk)
);

assign regs[0] = dut.regfile_inst.regs[0];
assign regs[1] = dut.regfile_inst.regs[1];
assign regs[2] = dut.regfile_inst.regs[2];
assign regs[3] = dut.regfile_inst.regs[3];
assign regs[4] = dut.regfile_inst.regs[4];
assign regs[5] = dut.regfile_inst.regs[5];
assign regs[6] = dut.regfile_inst.regs[6];
assign regs[7] = dut.regfile_inst.regs[7];

endmodule
