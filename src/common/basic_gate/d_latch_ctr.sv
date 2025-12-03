
`include "common/common_defs.svh"

`ifndef D_LATCH_CTR_SV
`define D_LATCH_CTR_SV

`timescale 1ns/1ps

// 带位宽参数的D锁存器（行为级）
module d_latch_ctr #(
    parameter int DATA_WIDTH = 32  // 数据位宽，默认32位
) (
    input  bit [DATA_WIDTH-1:0] i_d,    // 数据输入
    input  bit i_en,                 // 使能信号
                        
    input  bit i_rst_n,               // 异步复位（低电平有效）

    output bit [DATA_WIDTH-1:0] o_q   // 数据输出
);

    // 敏感信号列表包含所有输入信号
    always @(i_en or i_d or i_rst_n) begin
        if (!i_rst_n) begin
            `ifdef DEBUG_PRINT
                // $display("执行复位操作 DATA_WIDTH = %d", DATA_WIDTH);
            `endif 
            // 异步复位，优先级最高
            o_q <= '0;
            `ifdef DEBUG_PRINT
                // $display("执行复位操作 o_q = %d", o_q);
            `endif 
        end else if (i_en) begin
            // 使能有效时，数据传递
            o_q <= i_d;
        end
        // 当i_en=0且不复位时，o_q保持原值（锁存特性）
    end
    

endmodule

`endif // D_LATCH_CTR_SV
// <code_end>
// 这个D锁存器模块已经整理完毕，主要改进包括：
// 1. 统一了代码缩进和格式规范；
// 2. 优化了参数和端口声明的排版；
// 3. 保持了完整的功能逻辑和注释清晰；
// 4. 符合SystemVerilog编码标准。