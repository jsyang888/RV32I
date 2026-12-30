`timescale 1ns/1ps
module imm_gen_tb;
    import rv32i_pkg::*;
    logic [31:0] instr, imm;
    imm_src_t imm_src;

    imm_gen dut (.instr(instr), .imm_src(imm_src), .imm(imm));

    task automatic check(input imm_src_t kind, input logic [31:0] word, expected);
        instr = word;
        imm_src = kind;
        #1;
        if (imm !== expected)
            $fatal(1, "instr=%h expected=%h got=%h", word, expected, imm);
    endtask

    initial begin
        check(IMM_I, 32'hfff00093, 32'hffffffff);
        check(IMM_S, 32'hfe112e23, 32'hfffffffc);
        check(IMM_B, 32'h000000e3, 32'h00000800);
        check(IMM_B, 32'hfe000ee3, 32'hfffffffc);
        check(IMM_J, 32'h001000ef, 32'h00000800);
        check(IMM_J, 32'h800000ef, 32'hfff00000);
        check(IMM_U, 32'habcde0b7, 32'habcde000);
        $display("PASS: imm_gen (7 checks)");
        $finish;
    end
endmodule
