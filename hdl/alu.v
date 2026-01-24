module alu(opcode, a, b, result);

input wire [2:0] opcode;
input wire [15:0] a;
input wire [15:0] b;
output reg [15:0] result;

always @(*) begin
    case (opcode)
        3'h0: result = a + b;
        3'h1: result = a - b;
        default:
            result = 0;
    endcase
end

endmodule
