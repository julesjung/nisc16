module instruction_decoder(
    input wire clk,
    input wire [15:0] instruction
);

always @(posedge clk) begin
    $display(instruction);

    $finish(0);
end

endmodule
