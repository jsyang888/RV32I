module regfile (
    input  logic        clk,

    // Read ports
    input  logic [4:0]  RS1Addr,
    input  logic [4:0]  RS2Addr,
    output logic [31:0] RS1Data,
    output logic [31:0] RS2Data,

    // Write port
    input  logic [4:0]  RDAddr,
    input  logic [31:0] WriteData,
    input  logic        RegWrite
);

    logic [31:0] registers [0:31];

    assign RS1Data = (RS1Addr == 5'd0) ? 32'd0 : registers[RS1Addr];
    assign RS2Data = (RS2Addr == 5'd0) ? 32'd0 : registers[RS2Addr];

    always_ff @(posedge clk) begin
    if (RegWrite && RDAddr != 5'd0) begin
        registers[RDAddr] <= WriteData;
    end
    end

endmodule