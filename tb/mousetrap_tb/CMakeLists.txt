
cmake_minimum_required(VERSION 3.12)
project(SV_DPI_DEMO)



set(SV_MOUSETRAP_SOURCE_FILES
    ${CMAKE_SOURCE_DIR}/src/design/common/basic_gate/d_latch_ctr.sv
    ${CMAKE_SOURCE_DIR}/src/design/common/basic_gate/xnor_gate.sv
    ${CMAKE_SOURCE_DIR}/src/design/mousetrap/mousetrap.sv
)

set(SV_MOUSETRAP_TB_SOURCE_FILES
    ${CMAKE_SOURCE_DIR}/tb/mousetrap_tb/mousetrap_tb.sv
)


# 添加仿真构建规则
# 添加SystemVerilog编译目标
add_custom_target(compile_mousetrap_tb ALL
    COMMAND ${VCS}
            # -debug_access
            +define+VCS_COMPATIBLE_COVERAGE
            +define+DISABLE_COVERAGE
            ${DEBUG_DEFINES}
            ${ASSERSION_DEFINES}
            ${SV_MOUSETRAP_SOURCE_FILES}            
            ${SV_MOUSETRAP_TB_SOURCE_FILES}
            -o ${CMAKE_BINARY_DIR}/bin/sc_mousetrap_tb
    WORKING_DIRECTORY ${CMAKE_BINARY_DIR}
    COMMENT "Compiling SystemVerilog files with VCS"
)