module regfile(
    input wire clk,
    input wire we,
    input wire [2:0] waddr,
    input wire [15:0] wdata,
    input wire [2:0] raddr1,
    input wire [2:0] raddr2,
    output wire [15:0] rdata1,
    output wire [15:0] rdata2
);

reg [15:0] regs [0:7];

assign regs[1] = 16'hFFFF;

always @(posedge clk) begin
    if (we && waddr != 3'h0) regs[waddr] <= wdata;
end

assign rdata1 = (raddr1 == 0) ? 16'h0000 : (we && waddr == raddr1) ? wdata : regs[raddr1];
assign rdata2 = (raddr2 == 0) ? 16'h0000 : (we && waddr == raddr2) ? wdata : regs[raddr2];

endmodule
