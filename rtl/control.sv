module control_unit (
    input  logic[31:0] instruction,
    output logic       RegWrite,
    output logic       MemWrite,
    output logic       SR1MUX,
    output logic       SR2MUX,
    output logic [2:0] IMM_SRC,
    output logic [3:0] ALUControl,
    output logic [1:0] WBMUX,
    output logic       Branch,
    output logic       Jump
);




logic [6:0] opcode;
logic[2:0] funct3;
logic[6:0] funct7;
assign opcode = instruction[6:0];
assign funct3 = instruction[14:12];
assign funct7 = instruction[31:25];
// combinational logic for decoder

always_comb begin
    RegWrite   = 1'b0;
    MemWrite   = 1'b0;
    SR1MUX     = 1'b0;
    SR2MUX     = 1'b0;
    IMM_SRC    = 3'b000;
    ALUControl = 4'b0000;
    WBMUX      = 2'b00;
    Branch     = 1'b0;
    Jump       = 1'b0;

    case (opcode)

        7'b0110011, 7'b0010011: begin // R-type + I-type
            RegWrite = 1'b1;
            SR2MUX = (opcode == 7'b0010011); // selects 1 if I-type
            
            case(funct3) 
                3'b000: begin // ADD or SUB + ADDI
                    if (opcode == 7'b0110011 && funct7 == 7'b0100000)
                        ALUControl = 4'b0001; // SUB
                    else 
                        ALUControl = 4'b0000; // ADD or ADDI
                end

                3'b001: ALUControl = 4'b0101; // SLL and SLLI
                
                3'b010: ALUControl = 4'b1000; // SLT and SLTI

                3'b011: ALUControl = 4'b1001; // SLTU and SLTIU

                3'b100: ALUControl = 4'b0100; // XOR and XORI 

                3'b101: begin
                    if (funct7 == 7'b0100000) 
                        ALUControl = 4'b0111; // SRA and SRAI
                    else 
                        ALUControl = 4'b0110; // SRL and SRLI
                end

                3'b110: ALUControl = 4'b0011; // OR and ORI

                3'b111: ALUControl = 4'b0010; // AND and ANDI

            endcase
        end
            

        7'b0000011: begin // Load
            RegWrite = 1'b1;
            SR2MUX   = 1'b1;
            WBMUX    = 2'b01;
        end

        7'b0100011: begin // Store
            MemWrite = 1'b1;
            SR2MUX   = 1'b1;
            IMM_SRC  = 3'b001;
        end

        7'b1100011: begin // Branch
            SR1MUX = 1'b1;
            SR2MUX = 1'b1;
            IMM_SRC = 3'b010;
            Branch = 1'b1;
        end

        7'b1101111: begin // JAL
            RegWrite = 1'b1;
            SR1MUX = 1'b1;
            SR2MUX = 1'b1;
            IMM_SRC = 3'b011;
            WBMUX = 2'b10;
            Jump = 1'b1;
        end

        7'b1100111: begin // JALR
            RegWrite = 1'b1;
            SR1MUX = 1'b0;
            SR2MUX = 1'b1;
            WBMUX = 2'b10;
            Jump = 1'b1;
        end

        7'b0110111: begin // LUI
            RegWrite = 1'b1;
            SR2MUX = 1'b1;
            IMM_SRC = 3'b100;
            ALUControl = 4'b1010;
        end

        7'b0010111: begin 
            RegWrite = 1'b1;
            SR1MUX = 1'b1;
            SR2MUX = 1'b1;
            IMM_SRC = 3'b100;
        end

        default: begin
            RegWrite = 1'b0;
            MemWrite = 1'b0;
        end

    endcase
end

endmodule