


`include "common/common_defs.svh"
`ifndef MOUSETRAP_SV
`define MOUSETRAP_SV
`timescale 1ns/1ps

// 修正后的D锁存器（行为级）
module mousetrap(
    input   bit i_rst_n, 
    input   bit i_req,      
    input   bit i_ack,     
    output  bit o_req,   
    output  bit o_ack,   
    output  bit o_en       
);
    // 内部信号（对应原始SystemC信号）
    bit m_q_sig;
    bit m_en_sig;

    // D锁存器实例
    d_latch_ctr #(.DATA_WIDTH(1)) 
    d_latch_inst(.i_d(i_req), 
                         .i_en(m_en_sig), 
                         .i_rst_n(i_rst_n),
                         .o_q(m_q_sig));

    // d_latch == > ack n-1
    // d_latch == > request n+1
    assign o_ack = m_q_sig; // 向前级确认
    assign o_req = m_q_sig; // 向后级请求

    // d_latch ==> xnor_gate
    // 使能信号生成逻辑 - 关键修复
    xnor_gate #(.DATA_WIDTH(1))
    xnor_gate_inst (
        .i_a(m_q_sig),
        .i_b(i_ack),
        .o_xnor(m_en_sig)
    );
    
    assign o_en = m_en_sig; // 使能信号输出

endmodule
`endif // MOUSETRAP_SV