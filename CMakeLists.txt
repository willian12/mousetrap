cmake_minimum_required(VERSION 3.12)
cmake_policy(SET CMP0074 NEW)

project(asyn_merger_comb CXX)

message("########################################################################################################")
message("#                                                                                                      #")
message("#                                        基本配置设置                                                  #")
message("#                                                                                                      #")
message("########################################################################################################")
# 设置默认构建类型为Debug
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    message(STATUS "设置默认构建类型为Debug")
    set(CMAKE_BUILD_TYPE Debug CACHE STRING "选择构建类型" FORCE)
    # 为cmake-gui设置可选值
    set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS "Debug" "Release" "MinSizeRel" "RelWithDebInfo")
endif()

# set(PROJECT_ROOT_DIR "")


message("########################################################################################################")
message("#                                                                                                      #")
message("#                                      库、可执行文件输出目录                                             #")
message("#                                                                                                      #")
message("########################################################################################################")
# 设置所有类型库文件的输出目录
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib)  # 动态库
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib)  # 静态库
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)  # 可执行文件

file(MAKE_DIRECTORY ${CMAKE_LIBRARY_OUTPUT_DIRECTORY})
file(MAKE_DIRECTORY ${CMAKE_ARCHIVE_OUTPUT_DIRECTORY})
file(MAKE_DIRECTORY ${CMAKE_RUNTIME_OUTPUT_DIRECTORY})


message("########################################################################################################")
message("#                                                                                                      #")
message("#                        CMake生成自动cpuminer的配置头文件cpuminer-config                                 #")
message("#                                                                                                      #")
message("########################################################################################################")

set(ARCH_x86_64 ON)
if(ARCH_x86_64)
    add_definitions(-DARCH_x86_64=1)
    
endif()

# 判断CPU架构 if(CMAKE_SYSTEM_PROCESSOR MATCHES "x86_64") message(STATUS "De
# 定义一个变量，用于判断是否满足某个条件
set(HAVE_LIBCRYPTO ON)

# 根据条件向配置.h文件添加定义
if(HAVE_LIBCRYPTO)
    add_definitions(-DHAVE_LIBCRYPTO=1)
endif()

set(PACKAGE "cpuminer")
set(PACKAGE_BUGREPORT "willian12@qq.com")
set(PACKAGE_NAME "cpuminer")
set(PACKAGE_STRING "cpuminer")
set(PACKAGE_STRING "${PACKAGE} ${PROJECT_VERSION}")
set(PACKAGE_TARNAME "cpuminer")
set(PACKAGE_URL "")
set(PACKAGE_VERSION "${PROJECT_VERSION}")

# 启用汇编语言支持
enable_language(ASM)

# 定义USE_ASM选项
option(USE_ASM "Enable assembly optimizations" OFF)

# 平台兼容性检查
if(USE_ASM)
    if(NOT CMAKE_ASM_COMPILER_WORKS)
        message(WARNING "ASM compiler not working, disabling USE_ASM")
        set(USE_ASM OFF CACHE BOOL "Forced OFF due to compiler issues" FORCE)
    endif()
endif()


set(VERSION "${PROJECT_VERSION}")

find_package (glog 0.7.1 REQUIRED)
include_directories(${GLOG_INCLUDE_DIRS})

# 检测OpenSSL库
find_package(OpenSSL REQUIRED)
if(OPENSSL_FOUND)
    set(HAVE_LIBCRYPTO 1)
    include_directories(${OPENSSL_INCLUDE_DIR})
endif()


# 功能检测模块
include(CheckFunctionExists)
check_function_exists(getopt_long HAVE_GETOPT_LONG)
if(HAVE_GETOPT_LONG)
    add_compile_definitions(HAVE_GETOPT_LONG=1)
    message(STATUS "getopt_long found - enabling advanced option parsing")
else()
    message(WARNING "getopt_long not found - using basic option parsing")
endif()


# 检测syslog支持
include(CheckIncludeFiles)
check_include_files(syslog.h HAVE_SYSLOG_H)

# 设置预处理器定义
if(HAVE_SYSLOG_H)
    add_definitions(-DHAVE_SYSLOG_H)
endif()

option(WITH_DEBUG "Enable debug logging" OFF)
option(WITH_VERBOSE "Enable verbose logging" OFF)
# 设置编译选项日志级别
if(WITH_DEBUG)
    target_compile_definitions(cpuminer PRIVATE ENABLE_DEBUG=1)
    message(STATUS "Debug logging enabled")
endif()

if(WITH_VERBOSE)
    target_compile_definitions(cpuminer PRIVATE ENABLE_VERBOSE=1)
    message(STATUS "VERBOSE logging enabled")
endif()



#生成cpuminer-config.h
# CONFIGURE_FILE(
# 				"${PROJECT_SOURCE_DIR}/cpuminer-config.h.in"
# 				"${PROJECT_BINARY_DIR}/cpuminer-config.h"
# 			)
INCLUDE_DIRECTORIES(${PROJECT_BINARY_DIR})


message("########################################################################################################")
message("#                                                                                                      #")
message("#                                        第三方库引用、加载                                               #")
message("#                                                                                                      #")
message("########################################################################################################")

find_package(VERILATOR HINTS $ENV{VERILATOR_ROOT} ${VERILATOR_ROOT})
if (NOT verilator_FOUND)
  message(FATAL_ERROR "Verilator was not found. Either install it, or set the VERILATOR_ROOT environment variable")
endif()

# SystemC dependencies
set(THREADS_PREFER_PTHREAD_FLAG ON)
find_package(Threads REQUIRED)

# Find SystemC using SystemC's CMake integration
find_package(SystemCLanguage HINTS $ENV{SYSTEMC_HOME}/lib/cmake      QUIET)

# 查找 OpenSSL
find_package(OpenSSL REQUIRED)


message("########################################################################################################")
message("#                                                                                                      #")
message("#                                          源文件目录加载                                                #")
message("#                                                                                                      #")
message("########################################################################################################")

# 添加 __tests__ 子目录
add_subdirectory(tb)


