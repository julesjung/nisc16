module instruction_decoder(
    input wire clk,
    input wire [15:0] instruction,
    output reg [15:0] decoder_immediate,
    output reg reg_we,
    output reg [2:0] reg_raddr1,
    output reg [2:0] reg_raddr2,
    output reg [2:0] reg_waddr,
    output reg alu_we,
    output reg alu_mode,
    output reg [2:0] alu_opcode,
    output reg update_flags,
    output reg jump,
    output reg branch
);

always @(*) begin
    decoder_immediate = 0;
    reg_we = 0;
    reg_raddr1 = 0;
    reg_raddr2 = 0;
    reg_waddr = 0;
    alu_we = 0;
    alu_mode = 0;
    alu_opcode = 0;
    update_flags = 0;
    jump = 0;
    branch = 0;

    case (instruction[15:12])
        4'h0: begin
            alu_we = 1;
            alu_opcode = instruction[2:0];
            reg_raddr1 = instruction[8:6];
            reg_raddr2 = instruction[5:3];
            reg_waddr = instruction[11:9];
            reg_we = 1;
        end
        4'h2: begin
            alu_we = 1;
            alu_opcode = {1'b0, instruction[0], 1'b0};
            reg_raddr1 = instruction[11:9];
            reg_waddr = instruction[11:9];
            reg_we = 1;
            alu_mode = 1;
            decoder_immediate = {8'h00, instruction[8:1]};
        end
        4'h3: begin
            reg_raddr1 = instruction[11:9];
            reg_raddr2 = instruction[8:6];
            alu_opcode = 1;
            update_flags = 1;
        end
        4'h5: begin
            reg_we = 1;
            reg_waddr = instruction[11:9];
            case (instruction[0])
                1'h0: decoder_immediate = {8'h0, instruction[8:1]};
                1'h1: decoder_immediate = {instruction[8:1], 8'h0};
            endcase
        end
        4'h8: begin
            jump = 1;
            decoder_immediate = (16'(signed'(instruction[11:0])) << 1) + 2;
        end
        4'ha: begin
            branch = 1;
            decoder_immediate = (16'(signed'(instruction[11:3])) << 1) + 2;
        end
        4'hf: $finish();
        default: ;
    endcase
end

endmodule
