module alu(
    input wire [2:0] opcode,
    input wire [15:0] a, b,
    output reg [15:0] result,
    output wire zero
);

always @(*) begin
    case (opcode)
        3'h0: result = a + b;
        3'h1: result = a - b;
        3'h2: result = a & b;
        3'h3: result = a | b;
        3'h4: result = a ^ b;
        3'h5: result = ~a;
        3'h6: result = a << b;
        3'h7: result = a >> b;
    endcase
end

assign zero = (result == 0); // Not correct

endmodule
