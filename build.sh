#!/bin/bash

# Cross-compilation build script for FizzBuzz Bun application
# Builds for macOS, Windows, and Linux on both x86-64 and ARM64 architectures

set -e

echo "🚀 Building FizzBuzz for all platforms..."

# Create dist directory
mkdir -p dist

# Build for all platforms
echo "📦 Building for macOS ARM64..."
bun build --compile --target=bun-darwin-arm64 src/index.ts --outfile=dist/fizzbuzz-macos-arm64

echo "📦 Building for macOS x86-64..."
bun build --compile --target=bun-darwin-x64 src/index.ts --outfile=dist/fizzbuzz-macos-x64

echo "📦 Building for Linux ARM64..."
bun build --compile --target=bun-linux-arm64 src/index.ts --outfile=dist/fizzbuzz-linux-arm64

echo "📦 Building for Linux x86-64..."
bun build --compile --target=bun-linux-x64 src/index.ts --outfile=dist/fizzbuzz-linux-x64

echo "📦 Building for Windows x86-64..."
bun build --compile --target=bun-windows-x64 src/index.ts --outfile=dist/fizzbuzz-windows-x64.exe

echo "✅ Build complete! Binaries are in the dist/ directory:"
ls -la dist/

echo ""
echo "📊 Binary sizes:"
du -h dist/*

echo ""
echo "🔐 Code Signing:"
echo "- macOS: Run './scripts/sign-macos.sh' (requires Apple Developer Certificate)"
echo "- Windows: Run '.\scripts\sign-windows.ps1' on Windows (requires Code Signing Certificate)"
echo "- See SIGNING.md for detailed instructions"
