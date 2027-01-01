module store_formatter (
    input logic[31:0] RS2_DATA,
    input logic[2:0] func3,
    input logic[1:0] ALU_Out,
    input logic memwrite,
    output logic[31:0] WDATA,
    output logic[3:0] WE 
);

    always_comb begin
    WDATA = 32'b0;
    WE = 4'b0000;

    if (memwrite) begin
        case (func3)

            3'b000: begin // SB
                WDATA = {4{RS2_DATA[7:0]}};
                WE = 4'b0001 << ALU_Out;
            end

            3'b001: begin // SH
                WDATA = {2{RS2_DATA[15:0]}};

                if (!ALU_Out[0])
                    WE = 4'b0011 << ALU_Out;
            end

            3'b010: begin // SW
                WDATA = RS2_DATA;

                if (ALU_Out == 2'b00)
                    WE = 4'b1111;
            end

            default: begin
                WDATA = 32'b0;
                WE = 4'b0000;
            end

        endcase
    end
    end

endmodule