module datapath (
    // System signals
    input logic clk,
    input logic reset,

    // Register enables
    input logic LD_PC,
    input logic RegWrite,

    // Mux control
    input logic       SR1Src,
    input logic       SR2Src,
    input logic [2:0] ImmSrc,
    input logic [1:0] WBSrc,

    // ALU control
    input logic [3:0] ALUControl,

    // Branch and jump control
    input logic Branch,
    input logic Jump,

    // Memory control
    input logic       MemWrite,
    input logic [1:0] DataSize,
    input logic       LoadUnsigned,
    

    // Output to control unit
    output logic [31:0] Instruction
);

    // Internal signals

    // PC signals
    logic [31:0] PC;
    logic [31:0] NextPC;
    logic [31:0] PCPlus4;

    // Register file signals
    logic [31:0] RS1Data;
    logic [31:0] RS2Data;
    logic [31:0] WriteData;
    logic [31:0] LoadData;

    // ALU signals
    logic [31:0] A;
    logic [31:0] B;
    logic [31:0] ALU_OUT;

    // Immediate
    logic [31:0] ImmExt;

    // Branch signals
    logic CondMet;
    logic PCMux;

    // Component instantiations

    // Multiplexers

    assign A = SR1Src ? PC : RS1Data;
    assign B = SR2Src ? ImmExt : RS2Data;

    always_comb begin
    case (WBSrc)
        2'b00: WriteData = ALU_OUT;
        2'b01: WriteData = LoadData;
        2'b10: WriteData = PCPlus4;

        default: WriteData = '0;
    endcase
    end

    assign PCPlus4 = PC + 32'd4;
    assign PCMux = (CondMet && Branch) || Jump;
    assign NextPC = PCMux ? {ALU_OUT[31:1], 1'b0} : PCPlus4;

    // Additional combinational logic

endmodule