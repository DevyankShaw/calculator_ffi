#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NATIVE_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SRC_CALCULATOR="$NATIVE_DIR/src/calculator.c"
SRC_STRINGS="$NATIVE_DIR/src/strings.c"
INC_DIR="$NATIVE_DIR/include"

OS_NAME="$(uname -s)"

echo "=== Building Calculator Native Library ==="
echo "OS Detected: $OS_NAME"

if [ "$OS_NAME" = "Darwin" ]; then
    BUILD_DIR="$NATIVE_DIR/build/macos"
    OUT_FILE="$BUILD_DIR/libcalculator.dylib"
    mkdir -p "$BUILD_DIR"
    
    clang -shared -fPIC -fvisibility=hidden \
        -I"$INC_DIR" \
        -o "$OUT_FILE" \
        "$SRC_CALCULATOR" "$SRC_STRINGS"
        
    echo "Successfully built: $OUT_FILE"
    echo "Exported symbols:"
    nm -gU "$OUT_FILE"
elif [ "$OS_NAME" = "Linux" ]; then
    BUILD_DIR="$NATIVE_DIR/build/linux"
    OUT_FILE="$BUILD_DIR/libcalculator.so"
    mkdir -p "$BUILD_DIR"
    
    clang -shared -fPIC -fvisibility=hidden \
        -I"$INC_DIR" \
        -o "$OUT_FILE" \
        "$SRC_CALCULATOR" "$SRC_STRINGS"
        
    echo "Successfully built: $OUT_FILE"
    echo "Exported symbols:"
    nm -D "$OUT_FILE"
else
    echo "Unsupported OS for bash build script: $OS_NAME"
    exit 1
fi
