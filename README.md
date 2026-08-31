# 🐍 Snake Game - C++ WebAssembly

Một game Snake 2D được viết bằng C++ và chạy trên web sử dụng WebAssembly (WASM).

## Tính năng

- ✅ Game Snake cơ bản với logic hoàn chỉnh
- ✅ Điều khiển bằng Arrow Keys hoặc WASD
- ✅ Score system
- ✅ Giao diện đẹp với CSS animations
- ✅ Chạy trực tiếp trên web browser

## Yêu cầu

- Emscripten SDK
- CMake 3.10+
- Python 3 (để chạy web server)

## Hướng dẫn cài đặt và chạy

### 1. Cài đặt Emscripten (nếu chưa có)

```bash
# Clone Emscripten repo
git clone https://github.com/emscripten-core/emsdk.git
cd emsdk

# Download và install
./emsdk install latest
./emsdk activate latest

# Setup environment
source ./emsdk_env.sh
```

### 2. Build game

```bash
# Từ thư mục gốc của project
chmod +x build.sh
./build.sh
```

### 3. Chạy game

```bash
# Chạy web server
python -m http.server 8000

# Hoặc sử dụng Python 2
python -m SimpleHTTPServer 8000
```

Mở browser và truy cập: **http://localhost:8000**

## Điều khiển

- **Arrow Keys** - Di chuyển snake
- **WASD** - Di chuyển snake (alternative)
- **Reset Button** - Chơi lại

## Cấu trúc file

```
snake_0009/
├── snake.cpp          # Code game chính
├── index.html         # Interface web
├── CMakeLists.txt     # Cấu hình build
├── build.sh           # Script build
└── README.md          # File này
```

## Chi tiết kỹ thuật

- **Ngôn ngữ**: C++ 11
- **Web Framework**: Emscripten
- **Canvas API**: HTML5 Canvas
- **FPS**: 10 frames per second
- **Grid Size**: 20x20 pixels
- **Canvas Resolution**: 800x600

## Game Logic

1. Snake bắt đầu với độ dài 3
2. Ăn food (hình vuông đỏ) để tăng điểm
3. Tránh va chạm với tường và cơ thể của chính mình
4. Score tăng 10 điểm mỗi khi ăn food
5. Game over khi va chạm

## Tác giả

MinhvuDZ404

## License

MIT
