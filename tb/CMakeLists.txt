cmake_minimum_required(VERSION 3.12)
cmake_policy(SET CMP0074 NEW)

project(test_bench CXX)


# 公共包含路径(所有目标共享)
set(COMMON_INCLUDES 
    ${CMAKE_SOURCE_DIR}/include
    ${CMAKE_SOURCE_DIR}/src
    ${CMAKE_SOURCE_DIR}/third_party/GGoogleTest/gtest/include
)

# 公共链接路径(所有目标共享)
set(COMMON_LINK_DIRS
    ${CMAKE_BINARY_DIR}/lib/
    ${CMAKE_SOURCE_DIR}/third_party/GGoogleTest/build/lib
)

# 定义GTest库路径
set(GTEST_LIB_DIR "${CMAKE_SOURCE_DIR}/third_party/GGoogleTest/build/lib")
set(GTEST_INCLUDE_DIR "${CMAKE_SOURCE_DIR}/third_party/GGoogleTest/gtest/include")

# 创建IMPORTED库目标
add_library(GTest::GTest STATIC IMPORTED)
set_target_properties(GTest::GTest PROPERTIES
    IMPORTED_LOCATION "${GTEST_LIB_DIR}/libgtest.a"
    INTERFACE_INCLUDE_DIRECTORIES "${GTEST_INCLUDE_DIR}"
)

add_library(GTest::Main STATIC IMPORTED)
set_target_properties(GTest::Main PROPERTIES
    IMPORTED_LOCATION "${GTEST_LIB_DIR}/libgtest_main.a"
    INTERFACE_INCLUDE_DIRECTORIES "${GTEST_INCLUDE_DIR}"
    INTERFACE_LINK_LIBRARIES "GTest::GTest"
)

find_package (glog 0.7.1 REQUIRED)

message("########################################################################################################")
message("#                                                                                                      #")
message("#                                           UVM 测试平台配置                                             #")
message("#                                                                                                      #")
message("########################################################################################################")
set(UVM_VERBOSITY UVM_LOW)
set(INCLUDE_DIR "+incdir+../sv")

set(UVM_HOME /home/willian12/uvm-1.1d)

set(TEST /usr/bin/test)
set(N_ERRS 0)
set(N_FATALS 0)

set(VCS
    vcs
    -R
    -LDFLAGS -Wl,--no-as-needed
    -full64
    # -gui 
    # -debug_all
    +v2k
    -sverilog
    +systemverilogext+.sv
    # -debug_access+all
    -timescale=1ns/1ps
    -debug_access+r+w+nomemcbk -debug_region+cell
    +vpi
    -cm line+cond+fsm+tgl -assert enable_diag
    # +define+UVM_OBJECT_MUST_HAVE_CONSTRUCTOR
    # +incdir+$(UVM_HOME)/src
    # $(UVM_HOME)/src/uvm.sv
    # $(UVM_HOME)/src/dpi/uvm_dpi.cc
    -CFLAGS -DVCS
    +incdir+${CMAKE_SOURCE_DIR}/src
    +incdir+${CMAKE_SOURCE_DIR}/src/design
    +incdir+${CMAKE_SOURCE_DIR}/tb
)



message("########################################################################################################")
message("#                                                                                                      #")
message("#                                     test_bench 可执行程序                                             #")
message("#                                                                                                      #")
message("########################################################################################################")
message("########################################################################################################")
message("#   添加子文件夹                                                                                         #")
message("########################################################################################################")

add_subdirectory(mousetrap_tb)
