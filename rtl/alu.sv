module alu (
    input  logic [31:0] A,
    input  logic [31:0] B,
    input  logic [3:0]  ALUControl,
    output logic [31:0] Result
);

    // Internal signals

    always_comb begin
        case (ALUControl)

            // Individual ALU operations
            4'b0000: Result = A + B;
            4'b0001: Result = A - B;
            4'b0010: Result = A & B;
            4'b0011: Result = A | B;
            4'b0100: Result = A ^ B;
            4'b0101: Result = A << B[4:0];
            4'b0110: Result = A >> B[4:0];
            4'b0111: Result = $signed(A) >>> B[4:0]; // SRA
            4'b1000: Result = {31'b0, ($signed(A) < $signed(B))}; // SLT
            4'b1001: Result = {31'b0, (A < B)}; // SLTU
            4'b1010: Result = B; // PASSB
            default: Result = '0;
        endcase
    end
    

    // ALU implementation

endmodule