#!/bin/bash

# Build script for Snake Game with Emscripten

echo "Building Snake Game with Emscripten..."

# Create build directory
mkdir -p build
cd build

# Run CMake with Emscripten toolchain
cmake .. -DCMAKE_TOOLCHAIN_FILE=${EMSDK}/upstream/emscripten/cmake/Modules/Platform/Emscripten.cmake

# Build the project
make

# Copy the generated files to the root directory
cp snake.js ../
cp snake.wasm ../

echo "Build complete! Files generated:"
echo "- snake.js"
echo "- snake.wasm"
echo "- index.html"
echo ""
echo "To run the game, serve the files with a web server:"
echo "  python -m http.server 8000"
echo "Then open http://localhost:8000 in your browser"
