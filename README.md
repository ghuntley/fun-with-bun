# FizzBuzz Bun Application

Cross-platform FizzBuzz implementation built with Bun and TypeScript.

## Usage

```bash
# Run in development
bun run dev

# Run with custom max number
bun run src/index.ts 50

# Build all platforms
./build.sh

# Or build individual platforms
bun run build:macos-arm64
bun run build:linux-x64
```

## Cross-compilation targets

- macOS (ARM64 & x86-64)
- Linux (ARM64 & x86-64) 
- Windows (x86-64)

Compiled binaries are output to `dist/` directory.
