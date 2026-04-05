module instruction_decoder(
    input wire clk,
    input wire [15:0] instruction,
    output reg [15:0] decoder_immediate,
    output reg mem_we,
    output reg reg_we,
    output reg [2:0] reg_raddr1,
    output reg [2:0] reg_raddr2,
    output reg [2:0] reg_waddr,
    output reg alu_we,
    output reg alu_mode,
    output reg [2:0] alu_opcode,
    output reg jump,
    output reg [15:0] jump_offset,
    output reg branch,
    output reg [15:0] branch_offset
);

always @(*) begin
    decoder_immediate = 0;
    mem_we = 0;
    reg_we = 0;
    reg_raddr1 = 0;
    reg_raddr2 = 0;
    reg_waddr = 0;
    alu_we = 0;
    alu_mode = 0;
    alu_opcode = 0;
    jump = 0;
    jump_offset = 0;
    branch = 0;
    branch_offset = 0;

    case (instruction[15:12])
        4'h0: begin
            alu_we = 1;
            case (instruction[2:0])
                3'b000: alu_opcode = 3'b000;
                3'b001: alu_opcode = 3'b000;
                3'b010: alu_opcode = 3'b001;
                3'b011: alu_opcode = 3'b001;
                3'b100: alu_opcode = 3'b010;
                3'b101: alu_opcode = 3'b011;
                3'b110: alu_opcode = 3'b100;
                3'b111: alu_opcode = 3'b101;
            endcase
            reg_raddr1 = instruction[8:6];
            reg_raddr2 = instruction[5:3];
            reg_waddr = instruction[11:9];
            reg_we = 1;
        end
        4'h1: begin
            alu_we = 1;
            alu_opcode = {2'b11, instruction[0]};
            alu_mode = 1;
            reg_waddr = instruction[11:9];
            reg_raddr1 = instruction[8:6];
            decoder_immediate = {12'h000, instruction[5:2]};
            reg_we = 1;
        end
        4'h2: begin
            alu_we = 1;
            alu_opcode = {2'b00, instruction[0]};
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
            alu_we = 1;
        end
        4'h4: begin
            reg_raddr1 = instruction[11:9];
            decoder_immediate = {8'h0, instruction[8:1]};
            alu_opcode = 1;
            alu_mode = 1;
            alu_we = 1;
        end
        4'h5: begin
            reg_we = 1;
            reg_waddr = instruction[11:9];
            case (instruction[0])
                1'h0: decoder_immediate = {8'h0, instruction[8:1]};
                1'h1: decoder_immediate = {instruction[8:1], 8'h0};
            endcase
        end
        4'h7: begin
            mem_we = 1;
            reg_raddr1 = instruction[11:9];
            reg_raddr2 = instruction[8:6];
        end
        4'h8: begin
            jump = 1;
            jump_offset = ({{4{instruction[11]}}, instruction[11:0]} << 1) + 2;
        end
        4'ha: begin
            branch = 1;
            branch_offset = ({{7{instruction[11]}}, instruction[11:3]} << 1) + 2;
        end
        4'hb: begin
            alu_we = 1;
            alu_opcode = {2'b01, instruction[0]};
            reg_raddr1 = instruction[11:9];
            reg_waddr = instruction[11:9];
            reg_we = 1;
            alu_mode = 1;
            decoder_immediate = {8'h00, instruction[8:1]};
        end
        4'hf: $finish();
        default: ;
    endcase
end

endmodule
