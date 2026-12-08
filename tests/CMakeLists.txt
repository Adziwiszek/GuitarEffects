cmake_minimum_required(VERSION 3.24)
project(test CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Find Verilator
find_package(verilator HINTS ${VERILATOR_ROOT} $ENV{VERILATOR_ROOT})

set(TB_NAME idEffect_tb)

add_executable(${TB_NAME} idEffect_testbench.cpp)

set_target_properties(${TB_NAME} PROPERTIES OUTPUT_NAME sim)

verilate(${TB_NAME} 
  TRACE_VCD
  TOP_MODULE idEffect
  SOURCES ${CMAKE_CURRENT_SOURCE_DIR}/../verilog/IDEffect.topEntity/idEffect.v
  VERILATOR_ARGS -Wall -Wno-UNUSEDSIGNAL
)
