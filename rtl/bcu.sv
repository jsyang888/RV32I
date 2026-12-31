module bcu (
    input  logic [31:0] RS1,
    input  logic [31:0] RS2,
    input  logic [2:0]  funct3,
    output logic        CondMet
);

    // Your implementation
    logic CompareResult;

    always_comb begin
        case (funct3[2:1])
            2'b00: CompareResult = (RS1 == RS2); 
            2'b10: CompareResult = $signed(RS1) < $signed(RS2);
            2'b11: CompareResult = (RS1 < RS2);

            default: CompareResult = '0;
        endcase
    end

    assign CondMet = (funct3[2:1] != 2'b01)
               && (CompareResult ^ funct3[0]);


endmodule