`include "common/common_defs.svh"
`ifndef XNOR_GATE_SV
`define XNOR_GATE_SV
`timescale 1ns/1ps


module xnor_gate #(
        parameter int DATA_WIDTH = 32
    ) (
        input  bit [DATA_WIDTH-1:0] i_a,
        input  bit [DATA_WIDTH-1:0] i_b,
        output bit [DATA_WIDTH-1:0] o_xnor
    );

    always_comb begin
        o_xnor = ~ (i_a ^ i_b);
    end

endmodule
`endif // XNOR_GATE_SV