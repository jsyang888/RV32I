module immgen (
    input  logic [31:0] Instruction,
    input  logic [2:0]  ImmSrc,
    output logic [31:0] ImmExt
);

    // Internal signals
    logic [31:0] ImmI;
    logic [31:0] ImmS;
    logic [31:0] ImmB;
    logic [31:0] ImmJ;
    logic [31:0] ImmU;

    // Immediate generation
    assign ImmI = {{20{Instruction[31]}}, Instruction[31:20]};
    assign ImmS = {{20{Instruction[31]}}, Instruction[31:25], Instruction[11:7]};
    assign ImmB = {{19{Instruction[31]}}, Instruction[31], Instruction[7], Instruction[30:25], Instruction[11:8], 1'b0};
    assign ImmJ = {{11{Instruction[31]}}, Instruction[31], Instruction[19:12], Instruction[20], Instruction[30:21], 1'b0};
    assign ImmU = {Instruction[31:12], 12'b000000000000};

    // Immediate selection mux
    always_comb begin
    case (ImmSrc)
        3'b000: ImmExt = ImmI;
        3'b001: ImmExt = ImmS;
        3'b010: ImmExt = ImmB;
        3'b011: ImmExt = ImmJ;
        3'b100: ImmExt = ImmU;

        default: ImmExt = '0;
    endcase
    end


endmodule