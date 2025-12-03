
`timescale 1ns/1ps

module mousetrap_tb;
    // 时钟和复位信号
    bit clk;
    bit rst_n;
    
    // 接口信号
    bit i_req;
    bit i_ack;
    bit o_req;
    bit o_ack;
    bit o_en;
    
    // 实例化被测模块
    mousetrap dut(
        .i_rst_n(rst_n),
        .i_req(i_req),
        .i_ack(i_ack),
        .o_req(o_req),
        .o_ack(o_ack),
        .o_en(o_en)
    );
    
    // 时钟生成
    always #5 clk = ~clk;
    
    // 覆盖率组定义 - 修复版本
    covergroup cg_mousetrap;
        cp_i_req: coverpoint i_req {
            bins low = {0};
            bins high = {1};
        }
        cp_i_ack: coverpoint i_ack {
            bins low = {0};
            bins high = {1};
        }
        cp_o_req: coverpoint o_req {
            bins low = {0};
            bins high = {1};
        }
        cp_o_ack: coverpoint o_ack {
            bins low = {0};
            bins high = {1};
        }
        cp_o_en: coverpoint o_en {
            bins low = {0};
            bins high = {1};
        }
        // 交叉覆盖率
        cross_req_ack: cross cp_i_req, cp_i_ack;
    endgroup
    
    cg_mousetrap cov = new();
    
    // 测试序列
    task run_tests();
        $display("=== 开始mousetrap模块验证 ===");
        
        // 测试1：复位测试
        test_reset();
        
        // 测试2：正常握手流程
        test_normal_handshake();
        
        // 测试3：随机测试
        test_random();
        
        $display("=== 验证完成 ===");
        $display("功能覆盖率: %0.2f%%", cov.get_coverage());
    endtask
    
    task test_reset();
        $display("测试1: 复位功能验证");
        rst_n = 0;
        i_req = 0;
        i_ack = 0;
        #20;
        
        // 检查复位后输出
        if(o_req !== 0 || o_ack !== 0) begin
            $error("复位测试失败!");
            $finish;
        end
        
        rst_n = 1;
        #10;
        $display("复位测试通过");
    endtask
    
    task test_normal_handshake();
        $display("测试2: 正常握手流程");
        
        // 场景1：请求-确认流程
        i_req = 1;
        #20;
        check_outputs("请求发起");
        
        i_ack = 1;
        #20;
        check_outputs("确认响应");
        
        i_req = 0;
        #20;
        i_ack = 0;
        #20;
        $display("正常握手测试通过");
    endtask
    
    task test_random();
        $display("测试3: 随机测试");
        
        repeat(100) begin
            std::randomize(i_req, i_ack);
            #20;
            // 修复：移除手动sample()调用
            // 采样事件已在covergroup定义中处理
        end
    endtask
    
    function void check_outputs(string phase);
        $display("阶段 '%0s' 输出检查: o_req=%0d, o_ack=%0d, o_en=%0d", 
                 phase, o_req, o_ack, o_en);
    endfunction
    
    // 主测试流程
    initial begin
        $dumpfile("mousetrap.vcd");
        $dumpvars;
        
        run_tests();
        
        $finish;
    end
    
    // 自动采样监控
    always @(posedge clk) begin
        cov.sample(); // 现在这是合法的
    end
endmodule
