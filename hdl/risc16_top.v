module nisc16_top(
    input wire clk
);

memory memory_inst(
    .clk(clk)
);

regfile regfile_inst(
    .clk(clk)
);

alu alu_inst(
    
);

endmodule