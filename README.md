###### Mousetrap 异步电路控制器

###### 项目简介

    Mousetrap 是一个基于 SystemVerilog 实现的异步电路设计项目，采用二相握手协议进行模块间的通信。
    该项目展示了异步数字电路的基本构建原理和实现方法，重点演示了请求-应答机制在异步系统中的工作流程。

###### 项目结构

├── CMakeLists.txt
├── docs
├── LICENSE
├── README.md                            # 项目说明文档
├── src
│   ├── common                           # 公共资源目录
│   │   ├── basic_gate                   # 基本门电路模块
│   │   │   ├── d_latch_ctr.sv
│   │   │   └── xnor_gate.sv
│   │   └── common_defs.svh              # 全局定义文件
│   └── mousetrap                        # 主功能模块
│       └── mousetrap.sv                 # 顶层mousetrap模块
├── tb                                   # 测试平台
│   ├── CMakeLists.txt                   
│   └── mousetrap_tb
│       ├── CMakeLists.txt               # CMake构建配置
│       ├── mousetrap_tb.sv              # 测试平台顶层
│       └── test_sequence.sv
└── vivado                               # vivado 生成的电路图
    ├── d_latch_block_diagram.png        
    ├── mousetrap_block_diagram.png
    └── xnor_gate_block_diagram.png





###### 项目概览

## 项目目标
    设计一个基于异步握手协议的电路模块，实现无时钟的数据传输控制。
主要特性

## 核心特性

异步请求-应答机制  (二相握手)
D锁存器状态存储
XNOR门使能控制

## 技术栈

SystemVerilog, Vivado, 异步电路设计




## 设计思路与核心概念
## 问题背景
    在传统的同步电路中，时钟信号带来了功耗、时序和电磁干扰等问题。异步电路通过握手协议替代全局时钟，实现了更高效的数据传输。

## 解决方案
    Mousetrap采用二相位握手协议，通过请求和应答信号的交互确保数据传输的正确性。

## 核心设计理念
    消除全局时钟依赖
    降低系统功耗
    提高抗干扰能力
    简化时序约束


参考文献管理
[1]
Furber, S. B., & Edwards, D. A. (2001). The Mousetrap and other asynchronous logic. 
IEEE Proceedings-Computers and Digital Techniques, 148(4-5), 201-209.

这篇开创性论文首次提出了Mousetrap异步电路架构，详细描述了基于握手协议的通信机制。

