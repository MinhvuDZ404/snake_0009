cmake_minimum_required(VERSION 3.10)
project(SnakeGame)

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Emscripten settings
if(EMSCRIPTEN)
    set(CMAKE_C_COMPILER emcc)
    set(CMAKE_CXX_COMPILER em++)
    set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -s WASM=1 -s DEMANGLE_SUPPORT=1 -s MODULARIZE=1 -s EXPORT_NAME='Module' -s TOTAL_MEMORY=268435456")
endif()

add_executable(snake snake.cpp)

if(EMSCRIPTEN)
    set_target_properties(snake PROPERTIES
        OUTPUT_NAME "snake"
        SUFFIX ".js"
    )
    target_link_libraries(snake PRIVATE "-s WASM=1 -s DEMANGLE_SUPPORT=1 -s MODULARIZE=1 -s EXPORT_NAME='Module' -s TOTAL_MEMORY=268435456")
endif()
