module dmem (
    input logic clk,
    input logic[31:0] address,
    input logic[31:0] WriteData,
    input logic[3:0] WE,
    output logic[31:0] Rdata

);

    logic [31:0] mem [0:1023];

    // Asynchronous read
    assign Rdata = mem[address[11:2]];

    // synchronous write

    always_ff @(posedge clk) begin
        if (WE[0])
            mem[address[11:2]][7:0] <= WriteData[7:0]; 
        if (WE[1])
            mem[address[11:2]][15:8] <= WriteData[15:8]; 
        if (WE[2])
            mem[address[11:2]][23:16] <= WriteData[23:16]; 
        if (WE[3])
            mem[address[11:2]][31:24] <= WriteData[31:24]; 
    end

endmodule