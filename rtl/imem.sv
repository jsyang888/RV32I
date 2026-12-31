module imem (
    // Read ports
    input  logic [31:0]  PC,
    output logic [31:0] Instruction
);

    logic [31:0] memory_array [0:1023];

    initial begin
        $readmemh("program.mem", memory_array);
    end

    assign Instruction = memory_array[PC[11:2]];


endmodule