module load_formatter (
    input  logic [31:0] load,
    input  logic [2:0]  func3,
    input  logic [1:0]  ALU_Out,
    output logic [31:0] formatted_load
);

    always_comb begin
        formatted_load = 32'b0;

        case (func3)

            3'b000: // LB
                case (ALU_Out)
                    2'b00: formatted_load = {{24{load[7]}},  load[7:0]};
                    2'b01: formatted_load = {{24{load[15]}}, load[15:8]};
                    2'b10: formatted_load = {{24{load[23]}}, load[23:16]};
                    2'b11: formatted_load = {{24{load[31]}}, load[31:24]};
                endcase

            3'b100: // LBU
                case (ALU_Out)
                    2'b00: formatted_load = {24'b0, load[7:0]};
                    2'b01: formatted_load = {24'b0, load[15:8]};
                    2'b10: formatted_load = {24'b0, load[23:16]};
                    2'b11: formatted_load = {24'b0, load[31:24]};
                endcase

            3'b001: // LH
                case (ALU_Out)
                    2'b00: formatted_load = {{16{load[15]}}, load[15:0]};
                    2'b10: formatted_load = {{16{load[31]}}, load[31:16]};
                endcase

            3'b101: // LHU
                case (ALU_Out)
                    2'b00: formatted_load = {16'b0, load[15:0]};
                    2'b10: formatted_load = {16'b0, load[31:16]};
                endcase

            3'b010: formatted_load = load; // LW

            default: formatted_load = 32'b0;

        endcase
    end

endmodule