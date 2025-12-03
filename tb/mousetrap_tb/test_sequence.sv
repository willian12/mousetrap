
class test_sequence;
    rand bit [31:0] delay;
    
    constraint c_delay {
        delay inside {[1:10]};
    }
endclass

class handshake_monitor;
    function new();
        $display("握手协议监控器初始化");
    endfunction
endclass